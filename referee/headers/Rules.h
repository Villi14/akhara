#pragma once

#include <memory>
#include <optional>
#include <string>
#include <vector>

namespace akhara {

enum class Outcome { white_wins, black_wins, draw };

enum class Termination {
  checkmate,
  stalemate,
  repetition,
  fifty_moves,
  insufficient_material,
  adjudicated_draw,
  adjudicated_resign,
  max_moves,
  illegal_move,
  time_forfeit,
  engine_failure,
  // an xboard engine sent "resign"
  resignation,
  // an xboard engine claimed a result the referee does not see, instead of moving
  false_claim,
  // a Fairy-Stockfish variant's own end (extinction, flag, bare king, perpetual check, ...);
  // the record's detail names it
  variant_rule,
};

// The game over by the rules, before the side to move plays.
struct GameEnd {
  Outcome outcome{ Outcome::draw };
  Termination termination{ Termination::checkmate };
  std::string detail;
};

// What a UI needs to draw a game: the board's size, whether captured pieces go to a hand
// (FEN "[...]" after the placement), and every piece by its FEN letter (uppercase = White,
// the lowercase letter is Black's), with a name and its moves in Betza notation.
struct PieceDescription {
  char letter{ };
  std::string name;
  std::string betza;
};

struct GameDescription {
  // empty = Akhara's own referee
  std::string variant;
  // how the game's board is drawn, as Fairy-Stockfish names its family for GUIs
  // (variantTemplate): "xiangqi" and "janggi" (pieces on the points, palaces; xiangqi's
  // river), "shogi" (shogi pieces), "fairy", "makruk", ...; empty for Akhara's own
  std::string board_style;
  int files{ 8 }, ranks{ 8 };
  bool hands{ };
  std::string start_fen;
  std::vector<PieceDescription> pieces;
};

// The referee of one game: a position, the moves played on it and the rules that judge
// them. Two kinds: Akhara's own (the 17-piece base, FEN fields 7/8) and Fairy-Stockfish's
// (any built-in or variants.ini game), made by make_rules. Moves are UCI coordinates as
// the game's engines write them ("e2e4", "e7e8q", "P@e4", "a10a9" on large boards).
class Rules {
 public:
  virtual ~Rules() = default;

  // Loads a position and forgets the moves before it; the error says what is wrong.
  [[nodiscard]] virtual std::optional<std::string> set_fen(const std::string& fen) = 0;
  // The position as a FEN of this game (Akhara: fields 7/8 when they matter).
  [[nodiscard]] virtual std::string fen() const = 0;
  [[nodiscard]] virtual bool white_to_move() const = 0;
  // the start position of the game
  [[nodiscard]] virtual std::string start_fen() const = 0;
  // the PGN Variant tag of the current game: empty for orthodox chess
  [[nodiscard]] virtual std::string variant_tag() const = 0;
  [[nodiscard]] virtual GameDescription describe() const = 0;
  // castling is written as the king taking its own rook ("e1h1", Chess960) instead of the
  // king's two steps ("e1g1"): what UCI_Chess960 tells an engine
  [[nodiscard]] virtual bool chess960() const { return false; }

  [[nodiscard]] virtual std::vector<std::string> legal_moves() = 0;
  // SAN of a legal move, with the + / # suffix
  [[nodiscard]] virtual std::string san(const std::string& uci) = 0;
  // Plays a move; false (nothing changes) when it is not legal.
  virtual bool play(const std::string& uci) = 0;
  // The end of the game by the rules in the current position, if it is over.
  [[nodiscard]] virtual std::optional<GameEnd> game_end() = 0;
  // The end that every legal move of the side to move reaches at once, all with one
  // outcome (a bare king that cannot bare its opponent back): the game is decided one ply
  // before game_end sees it. Judges an xboard engine's result claim; none by default.
  [[nodiscard]] virtual std::optional<GameEnd> forced_end() { return std::nullopt; }

  // A move as an engine wrote it, coordinates or SAN ("e7e8=Q", "0-0", "Nf3+"), as the
  // legal UCI move it means; empty when it means none.
  [[nodiscard]] std::string to_uci(const std::string& text);
};

// The rules of `variant`: empty = Akhara's own referee; otherwise a Fairy-Stockfish
// variant, built in ("capablanca", "shogi", "xiangqi", ...) or loaded by
// load_variant_file. Starts at the variant's start position. Throws
// std::invalid_argument for an unknown variant, and when another Fairy-Stockfish variant
// is still in use in this process (its piece tables are global: one variant at a time).
std::unique_ptr<Rules> make_rules(const std::string& variant = {});

// Adds the variants of a variants.ini file to the known ones and returns their names.
// Throws std::invalid_argument when the file cannot be read or defines no variant.
std::vector<std::string> load_variant_file(const std::string& path);

// Every Fairy-Stockfish variant known (built in and loaded).
std::vector<std::string> fsf_variants();

}  // namespace akhara
