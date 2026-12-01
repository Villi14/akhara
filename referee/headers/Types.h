#pragma once

#include <cstdint>

namespace maharajah {

using u64 = uint64_t;

constexpr u64 zero{ 0x0 };
constexpr u64 one{ 0x1 };

enum Colors : int { white, black, both };
// Compound (fairy) pieces sit between the queen and the king of each colour:
// A/a = Archbishop (bishop + knight), C/c = Chancellor (rook + knight),
// M/m = Amazon / "Maharajah" (queen + knight).
// After them, the nine other pieces of the 17-piece base (docs/ideas/
// piece_geometry_analysis_2026-11-06.md §3 in the Maharajah monorepo), named by their
// Betza notation: wazir W, ferz F, WN, FN, centaur WFN, dragon horse BW (bishop + wazir),
// dragon king RF (rook + ferz), BWN, RFN. They follow the eighteen pieces of the game, so
// those keep MaharajahCXX's indices, and keep the same colour layout: the black kind sits
// PieceCount::per_side after the white one.
enum Pieces : int {
  P, N, B, R, Q, A, C, M, K, p, n, b, r, q, a, c, m, k,
  W, F, WN, FN, WFN, BW, RF, BWN, RFN, w, f, wn, fn, wfn, bw, rf, bwn, rfn,
  no_pieces
};
enum Castling : int { wk = 0b1, wq = 0b10, bk = 0b100, bq = 0b1000 };
enum class Sliders : int { rook, bishop };
enum class TypeMove : int { all_moves, only_captures };
// Game phases used by the tapered evaluation; opening and endgame index the score tables.
enum Phase : int { opening, endgame };
// Piece kinds indexing the positional score tables (compound pieces reuse their components).
enum PieceKind : int { pawn_kind, knight_kind, bishop_kind, rook_kind, queen_kind, king_kind };

struct PieceCount {
  // every piece kind, the extra ones included
  static constexpr int all{ 36 };
  // the pieces of the game Maharajah, P..k
  static constexpr int game{ 18 };
  // offset of a black kind from its white one, in both groups
  static constexpr int per_side{ 9 };
};

// clang-format off
enum Squares : int {
  a8, b8, c8, d8, e8, f8, g8, h8,
  a7, b7, c7, d7, e7, f7, g7, h7,
  a6, b6, c6, d6, e6, f6, g6, h6,
  a5, b5, c5, d5, e5, f5, g5, h5,
  a4, b4, c4, d4, e4, f4, g4, h4,
  a3, b3, c3, d3, e3, f3, g3, h3,
  a2, b2, c2, d2, e2, f2, g2, h2,
  a1, b1, c1, d1, e1, f1, g1, h1, no_square
};
// clang-format on

[[nodiscard]] inline constexpr Squares to_square(const int value) {
  return static_cast<Squares>(value);
}

[[nodiscard]] inline Squares operator+(const Squares square, const int offset) {
  int value = static_cast<int>(square) + offset;

  if(value < a8 || value >= no_square)
    return no_square;

  return to_square(value);
}

[[nodiscard]] inline Squares operator-(const Squares square, const int offset) {
  int value = static_cast<int>(square) - offset;

  if(value < a8 || value >= no_square)
    return no_square;

  return to_square(value);
}

inline Squares& operator++(Squares& square) {
  int value = static_cast<int>(square) + 1;

  if(value >= no_square)
    value = no_square;

  square = to_square(value);
  return square;
}

inline Squares operator++(Squares& square, int) {
  Squares old = square;
  ++square;
  return old;
}

[[nodiscard]] inline constexpr Pieces to_piece(const int value) {
  return static_cast<Pieces>(value);
}

[[nodiscard]] inline constexpr Colors piece_color(const Pieces piece) {
  return piece % PieceCount::game < PieceCount::per_side ? white : black;
}

// one of the nine pieces beyond the game's eighteen (W..rfn)
[[nodiscard]] inline constexpr bool is_extra_piece(const int piece) {
  return piece >= W && piece < no_pieces;
}

[[nodiscard]] inline constexpr Colors opponent(const Colors side) {
  return side == white ? black : white;
}

// The piece of kind `white_piece` (one of P..K or W..RFN) belonging to `side`: each black piece
// sits PieceCount::per_side after its white counterpart, so colored(Q, black) == q.
[[nodiscard]] inline constexpr Pieces colored(const Pieces white_piece, const Colors side) {
  return to_piece(white_piece + side * PieceCount::per_side);
}

inline Pieces& operator++(Pieces& piece) {
  int value = static_cast<int>(piece) + 1;

  if(value >= no_pieces)
    value = no_pieces;

  piece = to_piece(value);
  return piece;
}

inline Pieces operator++(Pieces& piece, int) {
  Pieces old = piece;
  ++piece;
  return old;
}

} // namespace maharajah
