#include "Engine.h"

#include "Rules.h"

#include <algorithm>
#include <array>
#include <atomic>
#include <cctype>
#include <chrono>
#include <cerrno>
#include <cstring>
#include <iostream>
#include <mutex>
#include <sstream>
#include <utility>

#ifdef _WIN32
#ifndef NOMINMAX
#define NOMINMAX
#endif
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

#include <filesystem>
#include <memory>
#else
#include <fcntl.h>
#include <poll.h>
#include <signal.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>
#endif

namespace akhara {

namespace {

long long now_ms() {
  using namespace std::chrono;
  return duration_cast<milliseconds>(steady_clock::now().time_since_epoch()).count();
}

}  // namespace

// UCI option names are case-insensitive
bool is_chess960_option(const std::string& name) {
  static const std::string wanted = "uci_chess960";
  return std::equal(name.begin(), name.end(), wanted.begin(), wanted.end(),
                    [](const char a, const char b) { return std::tolower(static_cast<unsigned char>(a)) == b; });
}

std::vector<std::string> split_command(const std::string& command) {
  std::vector<std::string> args;
  std::string current;
  bool in_word = false, quoted = false;
  for(size_t i = 0; i < command.size(); ++i) {
    const char ch = command[i];
    if(ch == '\\' && i + 1 < command.size() && command[i + 1] != '\0' && std::strchr("\\\" \t", command[i + 1])) {
      current.push_back(command[++i]);
      in_word = true;
    } else if(ch == '"') {
      quoted = !quoted;
      in_word = true;
    } else if(!quoted && (ch == ' ' || ch == '\t')) {
      if(in_word) args.push_back(std::move(current));
      current.clear();
      in_word = false;
    } else {
      current.push_back(ch);
      in_word = true;
    }
  }
  if(quoted) throw std::invalid_argument("unterminated quote in engine command: " + command);
  if(in_word) args.push_back(std::move(current));
  return args;
}

std::optional<Score> parse_info_score(const std::string& line) {
  std::istringstream in(line);
  std::string token;
  if(!(in >> token) || token != "info") return std::nullopt;
  std::optional<Score> score;
  int depth{ };
  while(in >> token) {
    if(token == "depth") {
      if(!(in >> depth)) depth = 0;
      continue;
    }
    // with MultiPV above 1 only the first line is the move the engine plays
    if(token == "multipv") {
      int line_number{ };
      if((in >> line_number) && line_number > 1) return std::nullopt;
      continue;
    }
    // the principal variation runs to the end of the line
    if(token == "pv") break;
    if(token != "score" || score) continue;
    std::string kind;
    int value{ };
    if(!(in >> kind >> value)) return std::nullopt;
    if(kind == "cp") score = Score{ value, false };
    else if(kind == "mate") {
      // "mate 0" (already mated) and negative values are losses for the side to move
      const int cp = value > 0 ? Score::mate_score - value : -Score::mate_score - value;
      score = Score{ cp, true };
    } else return std::nullopt;
  }
  if(score) score->depth = depth;
  return score;
}

std::optional<EngineOption> parse_option_line(const std::string& line) {
  // keywords split the line; a name or value may contain spaces
  std::istringstream in(line);
  std::string word;
  if(!(in >> word) || word != "option") return std::nullopt;
  EngineOption option;
  std::string key, value;
  bool have_type = false;
  const auto flush = [&] {
    if(key == "name") option.name = value;
    else if(key == "type") { option.type = value; have_type = true; }
    else if(key == "default") option.default_value = value == "<empty>" ? "" : value;
    else if(key == "var") option.vars.push_back(value);
    else if(key == "min" || key == "max") {
      try {
        size_t used = 0;
        const long long number = std::stoll(value, &used);
        if(used == value.size()) (key == "min" ? option.min : option.max) = number;
      } catch(const std::exception&) {
      }
    }
  };
  while(in >> word) {
    // "name" is the first keyword only; inside a name every word belongs to it until "type"
    // and a string option's default runs to the end of the line
    const bool keyword = key.empty()                                  ? word == "name"
                         : key == "name"                              ? word == "type"
                         : key == "default" && option.type == "string" ? false
                                                                       : word == "default" || word == "min" || word == "max" || word == "var";
    if(keyword) {
      flush();
      key = word;
      value.clear();
    } else if(!key.empty()) {
      value += (value.empty() ? "" : " ") + word;
    }
  }
  flush();
  if(option.name.empty() || !have_type) return std::nullopt;
  return option;
}

#ifdef _WIN32

namespace {

std::wstring widen(const std::string& text) {
  if(text.empty()) return { };
  const int size = MultiByteToWideChar(CP_UTF8, 0, text.data(), static_cast<int>(text.size()), nullptr, 0);
  std::wstring wide(static_cast<size_t>(size), L'\0');
  MultiByteToWideChar(CP_UTF8, 0, text.data(), static_cast<int>(text.size()), wide.data(), size);
  return wide;
}

std::string system_message(const DWORD code) {
  wchar_t* buffer = nullptr;
  const DWORD length = FormatMessageW(
    FORMAT_MESSAGE_ALLOCATE_BUFFER | FORMAT_MESSAGE_FROM_SYSTEM | FORMAT_MESSAGE_IGNORE_INSERTS, nullptr, code, 0,
    reinterpret_cast<LPWSTR>(&buffer), 0, nullptr);
  std::string text;
  if(length > 0) {
    const int size = WideCharToMultiByte(CP_UTF8, 0, buffer, static_cast<int>(length), nullptr, 0, nullptr, nullptr);
    text.resize(static_cast<size_t>(size));
    WideCharToMultiByte(CP_UTF8, 0, buffer, static_cast<int>(length), text.data(), size, nullptr, nullptr);
  }
  if(buffer) LocalFree(buffer);
  while(!text.empty() && (text.back() == '\n' || text.back() == '\r' || text.back() == ' ' || text.back() == '.'))
    text.pop_back();
  return text.empty() ? "error " + std::to_string(code) : text;
}

// Appends one argument the way CommandLineToArgvW and the C runtime split it again.
void append_argument(std::wstring& line, const std::wstring& argument) {
  if(!line.empty()) line += L' ';
  if(!argument.empty() && argument.find_first_of(L" \t\n\v\"") == std::wstring::npos) {
    line += argument;
    return;
  }
  line += L'"';
  for(auto it = argument.begin();; ++it) {
    size_t backslashes = 0;
    while(it != argument.end() && *it == L'\\') {
      ++it;
      ++backslashes;
    }
    if(it == argument.end()) {
      line.append(backslashes * 2, L'\\');  // the closing quote must stay a quote
      break;
    }
    if(*it == L'"') line.append(backslashes * 2 + 1, L'\\');
    else line.append(backslashes, L'\\');
    line += *it;
  }
  line += L'"';
}

void close_handle(HANDLE& handle) {
  if(handle && handle != INVALID_HANDLE_VALUE) CloseHandle(handle);
  handle = nullptr;
}

}  // namespace

// The child's process handle, the write end of its stdin and the read end of its stdout.
// stdout is a named pipe opened for overlapped I/O, so a read can wait with a deadline as
// poll does on POSIX (anonymous pipes cannot).
struct Engine::Win32Process {
  // job: the process and all it starts; closing its last handle kills them
  HANDLE process{ }, input{ }, output{ }, event{ }, job{ };
  OVERLAPPED overlapped{ };
  bool pending{ };
  char chunk[4096]{ };

