#include "Rules.h"

#include "Board.h"
#include "Constants.h"
#include "Game.h"

#include <algorithm>
#include <cctype>
#include <cstdlib>
#include <cstring>
#include <sstream>

namespace akhara {

using namespace maharajah;

namespace {

std::string strip_suffix(std::string text) {
  while(!text.empty() && std::strchr("+#!?", text.back())) text.pop_back();
  return text;
}

// Akhara's own referee: the 17-piece base on maharajah::Board.
class AkharaRules final : public Rules {
 public:
  AkharaRules() { (void)set_fen(std::string(Fen::start_position)); }

  std::optional<std::string> set_fen(const std::string& fen) override {
    Board board;
    if(const auto parsed = board.parse_fen(fen); !parsed) return std::string(parsed.error());
    board_ = std::move(board);
    fullmove_ = 1;
    std::istringstream fields(fen);
    std::string field;
    for(int i = 0; i < 6 && fields >> field; ++i)
      if(i == 5) fullmove_ = std::max(1, std::atoi(field.c_str()));
    return std::nullopt;
  }

  std::string fen() const override { return board_.to_fen(fullmove_); }
  bool white_to_move() const override { return board_.state.side == white; }
  std::string start_fen() const override { return std::string(Fen::start_position); }

  std::string variant_tag() const override {
    const BoardState& state = board_.state;
    const bool orthodox = !state.has_fairy_pieces() && !state.side_variant[white] && !state.side_variant[black];
    return orthodox ? std::string() : "akhara17";
  }

  GameDescription describe() const override {
    GameDescription game;
    game.start_fen = start_fen();
    // FEN letters as in Constants.h (Fen::piece_chars), the moves as in the README table
    static const PieceDescription pieces[]{
      { 'P', "pawn", "fmWfceF" }, { 'N', "knight", "N" },        { 'B', "bishop", "B" },
      { 'R', "rook", "R" },       { 'Q', "queen", "Q" },          { 'A', "archbishop", "BN" },
      { 'C', "chancellor", "RN" }, { 'M', "maharajah", "QN" },    { 'K', "king", "K" },
      { 'W', "wazir", "W" },      { 'F', "ferz", "F" },           { 'X', "", "WN" },
      { 'Y', "", "FN" },          { 'Z', "centaur", "WFN" },      { 'H', "dragon horse", "BW" },
      { 'G', "dragon king", "RF" }, { 'U', "", "BWN" },           { 'T', "", "RFN" },
    };
    game.pieces.assign(std::begin(pieces), std::end(pieces));
    return game;
  }

  std::vector<std::string> legal_moves() override {
    std::vector<std::string> moves;
    MoveList list;
    board_.generate_moves(list);
    for(const int move : list) {
      if(!board_.make_move(move, TypeMove::all_moves)) continue;
      board_.pop_state();
      moves.push_back(Board::move_to_string(move));
    }
    return moves;
  }

  std::string san(const std::string& uci) override {
    const int move = board_.parse_move(uci);
    return move ? to_san(board_, move) : std::string();
  }

  bool play(const std::string& uci) override {
    const int move = board_.parse_move(uci);
    if(!move) return false;
    board_.remember_position();
    if(!board_.make_move(move, TypeMove::all_moves)) {
      board_.forget_position();
      return false;
    }
    if(board_.state.side == white) ++fullmove_;
    return true;
  }

  std::optional<GameEnd> game_end() override {
    const auto loss_for_mover = board_.state.side == white ? Outcome::black_wins : Outcome::white_wins;
    if(!board_.has_legal_move()) {
      if(board_.in_check()) return GameEnd{ loss_for_mover, Termination::checkmate, { } };
      return GameEnd{ Outcome::draw, Termination::stalemate, { } };
    }
    if(board_.repetition_count() >= 3) return GameEnd{ Outcome::draw, Termination::repetition, { } };
    if(board_.state.standard_rules && board_.state.halfmove >= 100)
      return GameEnd{ Outcome::draw, Termination::fifty_moves, { } };
    if(board_.is_insufficient_material()) return GameEnd{ Outcome::draw, Termination::insufficient_material, { } };
    return std::nullopt;
  }

 private:
  Board board_;
  int fullmove_{ 1 };
};

}  // namespace

std::string Rules::to_uci(const std::string& text) {
  const auto legal = legal_moves();
  const auto is_legal = [&](const std::string& move) { return std::ranges::find(legal, move) != legal.end(); };
  if(is_legal(text)) return text;

  // coordinates: e7e8Q, e7e8=Q
  std::string coordinates = strip_suffix(text);
  std::erase(coordinates, '=');
  if(!coordinates.empty() && std::isalpha(static_cast<unsigned char>(coordinates.back())) &&
     std::isdigit(static_cast<unsigned char>(coordinates[coordinates.size() > 1 ? coordinates.size() - 2 : 0]))) {
    coordinates.back() = static_cast<char>(std::tolower(static_cast<unsigned char>(coordinates.back())));
  }
  if(is_legal(coordinates)) return coordinates;

  // castling written 0-0, and any SAN, against the legal moves' SAN
  std::string written = strip_suffix(text);
  if(written == "0-0") written = "O-O";
  else if(written == "0-0-0") written = "O-O-O";
  for(const auto& move : legal)
    if(strip_suffix(san(move)) == written) return move;
  return { };
}

std::unique_ptr<Rules> make_akhara_rules() { return std::make_unique<AkharaRules>(); }

}  // namespace akhara
