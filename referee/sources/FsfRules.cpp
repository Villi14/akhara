// Fairy-Stockfish's rules as Akhara's referee (third_party/fairy-stockfish, GPL-3): its
// position, move generation and game ends, no search. This file alone includes FSF's
// headers; its names (Color, WHITE, Move, ...) never meet the referee's.
#include "Rules.h"

// (bitboard.h comes with position.h: included by name it would be the referee's
// Bitboard.h on a case-insensitive disk)
#include "apiutil.h"
#include "movegen.h"
#include "piece.h"
#include "position.h"
#include "psqt.h"
#include "search.h"
#include "thread.h"
#include "uci.h"
#include "variant.h"

#include <algorithm>
#include <cctype>
#include <deque>
#include <fstream>
#include <mutex>
#include <sstream>
#include <stdexcept>

namespace akhara {

std::unique_ptr<Rules> make_akhara_rules();

namespace {

namespace sf = Stockfish;

// FSF keeps its variants, piece tables and options in globals: everything here runs
// under this lock, and the piece tables belong to one variant at a time.
std::mutex fsf_mutex;
const sf::Variant* active_variant{ };
int active_rules{ };

void init_fsf() {
  static std::once_flag once;
  std::call_once(once, [] {
    sf::pieceMap.init();
    sf::variants.init();
    sf::UCI::init(sf::Options);
    sf::PSQT::init(sf::variants.find(sf::Options["UCI_Variant"])->second);
    sf::Bitboards::init();
    sf::Position::init();
    sf::Bitbases::init();
    sf::Search::init();
    sf::Threads.set(1);
  });
}

class FsfRules final : public Rules {
 public:
  FsfRules(std::string name, const sf::Variant* variant) : name_(std::move(name)), variant_(variant) {
    (void)set_fen(variant_->startFen);
  }

  ~FsfRules() override {
    std::lock_guard lock(fsf_mutex);
    if(--active_rules == 0) active_variant = nullptr;
  }

  std::optional<std::string> set_fen(const std::string& fen) override {
    std::lock_guard lock(fsf_mutex);
    if(const auto valid = sf::FEN::validate_fen(fen, variant_, variant_->chess960); valid != sf::FEN::FEN_OK)
      return "invalid fen for " + name_ + " (" + std::to_string(static_cast<int>(valid)) + ")";
    states_ = std::make_unique<std::deque<sf::StateInfo>>(1);
    position_.set(variant_, fen, variant_->chess960, &states_->back(), sf::Threads.main());
    return std::nullopt;
  }

  std::string fen() const override {
    std::lock_guard lock(fsf_mutex);
    return position_.fen();
  }

  bool white_to_move() const override { return position_.side_to_move() == sf::WHITE; }
  std::string start_fen() const override { return variant_->startFen; }
  std::string variant_tag() const override { return name_ == "chess" ? std::string() : name_; }

  bool chess960() const override { return variant_->chess960; }

  GameDescription describe() const override {
    std::lock_guard lock(fsf_mutex);
    GameDescription game;
    game.variant = name_;
    game.board_style = variant_->variantTemplate;
    game.files = static_cast<int>(variant_->maxFile) + 1;
    game.ranks = static_cast<int>(variant_->maxRank) + 1;
    game.hands = variant_->pieceDrops || variant_->capturesToHand;
    game.start_fen = variant_->startFen;
    for(sf::PieceSet set = variant_->pieceTypes; set;) {
      const sf::PieceType type = sf::pop_lsb(set);
      const char letter = variant_->pieceToChar[sf::make_piece(sf::WHITE, type)];
      if(letter == ' ') continue;
      const auto info = sf::pieceMap.find(type);
      game.pieces.push_back({ letter, sf::piece_name(type), info != sf::pieceMap.end() ? info->second->betza : std::string() });
    }
    // unmovedPawnChar: an unmoved pawn has a letter of its own in the FEN (D), but it is a pawn
    if(variant_->unmovedPawnChar) {
      const auto pawn = std::find_if(game.pieces.begin(), game.pieces.end(), [](const auto& piece) { return piece.name == "pawn"; });
      if(pawn != game.pieces.end()) {
        auto unmoved = *pawn;
        unmoved.letter = static_cast<char>(std::toupper(static_cast<unsigned char>(variant_->unmovedPawnChar)));
        game.pieces.push_back(unmoved);
      }
    }
    return game;
  }

