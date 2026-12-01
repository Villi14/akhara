#include "../headers/Zobrist.h"
#include "../headers/Bitboard.h"

namespace maharajah {

const ZobristKeys& ZobristKeys::get() {
  static const ZobristKeys keys = [] {
    ZobristKeys generated{ };
    Random random{ };

    for(int piece{ }; piece < PieceCount::game; ++piece) {
      for(auto& key : generated.piece[piece])
        key = random.next_u64();
    }

    for(auto& key : generated.en_passant)
      key = random.next_u64();

    for(auto& key : generated.castle)
      key = random.next_u64();

    generated.side = random.next_u64();

    // the extra pieces' keys come last, so the keys of the game stay what they were
    for(int piece{ PieceCount::game }; piece < PieceCount::all; ++piece) {
      for(auto& key : generated.piece[piece])
        key = random.next_u64();
    }
    return generated;
  }();

  return keys;
}

u64 generate_hash_key(const BoardState& state) {
  const ZobristKeys& keys = ZobristKeys::get();
  u64 final_key{ };

  for(Pieces piece{ P }; piece < no_pieces; ++piece) {
    u64 bitboard = state.bitboards[piece];
    while(bitboard)
      final_key ^= keys.piece[piece][pop_ls1b(bitboard)];
  }

  if(state.en_passant != no_square)
    final_key ^= keys.en_passant[state.en_passant];

  final_key ^= keys.castle[state.castle];

  if(state.side == black)
    final_key ^= keys.side;

  return final_key;
}

} // namespace maharajah