  ~Win32Process() {
    if(pending) {
      // the buffer must outlive the read
      DWORD ignored{ };
      CancelIoEx(output, &overlapped);
      GetOverlappedResult(output, &overlapped, &ignored, TRUE);
    }
    close_handle(input);
    close_handle(output);
    close_handle(event);
    close_handle(process);
    close_handle(job);
  }
};

Engine::Engine(EngineConfig config) : config_(std::move(config)) {}

Engine::~Engine() {
  try {
    stop(200);
  } catch(...) {
  }
}

bool Engine::running() const { return process_ != nullptr; }

void Engine::spawn() {
  std::vector<std::string> args;
  try {
    args = split_command(config_.command);
  } catch(const std::invalid_argument& e) {
    throw EngineError(EngineError::Kind::start_failed, e.what());
  }
  if(args.empty()) throw EngineError(EngineError::Kind::start_failed, config_.name + ": empty engine command");
  // CreateProcess looks for a relative path in Akhara's directory, not the child's: resolve
  // it against dir= as execvp after chdir does
  std::wstring program = widen(args[0]);
  if(!config_.directory.empty() && program.find_first_of(L"\\/") != std::wstring::npos) {
    const std::filesystem::path path(program);
    if(path.is_relative()) program = (std::filesystem::path(widen(config_.directory)) / path).lexically_normal().wstring();
  }
  std::wstring command_line;
  append_argument(command_line, program);
  for(size_t i = 1; i < args.size(); ++i) append_argument(command_line, widen(args[i]));

  const auto fail = [&](const std::string& what, const DWORD code) -> EngineError {
    return EngineError(EngineError::Kind::start_failed, config_.name + ": " + what + ": " + system_message(code));
  };

  auto process = std::make_unique<Win32Process>();
  SECURITY_ATTRIBUTES inherit{ sizeof(SECURITY_ATTRIBUTES), nullptr, TRUE };
  struct ChildEnds {
    HANDLE in{ }, out{ }, err{ };
    ~ChildEnds() {
      close_handle(in);
      close_handle(out);
      close_handle(err);
    }
  } child;

  if(!CreatePipe(&child.in, &process->input, &inherit, 0)) throw fail("CreatePipe failed", GetLastError());
  SetHandleInformation(process->input, HANDLE_FLAG_INHERIT, 0);

  static std::atomic<unsigned> pipe_number{ 0 };
  const std::wstring pipe_name = L"\\\\.\\pipe\\akhara-" + std::to_wstring(GetCurrentProcessId()) + L"-" +
                                 std::to_wstring(++pipe_number);
  process->output =
    CreateNamedPipeW(pipe_name.c_str(), PIPE_ACCESS_INBOUND | FILE_FLAG_OVERLAPPED | FILE_FLAG_FIRST_PIPE_INSTANCE,
                     PIPE_TYPE_BYTE | PIPE_READMODE_BYTE | PIPE_WAIT | PIPE_REJECT_REMOTE_CLIENTS, 1, 4096, 65536, 0, nullptr);
  if(process->output == INVALID_HANDLE_VALUE) {
    process->output = nullptr;
    throw fail("CreateNamedPipe failed", GetLastError());
  }
  child.out = CreateFileW(pipe_name.c_str(), GENERIC_WRITE, 0, &inherit, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
  if(child.out == INVALID_HANDLE_VALUE) {
    child.out = nullptr;
    throw fail("cannot open the engine's output pipe", GetLastError());
  }
  process->event = CreateEventW(nullptr, TRUE, FALSE, nullptr);
  if(!process->event) throw fail("CreateEvent failed", GetLastError());

  // stderr: Akhara's own (debug output of engines shows where Akhara's does), else NUL
  const HANDLE own_error = GetStdHandle(STD_ERROR_HANDLE);
  if(own_error && own_error != INVALID_HANDLE_VALUE &&
     !DuplicateHandle(GetCurrentProcess(), own_error, GetCurrentProcess(), &child.err, 0, TRUE, DUPLICATE_SAME_ACCESS))
    child.err = nullptr;
  if(!child.err) {
    child.err = CreateFileW(L"NUL", GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, &inherit, OPEN_EXISTING, 0, nullptr);
    if(child.err == INVALID_HANDLE_VALUE) child.err = nullptr;
  }

  // the child inherits these three handles and no other: an engine spawned by another
  // thread at the same moment must not keep this engine's pipe ends open (as CLOEXEC on POSIX)
  std::vector<HANDLE> inherited{ child.in, child.out };
  if(child.err) inherited.push_back(child.err);
  SIZE_T list_size = 0;
  InitializeProcThreadAttributeList(nullptr, 1, 0, &list_size);
  std::vector<char> list_memory(list_size);
  const auto attributes = reinterpret_cast<LPPROC_THREAD_ATTRIBUTE_LIST>(list_memory.data());
  if(!InitializeProcThreadAttributeList(attributes, 1, 0, &list_size))
    throw fail("InitializeProcThreadAttributeList failed", GetLastError());
  if(!UpdateProcThreadAttribute(attributes, 0, PROC_THREAD_ATTRIBUTE_HANDLE_LIST, inherited.data(),
                                inherited.size() * sizeof(HANDLE), nullptr, nullptr)) {
    const DWORD error = GetLastError();
    DeleteProcThreadAttributeList(attributes);
    throw fail("UpdateProcThreadAttribute failed", error);
  }

  process->job = CreateJobObjectW(nullptr, nullptr);
  if(process->job) {
    JOBOBJECT_EXTENDED_LIMIT_INFORMATION limits{ };
    limits.BasicLimitInformation.LimitFlags = JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE;
    if(!SetInformationJobObject(process->job, JobObjectExtendedLimitInformation, &limits, sizeof limits)) close_handle(process->job);
  }

  STARTUPINFOEXW startup{ };
  startup.StartupInfo.cb = sizeof startup;
  startup.StartupInfo.dwFlags = STARTF_USESTDHANDLES;
  startup.StartupInfo.hStdInput = child.in;
  startup.StartupInfo.hStdOutput = child.out;
  startup.StartupInfo.hStdError = child.err;
  startup.lpAttributeList = attributes;
  PROCESS_INFORMATION info{ };
  const std::wstring directory = widen(config_.directory);
  // CREATE_NO_WINDOW: a console engine started from the desktop app opens no console window;
  // CREATE_SUSPENDED: it is in its job before it can start another process
  const BOOL started = CreateProcessW(nullptr, command_line.data(), nullptr, nullptr, TRUE,
                                      EXTENDED_STARTUPINFO_PRESENT | CREATE_NO_WINDOW | CREATE_SUSPENDED, nullptr,
                                      directory.empty() ? nullptr : directory.c_str(), &startup.StartupInfo, &info);
  const DWORD error = started ? 0 : GetLastError();
  DeleteProcThreadAttributeList(attributes);
  if(!started)
    throw EngineError(EngineError::Kind::start_failed,
                      config_.name + ": cannot start '" + args[0] + "'" +
                        (config_.directory.empty() ? "" : " in '" + config_.directory + "'") + ": " + system_message(error));
  // without a job (none to be had, or the system refuses) the engine still plays, and
  // kill_process ends it alone
  if(process->job && !AssignProcessToJobObject(process->job, info.hProcess)) close_handle(process->job);
  ResumeThread(info.hThread);
  CloseHandle(info.hThread);
  process->process = info.hProcess;
  process_ = std::move(process);
}

void Engine::send(const std::string& line) {
  if(!process_ || !process_->input) throw EngineError(EngineError::Kind::crashed, config_.name + ": not running");
  if(config_.debug) std::cerr << config_.name << " < " << line << '\n';
  const std::string data = line + '\n';
  size_t done = 0;
  while(done < data.size()) {
    DWORD written{ };
    if(!WriteFile(process_->input, data.data() + done, static_cast<DWORD>(data.size() - done), &written, nullptr) ||
       written == 0)
      throw EngineError(EngineError::Kind::crashed, config_.name + ": engine exited");
    done += written;
  }
}

std::optional<std::string> Engine::read_line(const long long deadline_ms) {
  while(true) {
    if(cancel_ && cancel_->load()) abandon();
    if(const auto newline = buffer_.find('\n'); newline != std::string::npos) {
      std::string line = buffer_.substr(0, newline);
      buffer_.erase(0, newline + 1);
      if(!line.empty() && line.back() == '\r') line.pop_back();
      if(config_.debug) std::cerr << config_.name << " > " << line << '\n';
      return line;
    }
    if(!process_ || !process_->output) throw EngineError(EngineError::Kind::crashed, config_.name + ": not running");
    const long long left = deadline_ms - now_ms();
    if(left <= 0) return std::nullopt;
    auto& io = *process_;
    if(!io.pending) {
      // one read stays outstanding across calls until it completes
      ResetEvent(io.event);
      io.overlapped = OVERLAPPED{ };
      io.overlapped.hEvent = io.event;
      DWORD got{ };
      if(ReadFile(io.output, io.chunk, sizeof io.chunk, &got, &io.overlapped)) {
        buffer_.append(io.chunk, got);
        continue;
      }
      if(GetLastError() != ERROR_IO_PENDING) throw EngineError(EngineError::Kind::crashed, config_.name + ": engine exited");
      io.pending = true;
    }
    const DWORD wait = WaitForSingleObject(io.event, static_cast<DWORD>(std::min(left, cancel_ ? 50LL : 1000LL)));
    if(wait == WAIT_TIMEOUT) continue;
    if(wait != WAIT_OBJECT_0) throw EngineError(EngineError::Kind::crashed, config_.name + ": wait failed");
    io.pending = false;
    DWORD got{ };
    if(!GetOverlappedResult(io.output, &io.overlapped, &got, FALSE))
      throw EngineError(EngineError::Kind::crashed, config_.name + ": engine exited");
    buffer_.append(io.chunk, got);
  }
}

void Engine::kill_process() {
  buffer_.clear();
  if(!process_) return;
  if(process_->job) TerminateJobObject(process_->job, 1);
  if(process_->process && WaitForSingleObject(process_->process, 0) == WAIT_TIMEOUT) {
    TerminateProcess(process_->process, 1);
    WaitForSingleObject(process_->process, INFINITE);
  }
  process_.reset();
}

void Engine::stop(const int grace_ms) {
  if(!running()) return;
  try {
    send("quit");
  } catch(const EngineError&) {
  }
  close_handle(process_->input);
  WaitForSingleObject(process_->process, static_cast<DWORD>(grace_ms));
  kill_process();
}

void kill_engines_on_signals() {}

#else

namespace {

// The process groups of the running engines, for the signal handler (which may take no
// lock); an engine beyond the last place is only missed there.
std::array<std::atomic<pid_t>, 1024> engine_groups;
static_assert(std::atomic<pid_t>::is_always_lock_free);

void replace_group(const pid_t from, const pid_t to) {
  for(auto& group : engine_groups)
    if(pid_t expected = from; group.compare_exchange_strong(expected, to)) return;
}

extern "C" void kill_engines_and_die(const int signal_number) {
  for(const auto& group : engine_groups)
    if(const pid_t pid = group.load(); pid > 0) kill(-pid, SIGKILL);
  // as it would have ended without the handler (SA_RESETHAND)
  raise(signal_number);
}

}  // namespace

void kill_engines_on_signals() {
  for(const int number : { SIGINT, SIGTERM, SIGHUP, SIGQUIT }) {
    struct sigaction action{ };
    // one that is ignored stays so (nohup)
    if(sigaction(number, nullptr, &action) != 0 || action.sa_handler == SIG_IGN) continue;
    action = { };
    action.sa_handler = kill_engines_and_die;
    action.sa_flags = SA_RESETHAND;
    sigaction(number, &action, nullptr);
  }
}

Engine::Engine(EngineConfig config) : config_(std::move(config)) {}

Engine::~Engine() {
  try {
    stop(200);
  } catch(...) {
  }
}

bool Engine::running() const { return process_ > 0; }

void Engine::spawn() {
  // a write to an engine that has died must fail with EPIPE, not kill Akhara
  signal(SIGPIPE, SIG_IGN);

  std::vector<std::string> args;
  try {
    args = split_command(config_.command);
  } catch(const std::invalid_argument& e) {
    throw EngineError(EngineError::Kind::start_failed, e.what());
  }
  if(args.empty()) throw EngineError(EngineError::Kind::start_failed, config_.name + ": empty engine command");
  std::vector<char*> argv;
  for(auto& arg : args) argv.push_back(arg.data());
  argv.push_back(nullptr);

  // pipes and fork under one lock, every descriptor close-on-exec: an engine spawned by
  // another thread must not inherit this engine's pipe ends (it would keep them open, and
  // this engine's exit would never read as end of file)
  static std::mutex spawn_mutex;
  std::unique_lock spawn_lock(spawn_mutex);
  int to_child[2], from_child[2], exec_error[2];
  if(pipe(to_child) != 0) throw EngineError(EngineError::Kind::start_failed, "pipe failed");
  if(pipe(from_child) != 0) {
    close(to_child[0]); close(to_child[1]);
    throw EngineError(EngineError::Kind::start_failed, "pipe failed");
  }
  if(pipe(exec_error) != 0) {
    close(to_child[0]); close(to_child[1]); close(from_child[0]); close(from_child[1]);
    throw EngineError(EngineError::Kind::start_failed, "pipe failed");
  }
  // dup2 onto stdin/stdout clears the flag on the copies the child keeps
  for(const int fd : { to_child[0], to_child[1], from_child[0], from_child[1], exec_error[0], exec_error[1] })
    fcntl(fd, F_SETFD, FD_CLOEXEC);

  const pid_t pid = fork();
  if(pid < 0) {
    for(const int fd : { to_child[0], to_child[1], from_child[0], from_child[1], exec_error[0], exec_error[1] }) close(fd);
    throw EngineError(EngineError::Kind::start_failed, "fork failed");
  }
  if(pid == 0) {
    // child: only async-signal-safe calls until exec
    signal(SIGPIPE, SIG_DFL);
    // a group of its own, which every process it starts joins: kill_process ends them all
    setpgid(0, 0);
    dup2(to_child[0], STDIN_FILENO);
    dup2(from_child[1], STDOUT_FILENO);
    // dup2 of a descriptor onto itself keeps close-on-exec (only when Akhara's own stdin
    // or stdout was closed)
    if(to_child[0] == STDIN_FILENO) fcntl(STDIN_FILENO, F_SETFD, 0);
    if(from_child[1] == STDOUT_FILENO) fcntl(STDOUT_FILENO, F_SETFD, 0);
    close(to_child[0]);
    close(from_child[1]);
    int error = 0;
    if(!config_.directory.empty() && chdir(config_.directory.c_str()) != 0) error = errno;
    if(error == 0) {
      execvp(argv[0], argv.data());
      error = errno;
    }
    (void)!write(exec_error[1], &error, sizeof error);
    _exit(127);
  }

  close(to_child[0]);
  close(from_child[1]);
  close(exec_error[1]);
  spawn_lock.unlock();
  process_ = pid;
  replace_group(0, pid);
  input_ = to_child[1];
  output_ = from_child[0];

  // the error pipe closes on a successful exec and carries errno otherwise
  int error = 0;
  ssize_t n;
  do n = read(exec_error[0], &error, sizeof error);
  while(n < 0 && errno == EINTR);
  close(exec_error[0]);
  if(n == static_cast<ssize_t>(sizeof error)) {
    kill_process();
    throw EngineError(EngineError::Kind::start_failed,
                      config_.name + ": cannot start '" + args[0] + "'" +
                        (config_.directory.empty() ? "" : " in '" + config_.directory + "'") + ": " + std::strerror(error));
  }
}

void Engine::send(const std::string& line) {
  if(input_ < 0) throw EngineError(EngineError::Kind::crashed, config_.name + ": not running");
  if(config_.debug) std::cerr << config_.name << " < " << line << '\n';
  const std::string data = line + '\n';
  size_t done = 0;
  while(done < data.size()) {
    const ssize_t n = write(input_, data.data() + done, data.size() - done);
    if(n < 0 && errno == EINTR) continue;
    if(n <= 0) throw EngineError(EngineError::Kind::crashed, config_.name + ": engine exited");
    done += static_cast<size_t>(n);
  }
}

std::optional<std::string> Engine::read_line(const long long deadline_ms) {
  while(true) {
    if(cancel_ && cancel_->load()) abandon();
    if(const auto newline = buffer_.find('\n'); newline != std::string::npos) {
      std::string line = buffer_.substr(0, newline);
      buffer_.erase(0, newline + 1);
      if(!line.empty() && line.back() == '\r') line.pop_back();
      if(config_.debug) std::cerr << config_.name << " > " << line << '\n';
      return line;
    }
    if(output_ < 0) throw EngineError(EngineError::Kind::crashed, config_.name + ": not running");
    const long long left = deadline_ms - now_ms();
    if(left <= 0) return std::nullopt;
    pollfd pfd{ output_, POLLIN, 0 };
    const int ready = poll(&pfd, 1, static_cast<int>(std::min(left, cancel_ ? 50LL : 1000LL)));
    if(ready < 0 && errno == EINTR) continue;
    if(ready < 0) throw EngineError(EngineError::Kind::crashed, config_.name + ": poll failed");
    if(ready == 0) continue;
    char chunk[4096];
    const ssize_t n = read(output_, chunk, sizeof chunk);
    if(n < 0 && errno == EINTR) continue;
    if(n <= 0) throw EngineError(EngineError::Kind::crashed, config_.name + ": engine exited");
    buffer_.append(chunk, static_cast<size_t>(n));
  }
}

void Engine::kill_process() {
  if(input_ >= 0) close(input_);
  if(output_ >= 0) close(output_);
  input_ = output_ = -1;
  buffer_.clear();
  if(process_ > 0) {
    // the group first: its id is taken only until the engine is waited for
    kill(-process_, SIGKILL);
    kill(process_, SIGKILL);
    replace_group(process_, 0);
    int status{ };
    while(waitpid(process_, &status, 0) < 0 && errno == EINTR) {}
  }
  process_ = -1;
}

void Engine::stop(const int grace_ms) {
  if(!running()) return;
  try {
    send("quit");
  } catch(const EngineError&) {
  }
  if(input_ >= 0) close(input_);
  input_ = -1;
  const long long deadline = now_ms() + grace_ms;
  while(now_ms() < deadline) {
    // WNOWAIT: kill_process still needs the group, for what the engine left running
    siginfo_t info{ };
    const int result = waitid(P_PID, static_cast<id_t>(process_), &info, WEXITED | WNOHANG | WNOWAIT);
    if((result == 0 && info.si_pid == process_) || (result < 0 && errno != EINTR)) break;
    usleep(5000);
  }
  kill_process();
}

#endif

void Engine::abandon() {
  // the reads below are not to end here again; the next game sets it anew
  cancel_ = nullptr;
  if(std::exchange(thinking_, false)) {
    const bool xboard = config_.protocol == Protocol::xboard;
    try {
      send(xboard ? "?" : "stop");
      const long long deadline = now_ms() + cancel_grace_ms;
      while(now_ms() < deadline) {
        const auto line = read_line(deadline);
        if(!line) break;
        const std::string word = line->substr(0, line->find(' '));
        if(xboard ? word == "move" || word == "resign" || word == "1-0" || word == "0-1" || word == "1/2-1/2" : word == "bestmove")
          throw EngineCancelled();
      }
    } catch(const EngineError&) {
      // it died: killed below, with what it started
    }
  }
  kill_process();
  throw EngineCancelled();
}

void Engine::start(const int timeout_ms) {
  if(running()) return;
  thinking_ = false;
  spawn();
  if(config_.protocol == Protocol::xboard) {
    try {
      start_xboard(timeout_ms);
    } catch(const EngineError& e) {
      kill_process();
      throw EngineError(EngineError::Kind::start_failed, e.what());
    }
    return;
  }
  try {
    options_.clear();
    send("uci");
    const long long deadline = now_ms() + timeout_ms;
    while(true) {
      auto line = read_line(deadline);
      if(!line) throw EngineError(EngineError::Kind::timed_out, config_.name + ": no uciok within " + std::to_string(timeout_ms) + " ms");
      if(*line == "uciok") break;
      if(line->rfind("id name ", 0) == 0) id_name_ = line->substr(8);
      else if(line->rfind("id author ", 0) == 0) id_author_ = line->substr(10);
      else if(auto option = parse_option_line(*line)) options_.push_back(std::move(*option));
    }
    // UCI_Chess960 only says how castling is written, and the game decides that: an engine
    // with the other value misreads a castling move and soon plays an illegal one
    bool has_chess960 = std::ranges::any_of(options_, [](const EngineOption& o) { return is_chess960_option(o.name); });
    for(const auto& [name, value] : config_.options) {
      if(is_chess960_option(name)) has_chess960 = true;
      else send("setoption name " + name + " value " + value);
    }
    if(has_chess960) send(std::string("setoption name UCI_Chess960 value ") + (make_rules(rules_variant_)->chess960() ? "true" : "false"));
    send("isready");
    wait_for("readyok", timeout_ms);
  } catch(const EngineError& e) {
    kill_process();
    throw EngineError(EngineError::Kind::start_failed, e.what());
  }
}


std::string Engine::wait_for(const std::string& token, const int timeout_ms) {
  const long long deadline = now_ms() + timeout_ms;
  while(true) {
    auto line = read_line(deadline);
    if(!line) throw EngineError(EngineError::Kind::timed_out, config_.name + ": no " + token + " within " + std::to_string(timeout_ms) + " ms");
    if(line->rfind(token, 0) == 0) return *line;
  }
}

void Engine::new_game(const int timeout_ms) {
  if(config_.protocol == Protocol::xboard) return new_game_xboard(timeout_ms);
  send("ucinewgame");
  send("isready");
  wait_for("readyok", timeout_ms);
}

std::string shift_move_ranks(const std::string& move, const int delta) {
  if(delta == 0) return move;
  std::string out;
  for(size_t i = 0; i < move.size();) {
    const char c = move[i];
    const bool file = c >= 'a' && c <= 'z';
    if(file && i + 1 < move.size() && std::isdigit(static_cast<unsigned char>(move[i + 1]))) {
      size_t end = i + 1;
      while(end < move.size() && std::isdigit(static_cast<unsigned char>(move[end]))) ++end;
      out += c;
      out += std::to_string(std::stoi(move.substr(i + 1, end - i - 1)) + delta);
      i = end;
    } else {
      out += c;
      ++i;
    }
  }
  return out;
}

namespace {

// N of "info ... nodes N ...", 0 without one
long long info_nodes(const std::string& line) {
  std::istringstream in(line);
  long long nodes = 0;
  for(std::string word; in >> word && word != "string" && word != "pv";)
    if(word == "nodes") return in >> nodes ? nodes : 0;
  return 0;
}

}  // namespace

BestMove Engine::go(const std::string& start_fen, const std::vector<std::string>& moves, const int white_ms,
                    const int black_ms, const int white_increment_ms, const int black_increment_ms,
                    const int timeout_ms, const long long nodes) {
  if(config_.protocol == Protocol::xboard)
    return go_xboard(start_fen, moves, white_ms, black_ms, white_increment_ms, black_increment_ms, timeout_ms);
  std::string position = "position fen " + start_fen;
  if(!moves.empty()) {
    position += " moves";
    for(const auto& move : moves) position += ' ' + shift_move_ranks(move, config_.first_rank - 1);
  }
  send(position);
  if(nodes > 0) send("go nodes " + std::to_string(nodes));
  else send("go wtime " + std::to_string(white_ms) + " btime " + std::to_string(black_ms) + " winc " +
       std::to_string(white_increment_ms) + " binc " + std::to_string(black_increment_ms));
  thinking_ = true;
  const struct Done {
    bool& thinking;
    ~Done() { thinking = false; }
  } done{ thinking_ };

  BestMove result;
  const long long deadline = now_ms() + timeout_ms;
  while(true) {
    auto line = read_line(deadline);
    if(!line) {
      // the engine is still thinking: it lost on time, and its process is of no further use
      kill_process();
      throw EngineError(EngineError::Kind::timed_out, config_.name + ": no bestmove in time");
    }
    if(line->rfind("info ", 0) == 0) {
      if(auto score = parse_info_score(*line)) result.score = score;
      // an engine that does not know "go nodes" thinks for good; said at once, not at the timeout
      if(nodes > 0 && info_nodes(*line) > 20 * nodes + 1'000'000) {
        kill_process();
        throw EngineError(EngineError::Kind::protocol,
                          config_.name + ": does not stop at " + std::to_string(nodes) + " nodes (go nodes is not supported?)");
      }
    } else if(line->rfind("bestmove", 0) == 0) {
      std::istringstream in(*line);
      std::string keyword;
      in >> keyword >> result.move;
      if(keyword != "bestmove" || result.move.empty())
        throw EngineError(EngineError::Kind::protocol, config_.name + ": malformed '" + *line + "'");
      result.move = shift_move_ranks(result.move, 1 - config_.first_rank);
      return result;
    }
  }
}

}  // namespace akhara