  std::vector<std::string> legal_moves() override {
    std::lock_guard lock(fsf_mutex);
    std::vector<std::string> moves;
    for(const auto& move : sf::MoveList<sf::LEGAL>(position_)) moves.push_back(sf::UCI::move(position_, move));
    return moves;
  }

  std::string san(const std::string& uci) override {
    std::lock_guard lock(fsf_mutex);
    const sf::Move move = legal(uci);
    if(move == sf::MOVE_NONE) return { };
    return sf::SAN::move_to_san(position_, move, sf::default_notation(variant_));
  }

  bool play(const std::string& uci) override {
    std::lock_guard lock(fsf_mutex);
    const sf::Move move = legal(uci);
    if(move == sf::MOVE_NONE) return false;
    states_->emplace_back();
    position_.do_move(move, states_->back());
    return true;
  }

  std::optional<GameEnd> game_end() override {
    std::lock_guard lock(fsf_mutex);
    return end_locked();
  }

  std::optional<GameEnd> forced_end() override {
    std::lock_guard lock(fsf_mutex);
    std::optional<GameEnd> forced;
    for(const auto& move : sf::MoveList<sf::LEGAL>(position_)) {
      states_->emplace_back();
      position_.do_move(move, states_->back());
      const auto end = end_locked();
      position_.undo_move(move);
      states_->pop_back();
      if(!end || (forced && forced->outcome != end->outcome)) return std::nullopt;
      if(!forced) forced = end;
    }
    return forced;
  }

 private:
  // game_end under the lock
  std::optional<GameEnd> end_locked() {
    const bool white_moves = position_.side_to_move() == sf::WHITE;
    // a value from the side to move's view: > 0 it wins, < 0 it loses
    const auto outcome = [&](const sf::Value value) {
      if(value == sf::VALUE_DRAW) return Outcome::draw;
      return (value > sf::VALUE_DRAW) == white_moves ? Outcome::white_wins : Outcome::black_wins;
    };
    sf::Value value;
    if(position_.is_immediate_game_end(value)) return GameEnd{ outcome(value), Termination::variant_rule, "game end" };
    if(sf::MoveList<sf::LEGAL>(position_).size() == 0) {
      if(position_.checkers()) {
        value = position_.checkmate_value();
        return GameEnd{ outcome(value), Termination::checkmate, { } };
      }
      value = position_.stalemate_value();
      // a stalemate that is not a draw (xiangqi, shogi) is a rule of the variant
      if(value == sf::VALUE_DRAW) return GameEnd{ Outcome::draw, Termination::stalemate, { } };
      return GameEnd{ outcome(value), Termination::variant_rule, "no legal move" };
    }
    if(position_.is_optional_game_end(value)) {
      if(position_.n_move_rule() && position_.rule50_count() > 2 * position_.n_move_rule() - 1)
        return GameEnd{ outcome(value), value == sf::VALUE_DRAW ? Termination::fifty_moves : Termination::variant_rule,
                        value == sf::VALUE_DRAW ? std::string() : "move counting" };
      if(value == sf::VALUE_DRAW) return GameEnd{ Outcome::draw, Termination::repetition, { } };
      return GameEnd{ outcome(value), Termination::variant_rule, "repetition (perpetual check or chase)" };
    }
    if(bare_kings() || dead_position() || (sf::has_insufficient_material(sf::WHITE, position_) && sf::has_insufficient_material(sf::BLACK, position_)))
      return GameEnd{ Outcome::draw, Termination::insufficient_material, { } };
    return std::nullopt;
  }

