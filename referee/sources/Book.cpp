// The built-in openings (Book.h).
//
// The chess lines are standard theory, chosen for Akhara: each position within 90
// centipawns by Fairy-Stockfish (NNUE, 0.7 s). The armies are seven different pieces of the
// base and the king in random order, within 35 centipawns by Akhara Sparring (1 s).

#include "Book.h"

#include "Constants.h"
#include "Rules.h"

#include <array>
#include <cctype>
#include <sstream>
#include <stdexcept>

namespace akhara {

namespace {

constexpr const char* chess_lines[]{
  "d4 Nf6 c4 g6 Nc3 d5 Nf3 Bg7 Bg5 Ne4",
  "Nf3 d5 c4 d4 g3 Nc6 Bg2 e5",
  "e4 c5 Nf3 d6 d4 cxd4 Nxd4 Nf6 Nc3 g6",
  "e4 e5 Nc3 Nf6 g3 d5 exd5 Nxd5",
  "d4 Nf6 c4 e6 Nf3 b6 g3 Ba6 b3 Bb4+",
  "d4 d5 c4 e6 Nc3 c5 cxd5 exd5 Nf3 Nc6",
  "d4 f5 g3 Nf6 Bg2 g6 Nf3 Bg7",
  "d4 Nf6 c4 e6 Nc3 Bb4 Qc2 d5 cxd5 exd5",
  "c4 Nf6 Nc3 g6 e4 d6 g3 Bg7",
  "d4 e6 c4 Bb4+ Bd2 a5",
  "d4 d5 c4 e6 Nc3 Nf6 Bg5 Be7 e3 O-O",
  "e4 e5 Nf3 Nc6 Bc4 Bc5 b4 Bxb4 c3 Ba5",
  "e4 e5 Nf3 Nc6 Bc4 Bc5 c3 Nf6 d3 d6",
  "Nf3 Nf6 c4 b6 g3 Bb7 Bg2 e6",
  "d4 Nf6 c4 e6 Nc3 Bb4 e3 O-O Bd3 d5",
  "c4 e6 Nf3 d5 b3 Nf6 Bb2 Be7",
  "d4 d5 c4 e6 Nc3 Be7 Nf3 Nf6 Bf4 O-O",
  "d4 d5 Bf4 Nf6 e3 e6 Nf3 Bd6",
  "d4 d5 c4 dxc4 e4 e5 Nf3 exd4",
  "Nc3 d5 d4 Nf6 Bf4 a6",
  "d4 d5 Nc3 Nf6 Bg5 Nbd7",
  "d4 Nf6 Nf3 g6 Bf4 Bg7 e3 O-O",
  "c4 e5 g3 Nf6 Bg2 d5 cxd5 Nxd5",
  "e4 e5 Nf3 Nf6 d4 Nxe4 Bd3 d5",
  "e4 e5 Nc3 Nf6 f4 d5 fxe5 Nxe4",
  "e4 e5 Nf3 Nc6 Bc4 Nf6 Ng5 d5 exd5 Na5",
  "e4 c5 Nf3 e6 d4 cxd4 Nxd4 a6 Bd3 Nf6",
  "d4 d5 Nf3 Nf6 e3 e6 Bd3 c5",
  "e4 e5 Nf3 d6 d4 exd4 Nxd4 Nf6",
  "c4 e5 Nc3 Nf6 Nf3 Nc6 g3 Bb4 Bg2 O-O",
  "d4 d5 c4 e5 dxe5 d4 Nf3 Nc6",
  "d4 f5 Nc3 Nf6 Bg5 d5",
  "e4 c6 d4 d5 exd5 cxd5 Bd3 Nc6 c3 Nf6",
  "e4 e6 d4 d5 Nc3 Nf6 e5 Nfd7 f4 c5",
  "d4 d5 e3 Nf6 Bd3 c5 c3 Nc6 f4 Bg4",
  "b4 e5 Bb2 Bxb4 Bxe5 Nf6",
  "d4 Nf6 c4 g6 Nc3 Bg7 e4 d6 f3 O-O Be3 e5",
  "Nf3 d5 c4 c6 g3 Nf6 Bg2 dxc4",
  "e4 e5 Nf3 Nc6 Nc3 Nf6 d4 exd4 Nxd4 Bb4",
  "d4 Nf6 c4 g6 Nc3 Bg7 e4 d6 Be2 O-O Bg5 c5",
  "d4 d5 c4 e6 Nf3 Nf6 g3 dxc4 Bg2 a6",
  "d4 Nf6 c4 g6 Nc3 d5 Bf4 Bg7 e3 c5",
  "e4 e6 d4 d5 Nc3 Bb4 e5 c5 a3 Bxc3+ bxc3 Ne7",
  "e4 g6 d4 Bg7 Nc3 d6 Be3 a6",
  "f4 d5 Nf3 g6 g3 Bg7 Bg2 Nf6",
  "d4 Nf6 c4 e6 Nf3 b6 g3 Bb7 Bg2 Be7",
  "e4 c5 c3 Nf6 e5 Nd5 d4 cxd4",
  "e4 e6 d4 d5 Nd2 c5 exd5 exd5",
  "e4 e5 Nf3 d6 d4 Nf6 Nc3 Nbd7",
  "d4 d6 c4 e5 Nf3 e4 Ng5 f5",
  "f4 d5 Nf3 Nf6 e3 g6",
  "c4 c5 Nf3 Nf6 Nc3 Nc6 g3 d5",
  "d4 d5 c4 c6 Nf3 Nf6 Nc3 e6 e3 Nbd7",
  "d4 Nf6 Nf3 g6 Bg5 Bg7 Nbd2 O-O",
  "Nf3 d5 c4 e6 g3 Nf6 Bg2 d4",
  "e4 c5 Nf3 d6 d4 cxd4 Nxd4 Nf6 Nc3 a6",
  "Nf3 d5 g3 g6 Bg2 Bg7 d4 Nf6",
  "e4 c5 Nf3 Nc6 Bb5 g6 O-O Bg7",
  "e4 e5 Nf3 Nc6 d4 exd4 Nxd4 Nf6",
  "e4 c6 d4 d5 e5 c5 dxc5 e6",
  "e4 e5 Nf3 Nc6 Bc4 Bc5 O-O Nf6 d3 O-O",
  "e4 c5 Nf3 Nc6 d4 cxd4 Nxd4 g6 Nc3 Bg7",
  "c4 c6 Nf3 d5 b3 Bf5 Bb2 e6",
  "Nf3 d5 g3 Nf6 Bg2 c6 O-O Bg4",
  "e4 e5 Nf3 Nc6 d4 exd4 Nxd4 Bc5 Be3 Qf6",
  "e4 e6 d4 d5 exd5 exd5 Nf3 Nf6",
  "e4 e6 d4 d5 e5 c5 c3 Nc6 Nf3 Qb6",
  "e4 e5 Bc4 Nf6 d3 c6 Nf3 d5",
  "d4 Nf6 c4 g6 Nf3 Bg7 g3 O-O Bg2 d6",
  "e4 c6 d4 d5 exd5 cxd5 c4 Nf6 Nc3 e6",
  "e4 c5 Nf3 Nc6 d4 cxd4 Nxd4 g6 c4 Bg7",
  "d4 d5 c4 e6 Nf3 Nf6 g3 Be7 Bg2 O-O",
  "e4 e5 Nf3 Nc6 Bb5 a6 Ba4 d6 c3 Bd7",
  "e4 c6 d4 d5 Nc3 dxe4 Nxe4 Bf5 Ng3 Bg6",
  "d4 Nf6 c4 g6 g3 c6 Bg2 d5",
  "d4 Nf6 Bg5 Ne4 Bf4 d5",
  "c4 c6 e4 d5 exd5 cxd5 d4 Nf6",
  "e4 c5 Nf3 e6 d4 cxd4 Nxd4 Nc6 Nc3 Qc7",
  "e4 c5 Nc3 Nc6 f4 g6 Nf3 Bg7",
  "Nf3 c5 c4 Nc6 Nc3 Nf6 e3 e6",
  "d4 Nf6 c4 g6 Nc3 Bg7 e4 d6 f4 O-O Nf3 c5",
  "c4 e5 Nc3 Nf6 Nf3 Nc6 g3 d5 cxd5 Nxd5",
  "d4 d5 c4 e6 Nc3 c6 Nf3 dxc4 a4 Bb4",
  "e4 e6 d4 d5 Nc3 Nf6 Bg5 Be7 e5 Nfd7",
  "e4 e5 Nf3 Nc6 c3 Nf6 d4 Nxe4",
  "d4 Nf6 c4 g6 Nc3 d5 Nf3 Bg7 Qb3 dxc4",
  "d4 Nf6 c4 e6 Nc3 Bb4 Qc2 O-O a3 Bxc3+",
  "e4 e5 f4 exf4 Nf3 g5",
  "e4 e5 Nf3 Nc6 d4 exd4 Bc4 Nf6",
  "d4 Nf6 c4 e6 Nc3 Bb4 Nf3 b6 Bg5 Bb7",
  "d4 d5 c4 dxc4 Nf3 Nf6 e3 e6 Bxc4 c5",
  "Nf3 d5 b3 Bg4 Bb2 Nd7",
  "c4 Nf6 Nc3 e6 e4 d5 e5 d4",
  "e4 c5 Nc3 Nc6 g3 g6 Bg2 Bg7",
  "d4 d5 c4 e6 Nc3 Nf6 cxd5 exd5 Bg5 c6",
  "d4 f5 c4 Nf6 g3 e6 Bg2 Be7 Nf3 O-O",
  "d4 Nf6 c4 e6 Nf3 b6 a3 Bb7 Nc3 d5",
  "Nf3 Nf6 g3 g6 Bg2 Bg7 O-O O-O",
  "e4 e6 d4 d5 Nd2 Nf6 e5 Nfd7 Bd3 c5",
  "Nf3 Nf6 c4 g6 b4 Bg7 Bb2 O-O",
  "d4 d5 c4 c6 cxd5 cxd5 Nc3 Nf6 Bf4 Nc6",
  "d4 d5 c4 e6 Nc3 c6 e4 dxe4 Nxe4 Bb4+",
  "e4 Nc6 d4 d5 Nc3 dxe4 d5 Ne5",
  "Nf3 f5 g3 Nf6 Bg2 e6",
  "e4 c5 Nf3 d6 d4 cxd4 Nxd4 Nf6 Nc3 e6",
  "d4 d5 c4 c6 Nf3 Nf6 Nc3 e6 Bg5 h6",
  "c4 c5 Nf3 g6 d4 cxd4 Nxd4 Nc6",
  "g3 d5 Bg2 e5 d3 Nf6",
  "e4 d6 d4 Nf6 Nc3 g6 Nf3 Bg7",
  "e4 c5 Nf3 d6 d4 cxd4 Nxd4 Nf6 Nc3 Nc6",
  "d4 Nf6 c4 e6 Nf3 Bb4+ Bd2 Qe7 g3 Nc6",
  "e4 e6 d3 d5 Nd2 Nf6 Ngf3 c5",
  "c4 e5 Nc3 Bb4 Nd5 Be7",
  "e4 e5 Nf3 Nc6 Bb5 a6 Bxc6 dxc6 O-O f6",
  "d4 d5 c4 c6 Nf3 Nf6 e3 Bf5 Nc3 e6",
  "d4 Nf6 c4 e6 Nc3 Bb4 f3 d5 a3 Bxc3+",
  "c4 Nf6 Nc3 e6 Nf3 d5 d4 Bb4",
  "e4 e5 Nf3 Nc6 Bb5 Nf6 O-O Nxe4 d4 Nd6",
  "e4 e5 Nf3 Nc6 Bb5 Nf6 d3 Bc5",
  "e4 c5 c3 d5 exd5 Qxd5 d4 Nf6",
  "b3 d5 Bb2 Nf6 e3 e6",
  "e4 e5 Nf3 Nc6 Nc3 Nf6 Bb5 Bb4",
  "b3 e5 Bb2 Nc6 e3 Nf6",
  "d4 d5 Nf3 Nf6 Bf4 c5 e3 Nc6",
  "e4 c5 Nf3 d6 c3 Nf6 Be2 g6",
  "d4 Nf6 Bg5 e6 e4 h6 Bxf6 Qxf6",
  "d4 Nf6 c4 g6 Nc3 d5 cxd5 Nxd5 e4 Nxc3 bxc3 Bg7",
  "d4 d5 c4 c6 Nf3 Nf6 Nc3 a6 e3 b5",
  "c4 c5 Nc3 Nc6 g3 g6 Bg2 Bg7",
  "e4 e5 Nf3 Nc6 Bb5 a6 Ba4 Nf6 O-O Be7",
  "c4 e5 Nc3 Nc6 g3 g6 Bg2 Bg7",
  "d4 Nf6 Nf3 e6 Bg5 c5 e3 Be7",
  "e4 e5 Nf3 Nc6 Bc4 Nf6 d3 Be7",
  "c4 b6 d4 e6 e4 Bb7",
  "e4 e5 f4 exf4 Nf3 d5 exd5 Nf6",
  "e4 c6 Nc3 d5 Nf3 Bg4 h3 Bxf3 Qxf3 e6",
  "d4 Nf6 c4 c5 d5 b5 cxb5 a6",
  "c4 e6 Nf3 d5 g3 Nf6 Bg2 Be7",
  "c4 c5 Nf3 Nf6 d4 cxd4 Nxd4 e6",
  "Nf3 d5 g3 c5 Bg2 Nc6 d4 e6",
  "e4 c5 Nf3 Nc6 d4 cxd4 Nxd4 Nf6 Nc3 e5",
  "d4 d5 c4 c6 Nf3 Nf6 Nc3 dxc4 a4 Bf5",
  "e4 e5 Nf3 Nf6 Nxe5 d6 Nf3 Nxe4 Nc3 Nxc3",
  "e4 c5 Nf3 Nc6 Bb5 e6 O-O Nge7",
};

// Black's back rank; White's is the same in capitals
constexpr const char* armies[]{
  "bkachfgt", "hkymgfct", "kgrfztya", "uhqkxmcy", "qcgkftnu", "uckyxzbr", "wkyaqnfz", "zxknhbwm",
  "hmykqcrb", "fknhxabw", "rgnhfykw", "fkgqbtxc", "kwxzfrcg", "tbwgzfuk", "haqcnrky", "hgwfkqtn",
  "fkzacmgu", "bgcxfukr", "mbakuwyn", "gmbkxtwf", "rgznkxbh", "fncawkux", "krumtfbn", "xmczkagt",
  "krztgamh", "hrkcgymw", "zkugncmy", "twrbzykn", "uncykgmz", "hbkrtwyg", "akrwutgq", "qxhuftky",
  "zfuqknwr", "kqcrwhfx", "ywbtzunk", "ytbnzwka", "yqrfhwkc", "zubkxryt", "kzmugrhx", "wkmuxfbz",
  "xwfmhrnk", "aqukgwcm", "xyktuhbc", "hgbfwqka", "nxbqgatk", "rhfubwkz", "amftcwqk", "ztrkqucn",
  "utykzgqw", "xbkurqah", "whcutznk", "agkyxfwq", "nufxkctr", "nhbuykxw", "gabnxmkw", "wrzafukh",
  "qkzaywtn", "gknhxqwz", "yxhzwfka", "zunfbxqk", "ufnzkahx", "kaxnfbgh", "utnkyqbr", "kgbzxwyf",
  "xgzrwknq", "hkaynzur", "kbgraywf", "kwmaugbn", "amcyuhfk", "kgmaxtqz", "ukrnczyf", "nkzcqmxa",
  "ubngckzw", "ckxfrbtm", "tyxcnbkq", "crukyqnw", "hqkyzwgf", "cynhgaxk", "btmgkuwy", "byknrqfx",
  "tkcqahmz", "ywfkhxrq", "gnawqhkr", "nwturkfg", "kaxzghqm", "cyhrkbzu", "ktrxyuhm", "camkwbht",
  "fgmnaukh", "wnubykgc", "ykbqnwtx", "makgntuq", "azrngxhk", "bqtcurxk", "bkqgyrtw", "tgwkafxh",
  "yrtkaqcf", "qcfybkzn", "kqcmafby", "ukwmrazc",
};

std::string upper(std::string text) {
  for(char& c : text) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
  return text;
}

std::vector<std::string> chess() {
  std::vector<std::string> fens;
  const auto rules = make_rules("");
  for(const std::string line : chess_lines) {
    if(rules->set_fen(std::string(maharajah::Fen::start_position))) throw std::logic_error("start position");
    std::istringstream moves(line);
    for(std::string san; moves >> san;)
      if(!rules->play(rules->to_uci(san))) throw std::logic_error("built-in opening: " + san + " in " + line);
    // the six fields every engine reads, without Akhara's own
    std::istringstream fields(rules->fen());
    std::string fen, field;
    for(int i = 0; i < 6 && fields >> field; ++i) fen += (i ? " " : "") + field;
    fens.push_back(fen);
  }
  return fens;
}

std::vector<std::string> base17() {
  std::vector<std::string> fens;
  for(const std::string army : armies)
    fens.push_back(army + "/pppppppp/8/8/8/8/PPPPPPPP/" + upper(army) + " w - - 0 1 Vv a2b2c2d2e2f2g2h2a7b7c7d7e7f7g7h7");
  return fens;
}

// The position of a Scharnagl number, 0 to 959 (518 = the orthodox one)
std::string chess960_position(int number) {
  std::string rank(8, ' ');
  const auto place = [&](const char piece, int free_square) {
    for(char& c : rank)
      if(c == ' ' && free_square-- == 0) {
        c = piece;
        return;
      }
  };
  rank[number % 4 * 2 + 1] = 'b';
  number /= 4;
  rank[number % 4 * 2] = 'b';
  number /= 4;
  place('q', number % 6);
  number /= 6;
  constexpr std::array<std::pair<int, int>, 10> knights{ { { 0, 1 }, { 0, 2 }, { 0, 3 }, { 0, 4 }, { 1, 2 },
                                                           { 1, 3 }, { 1, 4 }, { 2, 3 }, { 2, 4 }, { 3, 4 } } };
  place('n', knights[number].first);
  place('n', knights[number].second - 1);
  for(const char piece : { 'r', 'k', 'r' }) place(piece, 0);
  const std::string rooks{ static_cast<char>('a' + rank.rfind('r')), static_cast<char>('a' + rank.find('r')) };
  return rank + "/pppppppp/8/8/8/8/PPPPPPPP/" + upper(rank) + " w " + upper(rooks) + rooks + " - 0 1";
}

std::vector<std::string> chess960() {
  std::vector<std::string> fens;
  // 397 has no common factor with 960: every number once, neighbours far apart
  for(int i = 0; i < 960; ++i) fens.push_back(chess960_position((i * 397 + 100) % 960));
  return fens;
}

}  // namespace

const std::vector<std::string>& builtin_books() {
  static const std::vector<std::string> names{ "chess", "base17", "chess960" };
  return names;
}

std::vector<std::string> builtin_openings(const std::string& name) {
  if(name == "chess") return chess();
  if(name == "base17") return base17();
  if(name == "chess960") return chess960();
  std::string known;
  for(const auto& book : builtin_books()) known += (known.empty() ? "" : ", ") + book;
  throw std::invalid_argument("--openings: no built-in openings '" + name + "' (there are " + known + ")");
}

}  // namespace akhara
