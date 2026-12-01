#include "../headers/Bitboard.h"
#include "../headers/Board.h"
#include "../headers/Constants.h"
#include "../headers/Move.h"
#include "gtest/gtest.h"

#include <array>
#include <cstdlib>
#include <queue>
#include <random>
#include <string>

using namespace std;
using namespace maharajah;

// The 17 pieces of the base on an empty 8x8 board, checked against the table in
// docs/ideas/piece_geometry_analysis_2026-11-06.md §4 of the Maharajah monorepo (counted
// there by kxk.c, independently of this move generator). The nightrider row of that
// table is not one of the 17 and is left out; the king is counted as a non-royal WF,
// which on an empty board moves the same.
namespace {

struct MobilityRow {
  const char* betza;
  Pieces piece;
  // "Сер." column: mean number of moves over the 64 squares, two decimals
  double mean;
  // "Кут" (from a1) and "Центр" (from d4)
  int corner;
  int centre;
  // "Прив'язана до кольору"
  bool colour_bound;
  // "Діаметр": the most moves needed between two squares the piece can reach
  int diameter;
};

void PrintTo(const MobilityRow& row, ostream* os) {
  *os << row.betza;
}

const MobilityRow table[] = {
  { "W", W, 3.50, 2, 4, false, 14 },
  { "F", F, 3.06, 1, 4, true, 7 },
  { "N", N, 5.25, 2, 8, false, 6 },
  { "WF", K, 6.56, 3, 8, false, 7 },
  { "B", B, 8.75, 7, 13, true, 2 },
  { "R", R, 14.00, 14, 14, false, 2 },
  { "Q", Q, 22.75, 21, 27, false, 2 },
  { "BN", A, 14.00, 9, 21, false, 3 },
  { "RN", C, 19.25, 16, 22, false, 2 },
  { "QN", M, 28.00, 23, 35, false, 2 },
  { "WN", WN, 8.75, 4, 12, false, 6 },
  { "FN", FN, 8.31, 3, 12, false, 5 },
  { "WFN", WFN, 11.81, 5, 16, false, 5 },
  { "BW", BW, 12.25, 9, 17, false, 3 },
  { "RF", RF, 17.06, 15, 18, false, 2 },
  { "BWN", BWN, 17.50, 11, 25, false, 3 },
  { "RFN", RFN, 22.31, 17, 26, false, 2 },
};

// Target squares of `piece` alone on `square` of an empty board, as the move generator
// produces them (orthodox rules, so no castling for the king without rights).
u64 generated_targets(const Pieces piece, const Squares square) {
  Board board;
  EXPECT_TRUE(board.parse_fen("8/8/8/8/8/8/8/8 w - - 0 1 -"));
  set_bit(board.state.bitboards[piece], square);
  board.state.side = piece_color(piece);
  board.update_occupancies();

  MoveList moves;
  board.generate_moves(moves);
  u64 targets{ };
  for(const int move : moves) {
    EXPECT_EQ(Move::get_move_piece(move), piece);
    EXPECT_EQ(Move::get_move_source(move), square);
    EXPECT_FALSE(Move::get_move_capture(move));
    set_bit(targets, Move::get_move_target(move));
  }
  // one move per target square
  EXPECT_EQ(static_cast<int>(moves.size()), count_bits(targets));
  return targets;
}

class piece_mobility_test : public testing::TestWithParam<MobilityRow> { };

} // namespace

TEST_P(piece_mobility_test, mean_corner_and_centre_match_the_table) {
  const MobilityRow& row = GetParam();
  int total{ };
  for(Squares square{ a8 }; square < no_square; ++square)
    total += count_bits(generated_targets(row.piece, square));

  // the table prints two decimals
  EXPECT_NEAR(total / 64.0, row.mean, 0.005) << "total " << total;
  EXPECT_EQ(count_bits(generated_targets(row.piece, a1)), row.corner);
  EXPECT_EQ(count_bits(generated_targets(row.piece, d4)), row.centre);
}

