#pragma once

#include <string>
#include <vector>

namespace akhara {

// Akhara's own openings (--openings builtin:NAME), start FENs in a mixed order, so that the
// first few already differ:
//   chess     common openings of orthodox chess, about level by Fairy-Stockfish
//   base17    armies of the 17-piece base, the same for both sides (variant sides)
//   chess960  the 960 start positions, castling rights by the rooks' files (HFhf)
[[nodiscard]] const std::vector<std::string>& builtin_books();

// Throws std::invalid_argument on a name that is not in builtin_books().
[[nodiscard]] std::vector<std::string> builtin_openings(const std::string& name);

}  // namespace akhara
