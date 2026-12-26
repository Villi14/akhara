cmake_minimum_required(VERSION 3.25)

# Akhara referee: the rules of the 17-piece base (board, move generation, FEN, perft),
# copied from MaharajahCXX (headers/, sources/) and extended with nine pieces. No search,
# no evaluation: the referee checks the moves of the engines, it does not play.
project(AkharaReferee VERSION 0.1.0 LANGUAGES CXX)

# compile_commands.json in the build directory: clangd (see /.clangd) reads the flags and
# include paths from it
if(PROJECT_IS_TOP_LEVEL)
  set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
endif()

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

option(AKHARA_SANITIZE "Build with AddressSanitizer and UndefinedBehaviorSanitizer" OFF)
if(AKHARA_SANITIZE AND NOT MSVC)
  add_compile_options(-fsanitize=address,undefined -fno-omit-frame-pointer)
  add_link_options(-fsanitize=address,undefined)
endif()

# MSVC: the C runtime linked in, so akhara.exe runs without the Visual C++ redistributable
# (the app starts it from bin\, where the DLLs beside Akhara.exe are not searched)
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")

# Built inside the Flutter app (ui/windows/CMakeLists.txt), the referee would inherit its
# add_definitions(-DUNICODE -D_UNICODE), and Fairy-Stockfish calls the Windows API with
# narrow strings (GetModuleHandle, CreateFile): built as on its own, without them. Akhara's
# own code calls the W functions by name.
remove_definitions(-DUNICODE -D_UNICODE)

if(MSVC)
  add_compile_options(/W4)
else()
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

add_library(akhara_referee STATIC
  sources/Bitboard.cpp
  sources/Board.cpp
  sources/MagicNumbers.cpp
  sources/Perft.cpp
  sources/Zobrist.cpp
)
target_include_directories(akhara_referee PUBLIC headers)