TEST_P(piece_mobility_test, colour_binding_and_diameter_match_the_table) {
  const MobilityRow& row = GetParam();
  array<u64, BoardGeometry::squares> targets{ };
  for(Squares square{ a8 }; square < no_square; ++square)
    targets[square] = generated_targets(row.piece, square);

  int diameter{ };
  bool colour_bound{ };
  for(Squares start{ a8 }; start < no_square; ++start) {
    array<int, BoardGeometry::squares> distance;
    distance.fill(-1);
    distance[start] = 0;
    queue<Squares> frontier;
    frontier.push(start);
    int reached{ 1 };
    while(!frontier.empty()) {
      const Squares from = frontier.front();
      frontier.pop();
      for(u64 next = targets[from]; next;) {
        const Squares to = pop_ls1b(next);
        if(distance[to] >= 0)
          continue;
        distance[to] = distance[from] + 1;
        diameter = max(diameter, distance[to]);
        ++reached;
        frontier.push(to);
      }
    }
    if(reached < BoardGeometry::squares)
      colour_bound = true;
  }

  EXPECT_EQ(colour_bound, row.colour_bound);
  EXPECT_EQ(diameter, row.diameter);
}

TEST_P(piece_mobility_test, black_piece_moves_like_the_white_one) {
  const MobilityRow& row = GetParam();
  const Pieces black_piece = colored(row.piece, black);
  ASSERT_EQ(piece_color(black_piece), black);
  for(Squares square{ a8 }; square < no_square; ++square)
    EXPECT_EQ(generated_targets(black_piece, square), generated_targets(row.piece, square)) << square;
}

INSTANTIATE_TEST_SUITE_P(table_4, piece_mobility_test, testing::ValuesIn(table), [](const auto& info) { return string(info.param.betza); });

// is_square_attacked groups the attackers by how they move; for every piece, on random
// boards, it must agree with the piece's own attack set.
TEST(extra_piece_attacks, square_attacked_agrees_with_piece_attacks) {
  mt19937_64 random{ 2026'12'01 };
  for(Pieces piece{ N }; piece < no_pieces; ++piece) {
    if(piece == p || piece_color(piece) != black)
      continue;
    for(int trial{ }; trial < 200; ++trial) {
      Board board;
      ASSERT_TRUE(board.parse_fen("8/8/8/8/8/8/8/8 w - - 0 1 -"));
      const Squares from = to_square(static_cast<int>(random() % 64));
      set_bit(board.state.bitboards[piece], from);
      // white pawns as blockers: they block lines but never attack for black
      board.state.bitboards[P] = random() & random() & ~(one << from);
      board.update_occupancies();

      const u64 attacks = get_piece_attacks(piece, from, board.state.occupancies[both]);
      for(Squares square{ a8 }; square < no_square; ++square) {
        if(square == from)
          continue;
        EXPECT_EQ(board.is_square_attacked(square, black), get_bit(attacks, square))
            << Fen::piece_chars[piece] << " on " << from << ", square " << square;
      }
    }
  }
}

