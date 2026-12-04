// The referee's two kinds of rules: Akhara's own and Fairy-Stockfish's (make_rules).

#include "../headers/Engine.h"
#include "../headers/Game.h"
#include "../headers/Rules.h"
#include "gtest/gtest.h"

#include <algorithm>
#include <cstdio>
#include <filesystem>
#include <fstream>
#include <string>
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

TEST(rules, pgn_names_the_fsf_variant) {
  GameRecord record;
  record.variant = "shogi";
  record.start_fen = make_rules("shogi")->start_fen();
  record.san_moves = { "P-76" };
  const std::string pgn = to_pgn(record);
  EXPECT_NE(pgn.find("[Variant \"shogi\"]"), std::string::npos) << pgn;
  EXPECT_NE(pgn.find("1. P-76"), std::string::npos) << pgn;
}

}  // namespace
}  // namespace akhara