  // Kings alone on the board, nothing in hand, no flag to reach: no piece can ever be
  // added and no king can be taken, a dead draw. FSF's has_insufficient_material says no
  // more in a variant with an extinction rule: in shatranj two kings bared one after the
  // other play on to the seventy-move rule. The Maharajah game's per-side rules have
  // dead_position instead.
  bool bare_kings() const {
    if(!position_.standard_rules()) return false;
    for(const sf::Color color : { sf::WHITE, sf::BLACK })
      if(!position_.count(color, sf::KING) || position_.count_in_hand(color, sf::ALL_PIECES) || position_.flag_region(color))
        return false;
    return !position_.captures_to_hand() && !position_.free_drops() && position_.pieces() == position_.pieces(sf::KING);
  }

  // The Maharajah game from a position with non-chess pieces: FSF's has_insufficient_material
  // is off for the whole game there (standard_rules is the start position's), but with kings
  // and at most one minor piece left, or kings and bishops of one square colour, nobody can
  // mate any more (as Board::is_insufficient_material).
  bool dead_position() const {
    if(position_.standard_rules()) return false;
    const sf::Bitboard bishops = position_.pieces(sf::BISHOP);
    const sf::Bitboard minors = bishops | position_.pieces(sf::KNIGHT);
    if(position_.pieces() != (position_.pieces(sf::KING) | minors)) return false;
    return !sf::more_than_one(minors) ||
           (minors == bishops && (!(bishops & sf::DarkSquares) || !(bishops & ~sf::DarkSquares)));
  }

  // the legal move `uci` names, or MOVE_NONE; under the lock
  sf::Move legal(const std::string& uci) {
    std::string text = uci;
    const sf::Move move = sf::UCI::to_move(position_, text);
    if(move == sf::MOVE_NONE) return move;
    for(const auto& legal_move : sf::MoveList<sf::LEGAL>(position_))
      if(legal_move == move) return move;
    return sf::MOVE_NONE;
  }

  std::string name_;
  const sf::Variant* variant_;
  std::unique_ptr<std::deque<sf::StateInfo>> states_;
  sf::Position position_;
};

}  // namespace

std::unique_ptr<Rules> make_rules(const std::string& variant) {
  if(variant.empty()) return make_akhara_rules();
  init_fsf();
  const sf::Variant* v;
  {
    std::lock_guard lock(fsf_mutex);
    const auto found = sf::variants.find(variant);
    if(found == sf::variants.end()) throw std::invalid_argument("unknown variant '" + variant + "'");
    v = found->second;
    if(active_variant && active_variant != v)
      throw std::invalid_argument("variant '" + variant + "' while another Fairy-Stockfish variant is in use");
    sf::UCI::init_variant(v);
    active_variant = v;
    ++active_rules;
  }
  return std::make_unique<FsfRules>(variant, v);
}

std::vector<std::string> load_variant_file(const std::string& path) {
  init_fsf();
  std::ifstream in(path);
  if(!in) throw std::invalid_argument("cannot read variant file " + path);
  std::stringstream text;
  text << in.rdbuf();
  std::lock_guard lock(fsf_mutex);
  if(active_variant) throw std::invalid_argument("cannot load " + path + " while a Fairy-Stockfish variant is in use");
  // the section names of the file, to tell its variants from the built-in ones
  std::vector<std::string> names;
  {
    std::istringstream lines(text.str());
    for(std::string line; std::getline(lines, line);) {
      if(!line.empty() && line.back() == '\r') line.pop_back();
      if(line.size() > 2 && line.front() == '[' && line.back() == ']') {
        std::string name = line.substr(1, line.size() - 2);
        if(const auto colon = name.find(':'); colon != std::string::npos) name.resize(colon);
        names.push_back(name);
      }
    }
  }
  std::istringstream parse_text(text.str());
  sf::variants.parse_istream<false>(parse_text);
  sf::UCI::reset_variant_cache();
  sf::Options["UCI_Variant"].set_combo(sf::variants.get_keys());
  std::vector<std::string> loaded;
  for(const auto& name : names)
    if(sf::variants.count(name)) loaded.push_back(name);
  if(loaded.empty()) throw std::invalid_argument(path + " defines no variant");
  return loaded;
}

std::vector<std::string> fsf_variants() {
  init_fsf();
  std::lock_guard lock(fsf_mutex);
  return sf::variants.get_keys();
}

}  // namespace akhara