# Fairy-Stockfish (git submodule, GPL-3) as the referee of any variants.ini game: its
# position code linked in, as pyffish and ffish do; the search is compiled but never runs.
set(FSF_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/fairy-stockfish/src")
if(NOT EXISTS "${FSF_DIR}/position.cpp")
  message(FATAL_ERROR "Fairy-Stockfish is missing: git submodule update --init")
endif()
file(GLOB FSF_SOURCES CONFIGURE_DEPENDS
  "${FSF_DIR}/*.cpp" "${FSF_DIR}/syzygy/*.cpp" "${FSF_DIR}/nnue/*.cpp" "${FSF_DIR}/nnue/features/*.cpp")
list(REMOVE_ITEM FSF_SOURCES "${FSF_DIR}/main.cpp" "${FSF_DIR}/pyffish.cpp" "${FSF_DIR}/ffishjs.cpp")
add_library(fairy_stockfish STATIC ${FSF_SOURCES})
target_include_directories(fairy_stockfish PUBLIC "${FSF_DIR}")
# pyffish's flags: 12x10 boards, magics from tables, no network inside the library
target_compile_definitions(fairy_stockfish PUBLIC LARGEBOARDS PRECOMPUTED_MAGICS NNUE_EMBEDDING_OFF IS_64BIT)
set_target_properties(fairy_stockfish PROPERTIES CXX_STANDARD 17)
if(MSVC)
  target_compile_options(fairy_stockfish PRIVATE /W0)
else()
  target_compile_options(fairy_stockfish PRIVATE -w)
endif()
find_package(Threads REQUIRED)
target_link_libraries(fairy_stockfish PUBLIC Threads::Threads)

# Tournament core (engine processes, games, tournaments, PGN) and the akhara CLI.
add_library(akhara_core STATIC
  sources/Book.cpp
  sources/Cli.cpp
  sources/Engine.cpp
  sources/FsfRules.cpp
  sources/Game.cpp
  sources/Json.cpp
  sources/Rules.cpp
  sources/Tournament.cpp
  sources/Xboard.cpp
)
target_include_directories(akhara_core PUBLIC headers)
target_link_libraries(akhara_core PUBLIC akhara_referee PRIVATE fairy_stockfish)
# FSF's C++17 headers in a C++23 file: their enum arithmetic is deprecated there
if(NOT MSVC)
  set_source_files_properties(sources/FsfRules.cpp PROPERTIES COMPILE_OPTIONS "-Wno-deprecated-enum-enum-conversion")
endif()

# target akhara_cli, file akhara: the Linux app's own target is "akhara" when the UI
# builds this directory in (ui/linux/CMakeLists.txt)
add_executable(akhara_cli sources/main.cpp)
set_target_properties(akhara_cli PROPERTIES OUTPUT_NAME akhara)
target_link_libraries(akhara_cli PRIVATE akhara_core)

# Akhara Sparring: a small alpha-beta UCI engine that plays all 17 pieces, for real games
# in the lab (lab/suites) next to Fairy-Stockfish and,
# bundled with the app, for a first tournament without any engine of the user's own
add_executable(akhara_sparring sparring/Sparring.cpp)
target_link_libraries(akhara_sparring PRIVATE akhara_referee)

option(AKHARA_BUILD_TESTS "Build the referee and core tests" ON)
if(NOT AKHARA_BUILD_TESTS)
  return()
endif()

enable_testing()
include(FetchContent)
FetchContent_Declare(
  googletest
  GIT_REPOSITORY https://github.com/google/googletest
  GIT_TAG v1.18.0
)
FetchContent_MakeAvailable(googletest)

file(GLOB TEST_SOURCES CONFIGURE_DEPENDS tests/*.cpp)
# scriptable UCI engine the core tests play against
add_executable(akhara_fake_engine tests/fake_engine/FakeEngine.cpp)
target_link_libraries(akhara_fake_engine PRIVATE akhara_core)
add_executable(akhara_referee_tests ${TEST_SOURCES})
target_link_libraries(akhara_referee_tests PRIVATE akhara_core GTest::gtest_main)
target_compile_definitions(akhara_referee_tests PRIVATE AKHARA_FAKE_ENGINE="$<TARGET_FILE:akhara_fake_engine>"
  AKHARA_VARIANTS_DIR="${CMAKE_CURRENT_SOURCE_DIR}/fsf")
add_dependencies(akhara_referee_tests akhara_fake_engine)
include(GoogleTest)
gtest_discover_tests(akhara_referee_tests)

# akhara --json with stdin left open, as the UI runs it, and an engine that cannot start:
# it must report the error and exit 1, not wait for stdin to close (the live screen hung at
# "Running"). A fifo fed by sleep holds stdin open longer than the test's timeout.
if(UNIX)
  add_test(NAME cli_json_engine_cannot_start_exits
    COMMAND sh -c "f=\"\$(mktemp -u)\" && mkfifo \"\$f\" && { sleep 30 > \"\$f\" & s=\$!; \
\"$<TARGET_FILE:akhara_cli>\" --json --engine name=A \"cmd=$<TARGET_FILE:akhara_fake_engine>\" \
--engine name=Broken cmd=/nonexistent/engine --rounds 1 --tc 1+0.01 < \"\$f\" > /dev/null 2>&1; c=\$?; \
kill \$s; rm -f \"\$f\"; test \$c -eq 1; }")
  set_tests_properties(cli_json_engine_cannot_start_exits PROPERTIES TIMEOUT 10)
  add_test(NAME cli_signal_kills_the_engines
    COMMAND sh "${CMAKE_CURRENT_SOURCE_DIR}/tests/signal_kills_engines.sh" "$<TARGET_FILE:akhara_cli>" "$<TARGET_FILE:akhara_fake_engine>")
  set_tests_properties(cli_signal_kills_the_engines PROPERTIES TIMEOUT 20)
endif()
