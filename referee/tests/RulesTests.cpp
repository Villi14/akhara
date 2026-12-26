// The referee's two kinds of rules: Akhara's own and Fairy-Stockfish's (make_rules).

#include "../headers/Bitboard.h"
#include "../headers/Board.h"
#include "../headers/Engine.h"
#include "../headers/Game.h"
#include "../headers/Json.h"
#include "../headers/Rules.h"
#include "gtest/gtest.h"

#include <algorithm>
#include <array>
#include <cctype>
#include <cstdio>
#include <filesystem>
#include <fstream>
#include <random>
#include <sstream>
#include <string>
#include <string_view>
#include <vector>

namespace akhara {
namespace {

bool contains(const std::vector<std::string>& moves, const std::string& move) {
  return std::ranges::find(moves, move) != moves.end();
}

TEST(rules, akhara_rules_play_the_orthodox_start) {
  const auto rules = make_rules();
  EXPECT_TRUE(rules->white_to_move());
  EXPECT_EQ(rules->legal_moves().size(), 20u);
  EXPECT_EQ(rules->variant_tag(), "");
  EXPECT_EQ(rules->san("g1f3"), "Nf3");
  EXPECT_FALSE(rules->play("e2e5"));
  EXPECT_TRUE(rules->play("e2e4"));
  EXPECT_FALSE(rules->white_to_move());
  EXPECT_EQ(rules->to_uci("e5"), "e7e5");
  EXPECT_EQ(rules->to_uci("Qh4"), "");
  EXPECT_FALSE(rules->game_end());
}

TEST(rules, akhara_rules_count_full_moves_in_the_fen) {
  const auto rules = make_rules();
  ASSERT_FALSE(rules->set_fen("rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 7"));
  ASSERT_TRUE(rules->play("e7e5"));
  EXPECT_NE(rules->fen().find(" w KQkq e6 0 8"), std::string::npos) << rules->fen();
}

TEST(rules, akhara_rules_see_checkmate) {
  const auto rules = make_rules();
  for(const char* move : { "f2f3", "e7e5", "g2g4", "d8h4" }) ASSERT_TRUE(rules->play(move)) << move;
  const auto end = rules->game_end();
  ASSERT_TRUE(end);
  EXPECT_EQ(end->outcome, Outcome::black_wins);
  EXPECT_EQ(end->termination, Termination::checkmate);
}

TEST(rules, akhara_rules_see_bishops_of_one_colour_as_dead) {
  const auto rules = make_rules();
  // h8, f4, e3: all dark squares
  ASSERT_FALSE(rules->set_fen("7B/8/8/3k4/5B2/4b3/2K5/8 w - - 0 1"));
  const auto end = rules->game_end();
  ASSERT_TRUE(end);
  EXPECT_EQ(end->termination, Termination::insufficient_material);
  // a light-square bishop (g8) can still mate
  ASSERT_FALSE(rules->set_fen("6B1/8/8/3k4/5B2/4b3/2K5/8 w - - 0 1"));
  EXPECT_FALSE(rules->game_end());
}

TEST(rules, fsf_chess_sees_the_same_checkmate) {
  const auto rules = make_rules("chess");
  EXPECT_EQ(rules->variant_tag(), "");
  EXPECT_EQ(rules->legal_moves().size(), 20u);
  for(const char* move : { "f2f3", "e7e5", "g2g4" }) ASSERT_TRUE(rules->play(move)) << move;
  EXPECT_EQ(rules->san("d8h4"), "Qh4#");
  ASSERT_TRUE(rules->play("d8h4"));
  const auto end = rules->game_end();
  ASSERT_TRUE(end);
  EXPECT_EQ(end->outcome, Outcome::black_wins);
  EXPECT_EQ(end->termination, Termination::checkmate);
}

TEST(rules, fsf_capablanca_has_ten_files) {
  const auto rules = make_rules("capablanca");
  EXPECT_EQ(rules->variant_tag(), "capablanca");
  EXPECT_EQ(rules->legal_moves().size(), 28u);
  EXPECT_TRUE(contains(rules->legal_moves(), "j2j4"));
  EXPECT_TRUE(rules->play("i1h3"));
  EXPECT_FALSE(rules->play("i1h3"));
}

TEST(rules, fsf_shogi_drops_a_captured_piece) {
  const auto rules = make_rules("shogi");
  EXPECT_EQ(rules->legal_moves().size(), 30u);
  // the bishops' diagonal opened, then the bishop takes its counterpart and is retaken
  for(const char* move : { "c3c4", "g7g6", "b2h8+", "g9h8" }) ASSERT_TRUE(rules->play(move)) << move;
  const auto moves = rules->legal_moves();
  EXPECT_TRUE(std::ranges::any_of(moves, [](const std::string& m) { return m.rfind("B@", 0) == 0; }));
  EXPECT_TRUE(rules->play("B@e5"));
  EXPECT_NE(rules->fen().find('['), std::string::npos);
}

TEST(rules, fsf_xiangqi_stalemate_loses) {
  const auto rules = make_rules("xiangqi");
  EXPECT_EQ(rules->legal_moves().size(), 44u);
  // red king d1, not in check, without a move: the chariot holds d2, and e1 would face
  // the black king on the open e file
  ASSERT_FALSE(rules->set_fen("4k4/9/9/9/9/9/9/9/r8/3K5 w - - 0 1"));
  const auto end = rules->game_end();
  ASSERT_TRUE(end);
  EXPECT_EQ(end->outcome, Outcome::black_wins);
  EXPECT_EQ(end->termination, Termination::variant_rule);
}

TEST(rules, fsf_shatranj_bare_king_is_forced_one_ply_early) {
  const auto rules = make_rules("shatranj");
  // Black bared, to move: it may bare White back, but its king cannot reach the knight
  ASSERT_FALSE(rules->set_fen("8/6k1/8/4N3/4K3/8/8/8 b - - 0 83"));
  EXPECT_FALSE(rules->game_end());
  const auto forced = rules->forced_end();
  ASSERT_TRUE(forced);
  EXPECT_EQ(forced->outcome, Outcome::white_wins);
  EXPECT_EQ(forced->termination, Termination::variant_rule);
  EXPECT_FALSE(rules->game_end());  // forced_end leaves the position as it was
  // the knight next to the king: Kxf6 bares White back, the game goes on
  ASSERT_FALSE(rules->set_fen("8/6k1/5N2/8/4K3/8/8/8 b - - 0 83"));
  EXPECT_FALSE(rules->forced_end());
  // the start: no end in sight
  ASSERT_FALSE(rules->set_fen(rules->start_fen()));
  EXPECT_FALSE(rules->forced_end());
}

TEST(rules, fsf_bare_kings_are_a_dead_draw) {
  const auto shatranj = make_rules("shatranj");
  ASSERT_FALSE(shatranj->set_fen("8/6k1/8/8/4K3/8/8/8 w - - 0 90"));
  const auto end = shatranj->game_end();
  ASSERT_TRUE(end);
  EXPECT_EQ(end->outcome, Outcome::draw);
  EXPECT_EQ(end->termination, Termination::insufficient_material);
  ASSERT_FALSE(shatranj->set_fen("8/6k1/8/8/4K3/8/8/q7 w - - 0 90"));
  EXPECT_FALSE(shatranj->game_end());
}

TEST(rules, fsf_bare_kings_play_on_with_a_flag_or_a_hand) {
  // king of the hill: a king may still reach the centre
  const auto koth = make_rules("kingofthehill");
  ASSERT_FALSE(koth->set_fen("8/6k1/8/8/8/8/1K6/8 w - - 0 1"));
  EXPECT_FALSE(koth->game_end());
}

TEST(rules, unknown_variant_and_bad_fen_are_refused) {
  EXPECT_THROW((void)make_rules("no-such-variant"), std::invalid_argument);
  const auto rules = make_rules("capablanca");
  EXPECT_TRUE(rules->set_fen("rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"));
}

TEST(rules, one_fsf_variant_at_a_time) {
  const auto shogi = make_rules("shogi");
  EXPECT_THROW((void)make_rules("xiangqi"), std::invalid_argument);
  EXPECT_NO_THROW((void)make_rules("shogi"));
  EXPECT_NO_THROW((void)make_rules());
}

TEST(rules, variant_file_adds_its_variants) {
  const auto path = std::filesystem::temp_directory_path() / "akhara_rules_test.ini";
  {
    std::ofstream out(path);
    out << "[minichess:chess]\nmaxRank = 6\nmaxFile = e\n"
           "startFen = rnbqk/ppppp/5/5/PPPPP/RNBQK w - - 0 1\ncastling = false\ndoubleStep = false\n";
  }
  EXPECT_EQ(load_variant_file(path.string()), std::vector<std::string>{ "minichess" });
  std::filesystem::remove(path);
  EXPECT_TRUE(contains(fsf_variants(), "minichess"));
  const auto rules = make_rules("minichess");
  EXPECT_EQ(rules->start_fen(), "rnbqk/ppppp/5/5/PPPPP/RNBQK w - - 0 1");
  EXPECT_TRUE(rules->play("a2a3"));
  EXPECT_THROW((void)load_variant_file("/no/such/file.ini"), std::invalid_argument);
}

TEST(rules, xboard_san_in_a_fsf_variant) {
  const auto start = make_rules("capablanca")->start_fen();
  EXPECT_EQ(xboard_move_to_uci(start, { }, "Nh3", "capablanca"), "i1h3");
}

TEST(rules, games_describe_their_board_and_pieces) {
  const auto own = make_rules()->describe();
  EXPECT_EQ(own.variant, "");
  EXPECT_EQ(own.files, 8);
  EXPECT_EQ(own.pieces.size(), 18u);
  const auto xiangqi = make_rules("xiangqi")->describe();
  EXPECT_EQ(xiangqi.files, 9);
  EXPECT_EQ(xiangqi.board_style, "xiangqi");
  EXPECT_EQ(make_rules("shogi")->describe().board_style, "shogi");
  EXPECT_EQ(xiangqi.ranks, 10);
  EXPECT_FALSE(xiangqi.hands);
  const auto advisor = std::ranges::find_if(xiangqi.pieces, [](const auto& p) { return p.letter == 'A'; });
  ASSERT_NE(advisor, xiangqi.pieces.end());
  EXPECT_EQ(advisor->betza, "F");
  const auto shogi = make_rules("shogi")->describe();
  EXPECT_TRUE(shogi.hands);
  const std::string json = game_json(shogi);
  EXPECT_EQ(json.rfind("{\"event\":\"game\",\"variant\":\"shogi\",\"board_style\":\"shogi\",\"files\":9,\"ranks\":9,\"hands\":true,", 0), 0u) << json;
  EXPECT_NE(json.find("{\"letter\":\"G\",\"name\":\"gold\",\"betza\":\"WfF\"}"), std::string::npos) << json;
  EXPECT_EQ(variants_json({ "a", "b" }, { "b" }), "{\"event\":\"variants\",\"variants\":[\"a\",\"b\"],\"file\":[\"b\"]}");
}

TEST(rules, pgn_names_the_fsf_variant) {
  GameRecord record;
  record.variant = "shogi";
  record.start_fen = make_rules("shogi")->start_fen();
  record.san_moves = { "P-76" };
  const std::string pgn = to_pgn(record);
  EXPECT_NE(pgn.find("[Variant \"shogi\"]"), std::string::npos) << pgn;
  EXPECT_NE(pgn.find("1. P-76"), std::string::npos) << pgn;
}

// A random Maharajah start: each side's king on e1 / e8, any pieces (pawns too) on its
// first one to four ranks, its own half (MAHARAJAH_RULES.md §3), the orthodox array now
// and then; each side classic
// or variant (a side with a compound piece always variant), field 8 = every pawn of a
// variant side. Positions where the side not to move is in check are drawn again.
// `pieces` is the pool for a non-orthodox army ('.' = empty); a side holding anything
// beyond P N B R Q K plays variant rules.
// `classic_first_rank_pawns` false: a classic side has no pawns on its first rank (where a
// pawn that steps to rank 2 / 7 would get the double step by rank once more, MAHARAJAH_RULES.md
// §7, which a per-pawn notation does not express).
std::string random_maharajah_fen(std::mt19937& rng, const std::string& pieces = "....PPPNBRQACM", const bool classic_first_rank_pawns = true) {
  using namespace maharajah;
  while(true) {
    char board[8][8];
    for(auto& row : board) std::fill(std::begin(row), std::end(row), '.');
    bool variant[2]{ };
    for(const int side : { 0, 1 }) {
      const auto row = [&](const int rank) { return side == 0 ? 8 - rank : rank - 1; };  // rank 1..8 of White
      const bool orthodox = std::uniform_int_distribution(0, 3)(rng) == 0;
      bool compound = false;
      if(orthodox) {
        const char* back = "RNBQKBNR";
        for(int file = 0; file < 8; ++file) {
          board[row(1)][file] = back[file];
          board[row(2)][file] = 'P';
        }
      } else {
        const int last = static_cast<int>(pieces.size()) - 1;
        const int depth = std::uniform_int_distribution(1, 4)(rng);
        for(int rank = 1; rank <= depth; ++rank)
          for(int file = 0; file < 8; ++file) {
            const char piece = pieces[std::uniform_int_distribution(0, last)(rng)];
            board[row(rank)][file] = piece;
            compound |= std::string_view("PNBRQK.").find(piece) == std::string_view::npos;
          }
        board[row(1)][4] = 'K';
      }
      variant[side] = compound || (orthodox ? std::uniform_int_distribution(0, 4)(rng) == 0
                                            : std::uniform_int_distribution(0, 2)(rng) != 0);
      if(!variant[side] && !classic_first_rank_pawns)
        for(char& ch : board[row(1)])
          if(ch == 'P') ch = '.';
      if(side == 1) {
        for(int r = 0; r < 4; ++r)
          for(char& ch : board[r]) ch = static_cast<char>(std::tolower(static_cast<unsigned char>(ch)));
      }
    }
    std::string fen;
    for(int r = 0; r < 8; ++r) {
      int empty = 0;
      for(int file = 0; file < 8; ++file) {
        if(board[r][file] == '.') {
          ++empty;
          continue;
        }
        if(empty) fen += std::to_string(empty);
        empty = 0;
        fen += board[r][file];
      }
      if(empty) fen += std::to_string(empty);
      if(r < 7) fen += '/';
    }
    std::string rights;
    if(!variant[0] && board[7][4] == 'K' && board[7][7] == 'R') rights += 'K';
    if(!variant[0] && board[7][4] == 'K' && board[7][0] == 'R') rights += 'Q';
    if(!variant[1] && board[0][4] == 'k' && board[0][7] == 'r') rights += 'k';
    if(!variant[1] && board[0][4] == 'k' && board[0][0] == 'r') rights += 'q';
    const bool white_moves = std::uniform_int_distribution(0, 1)(rng) == 0;
    std::string sides = std::string(variant[0] ? "V" : "") + (variant[1] ? "v" : "");
    std::string unmoved;
    for(int r = 0; r < 8; ++r)
      for(int file = 0; file < 8; ++file)
        if((board[r][file] == 'P' && variant[0]) || (board[r][file] == 'p' && variant[1]))
          unmoved += std::string(1, static_cast<char>('a' + file)) + std::to_string(8 - r);
    fen += std::string(white_moves ? " w " : " b ") + (rights.empty() ? "-" : rights) + " - 0 1 " +
           (sides.empty() ? "-" : sides + " " + (unmoved.empty() ? "-" : unmoved));

    Board check;
    if(!check.parse_fen(fen)) continue;
    const Colors mover = white_moves ? white : black, other = white_moves ? black : white;
    const Squares king = get_ls1b_index(check.state.bitboards[other == white ? K : k]);
    if(check.is_square_attacked(king, mover)) continue;
    return fen;
  }
}

std::vector<std::string> fen_fields(const std::string& fen) {
  std::istringstream in(fen);
  std::vector<std::string> fields;
  for(std::string field; in >> field;) fields.push_back(field);
  fields.resize(8);
  return fields;
}

// A Maharajah FEN (fields 7 and 8) in H.G. Muller's notation, as the fork's
// unmovedPawnChar and promotionsInFen read it: every pawn that may still double-step is
// D / d (a variant side's pawns of field 8, a classic side's on its home rank), a variant
// side has no castling rights, and a seventh field gives each side's promotion choices.
std::string with_unmoved_letters(const std::string& fen) {
  const auto fields = fen_fields(fen);
  std::array<std::string, 8> rows;
  {
    std::istringstream in(fields[0]);
    for(auto& row : rows) {
      std::string text;
      std::getline(in, text, '/');
      for(const char ch : text) row += std::isdigit(static_cast<unsigned char>(ch)) ? std::string(ch - '0', '.') : std::string(1, ch);
    }
  }
  bool variant[2];
  for(const int side : { 0, 1 }) {
    if(fields[6].empty()) {
      variant[side] = false;
      for(const auto& row : rows)
        for(const char ch : row)
          if(ch != '.' && (side == 0) == static_cast<bool>(std::isupper(static_cast<unsigned char>(ch))) &&
             std::string_view("PNBRQKpnbrqk").find(ch) == std::string_view::npos)
            variant[side] = true;
    } else {
      variant[side] = fields[6].find(side == 0 ? 'V' : 'v') != std::string::npos;
    }
  }
  const auto mark = [&](const int r, const int file) {
    char& ch = rows[r][file];
    if(ch == 'P') ch = 'D';
    if(ch == 'p') ch = 'd';
  };
  for(size_t i = 0; i + 1 < fields[7].size() && fields[7] != "-"; i += 2) mark(8 - (fields[7][i + 1] - '0'), fields[7][i] - 'a');
  for(int file = 0; file < 8; ++file) {
    if(!variant[0] && rows[6][file] == 'P') mark(6, file);
    if(!variant[1] && rows[1][file] == 'p') mark(1, file);
  }
  std::string placement;
  for(int r = 0; r < 8; ++r) {
    int empty = 0;
    for(const char ch : rows[r]) {
      if(ch == '.') {
        ++empty;
        continue;
      }
      if(empty) placement += std::to_string(empty);
      empty = 0;
      placement += ch;
    }
    if(empty) placement += std::to_string(empty);
    if(r < 7) placement += '/';
  }
  std::string castling;
  for(const char ch : fields[2])
    if(ch != '-' && !(std::isupper(static_cast<unsigned char>(ch)) ? variant[0] : variant[1])) castling += ch;
  const std::string promotions = std::string(variant[0] ? "QRBNACM" : "QRBN") + (variant[1] ? "qrbnacm" : "qrbn");
  return placement + ' ' + fields[1] + ' ' + (castling.empty() ? "-" : castling) + ' ' + fields[3] + ' ' + fields[4] + ' ' +
         fields[5] + ' ' + promotions;
}

std::string sorted(std::string text) {
  std::ranges::sort(text);
  return text;
}

// Fairy-Stockfish (Akhara's fork: variantSides, or with `letters` unmovedPawnChar and
// promotionsInFen) against Akhara's own referee: the same
// legal moves, FEN (placement, side, castling, halfmove clock, fields 7 and 8) and end of
// game, ply by ply, in random games from random armies drawn from `pieces`.
void cross_check(const std::string& variant, const std::string& pieces, const unsigned seed, const int games, const bool letters = false) {
  const auto to_fsf = [&](const std::string& fen) { return letters ? with_unmoved_letters(fen) : fen; };
  const auto fsf = make_rules(variant);
  ASSERT_TRUE(fsf);
  const auto own = make_rules();
  std::mt19937 rng(seed);
  int plies = 0, ends = 0;
  for(int game = 0; game < games; ++game) {
    const std::string start = random_maharajah_fen(rng, pieces, !letters);
    ASSERT_FALSE(own->set_fen(start)) << start;
    ASSERT_FALSE(fsf->set_fen(to_fsf(start))) << to_fsf(start);
    std::vector<std::string> line;
    for(int ply = 0; ply < 300; ++ply, ++plies) {
      const auto context = [&] {
        std::string text = "start " + start + "\nmoves";
        for(const auto& move : line) text += ' ' + move;
        return text + "\nown " + own->fen() + "\nfsf " + fsf->fen();
      };
      auto own_moves = own->legal_moves(), fsf_moves = fsf->legal_moves();
      std::ranges::sort(own_moves);
      std::ranges::sort(fsf_moves);
      ASSERT_EQ(own_moves, fsf_moves) << context();
      const auto own_fen = fen_fields(to_fsf(own->fen())), fsf_fen = fen_fields(fsf->fen());
      for(const int field : { 0, 1, 2, 4 }) ASSERT_EQ(own_fen[field], fsf_fen[field]) << "field " << field + 1 << '\n' << context();
      if(letters) {
        ASSERT_EQ(sorted(own_fen[6]), sorted(fsf_fen[6])) << "promotions\n" << context();
      } else {
        for(const int field : { 6, 7 }) ASSERT_EQ(own_fen[field], fsf_fen[field]) << "field " << field + 1 << '\n' << context();
      }
      const auto own_end = own->game_end(), fsf_end = fsf->game_end();
      ASSERT_EQ(own_end.has_value(), fsf_end.has_value()) << context();
      if(own_end) {
        EXPECT_EQ(own_end->outcome, fsf_end->outcome) << context();
        EXPECT_EQ(own_end->termination, fsf_end->termination) << context();
        ++ends;
        break;
      }
      const auto& move = own_moves[std::uniform_int_distribution<size_t>(0, own_moves.size() - 1)(rng)];
      ASSERT_TRUE(own->play(move)) << move << '\n' << context();
      ASSERT_TRUE(fsf->play(move)) << move << '\n' << context();
      line.push_back(move);
    }
  }
  std::printf("%s cross-check: %d games, %d plies, %d ended by the rules\n", variant.c_str(), games, plies, ends);
}

TEST(rules, fsf_maharajah_agrees_with_the_referee) {
  ASSERT_TRUE(contains(load_variant_file(AKHARA_VARIANTS_DIR "/maharajah.ini"), "maharajah"));
  cross_check("maharajah", "....PPPNBRQACM", 20261204, 400);
}

// The 17-piece base: armies from all 17 pieces, Fairy-Stockfish with akhara17.ini's
// akhara17sides.
TEST(rules, fsf_akhara17_agrees_with_the_referee) {
  const auto loaded = load_variant_file(AKHARA_VARIANTS_DIR "/akhara17.ini");
  ASSERT_TRUE(contains(loaded, "akhara17sides"));
  cross_check("akhara17sides", "....PPPNBRQACMWFXYZHGUT", 20261210, 400);
}

// The same in H.G. Muller's notation: an unmoved pawn as D / d and the promotion choices
// in a FEN field (maharajahd, akhara17d), the referee's FEN translated by
// with_unmoved_letters.
TEST(rules, fsf_maharajah_in_unmoved_letters_agrees_with_the_referee) {
  ASSERT_EQ(load_variant_file(AKHARA_VARIANTS_DIR "/maharajah.ini"), (std::vector<std::string>{ "maharajah", "maharajahd" }));
  cross_check("maharajahd", "....PPPNBRQACM", 20261211, 400, true);
}

// The app draws a letter by the piece it stands for: D is a pawn, not a piece of its own.
// Regression: without openings both engines lost at their first move, e2e4 (the inherited
// start position wrote the pawns P, that is moved).
TEST(rules, variants_with_unmoved_pawns_start_with_them) {
  load_variant_file(AKHARA_VARIANTS_DIR "/maharajah.ini");
  load_variant_file(AKHARA_VARIANTS_DIR "/akhara17.ini");
  for(const std::string variant : { "maharajahd", "akhara17d" }) {
    const auto rules = make_rules(variant);
    ASSERT_FALSE(rules->set_fen(rules->start_fen())) << variant;
    EXPECT_EQ(rules->legal_moves().size(), 20u) << variant;
    EXPECT_TRUE(rules->play("e2e4")) << variant;
  }
}

TEST(rules, the_unmoved_pawns_letter_is_described_as_a_pawn) {
  (void)load_variant_file(AKHARA_VARIANTS_DIR "/maharajah.ini");
  const auto letters_of_pawns = [](const std::string& variant) {
    std::string letters;
    for(const auto& piece : make_rules(variant)->describe().pieces)
      if(piece.name == "pawn") letters += piece.letter;
    return letters;
  };
  EXPECT_EQ(letters_of_pawns("maharajahd"), "PD");
  EXPECT_EQ(letters_of_pawns("maharajah"), "P");
}

// KingSlayer - Maharajah, 2026-12-14: king and bishop against king went on for 4500 plies to a
// time forfeit, because the game had begun with an archbishop. Dead is what is on the board.
TEST(rules, a_dead_position_ends_a_game_that_began_with_compound_pieces) {
  (void)load_variant_file(AKHARA_VARIANTS_DIR "/maharajah.ini");
  struct Case {
    const char* fen;  // Black to move takes the archbishop on d7
    bool dead;
  };
  for(const std::string variant : { "", "maharajah", "maharajahd" }) {
    const auto rules = make_rules(variant);
    for(const auto& [fen, dead] : { Case{ "4k3/3A4/8/8/8/8/8/4K3 b - - 0 1", true },         // K - K
                                    Case{ "4k3/3A4/8/8/8/8/1b6/4K3 b - - 0 1", true },       // K - KB
                                    Case{ "4k3/3A4/8/8/8/8/1N6/4K3 b - - 0 1", true },       // KN - K
                                    Case{ "4k3/3A4/8/8/8/8/1b1B4/4K3 b - - 0 1", true },     // bishops of one colour
                                    Case{ "4k3/3A4/8/8/8/8/1bB5/4K3 b - - 0 1", false },     // of both colours
                                    Case{ "4k3/3A4/8/8/8/8/1n1B4/4K3 b - - 0 1", false },    // KB - KN
                                    Case{ "4k3/3A4/8/8/8/8/1R6/4K3 b - - 0 1", false },      // KR - K
                                    Case{ "4k3/3A4/8/8/8/8/1P6/4K3 b - - 0 1", false } }) {  // KP - K
      const std::string start = std::string(fen) + (variant == "maharajahd" ? " QRBNACMqrbn" : "");
      ASSERT_FALSE(rules->set_fen(start)) << variant << ' ' << start;
      EXPECT_FALSE(rules->game_end()) << variant << ' ' << start;
      ASSERT_TRUE(rules->play("e8d7")) << variant << ' ' << start;
      const auto end = rules->game_end();
      ASSERT_EQ(end.has_value(), dead) << variant << ' ' << start;
      if(!end) continue;
      EXPECT_EQ(end->outcome, Outcome::draw);
      EXPECT_EQ(end->termination, Termination::insufficient_material);
    }
  }
}

TEST(rules, fsf_akhara17_in_unmoved_letters_agrees_with_the_referee) {
  const auto loaded = load_variant_file(AKHARA_VARIANTS_DIR "/akhara17.ini");
  ASSERT_TRUE(contains(loaded, "akhara17d"));
  cross_check("akhara17d", "....PPPNBRQACMWFXYZHGUT", 20261212, 400, true);
}

}  // namespace
}  // namespace akhara