TEST(extra_piece_attacks, each_extra_piece_gives_check) {
  // a black king next to each white extra piece's attack: the black side may not leave
  // its king there, and the king in check sees it
  const struct {
    const char* fen;
    bool check;
  } cases[] = {
    { "8/8/8/3k4/3W4/8/8/4K3 b - - 0 1 -", true },    // wazir, orthogonal step
    { "8/8/8/3k4/4W3/8/8/4K3 b - - 0 1 -", false },   // wazir, not diagonal
    { "8/8/8/3k4/4F3/8/8/4K3 b - - 0 1 -", true },    // ferz, diagonal step
    { "8/8/8/3k4/3F4/8/8/4K3 b - - 0 1 -", false },   // ferz, not orthogonal
    { "8/8/8/3k4/8/4X3/8/4K3 b - - 0 1 -", true },    // WN, knight jump
    { "8/8/8/3k4/8/4Y3/8/4K3 b - - 0 1 -", true },    // FN, knight jump
    { "8/8/8/3k4/8/3Z4/8/4K3 b - - 0 1 -", false },   // WFN, two squares away
    { "8/8/8/3k4/8/8/6H1/4K3 b - - 0 1 -", true },    // BW, diagonal slide
    { "8/8/8/3k4/8/8/3H4/4K3 b - - 0 1 -", false },   // BW, steps only one square orthogonally
    { "8/8/8/3k4/8/8/3G4/4K3 b - - 0 1 -", true },    // RF, line slide
    { "8/8/8/3k4/8/8/5G2/4K3 b - - 0 1 -", false },   // RF, steps only one square diagonally
    { "8/8/8/3k4/8/2U5/8/4K3 b - - 0 1 -", true },    // BWN, knight jump
    { "8/8/8/3k4/4T3/8/8/4K3 b - - 0 1 -", true },    // RFN, ferz step
    { "8/8/8/3k4/8/3p4/3G4/4K3 b - - 0 1 -", false }, // RF, line blocked
  };
  for(const auto& c : cases) {
    Board board;
    ASSERT_TRUE(board.parse_fen(c.fen)) << c.fen;
    EXPECT_EQ(board.in_check(), c.check) << c.fen;
  }
}

TEST(extra_piece_fen, all_letters_round_trip) {
  const string fen = "wfxyzhgu/t7/8/8/8/8/T7/WFXYZHGU w - - 0 1 -";
  Board board;
  ASSERT_TRUE(board.parse_fen(fen));
  EXPECT_EQ(board.state.piece_on(a8), w);
  EXPECT_EQ(board.state.piece_on(h8), bwn);
  EXPECT_EQ(board.state.piece_on(a7), rfn);
  EXPECT_EQ(board.state.piece_on(a2), RFN);
  EXPECT_EQ(board.state.piece_on(f1), BW);
  EXPECT_EQ(board.state.piece_on(f1, white), BW);
  EXPECT_EQ(board.state.piece_on(f1, black), no_pieces);
  EXPECT_EQ(board.to_fen(), fen);
}

TEST(extra_piece_fen, d_is_not_a_piece_letter) {
  // D/d is Muller's unmoved variant pawn, never one of ours
  Board board;
  EXPECT_FALSE(board.parse_fen("4k3/8/8/8/3D4/8/8/4K3 w - - 0 1"));
}

TEST(extra_piece_rules, extra_pieces_make_a_side_variant_without_field_seven) {
  // like the compound pieces: without field 7 a side holding a fairy piece plays variant
  // rules, and the draw rules of orthodox chess are off
  Board board;
  ASSERT_TRUE(board.parse_fen("4k3/8/8/8/3W4/8/8/4K3 w - - 0 1"));
  EXPECT_TRUE(board.state.side_variant[white]);
  EXPECT_FALSE(board.state.side_variant[black]);
  EXPECT_FALSE(board.state.standard_rules);
  EXPECT_FALSE(board.is_insufficient_material());
}

TEST(extra_piece_moves, capture_of_an_extra_piece_is_made_and_unmade) {
  Board board;
  ASSERT_TRUE(board.parse_fen("4k3/8/8/3t4/8/3G4/8/4K3 w - - 0 1 -"));
  const BoardState before = board.state;
  const int move = board.parse_move("d3d5");
  ASSERT_NE(move, 0);
  EXPECT_TRUE(Move::get_move_capture(move));
  ASSERT_TRUE(board.make_move(move, TypeMove::all_moves));
  EXPECT_EQ(board.state.piece_on(d5), RF);
  EXPECT_EQ(board.state.bitboards[rfn], zero);
  board.pop_state();
  EXPECT_EQ(board.state.bitboards, before.bitboards);
  EXPECT_EQ(board.state.hash_key, before.hash_key);
}
