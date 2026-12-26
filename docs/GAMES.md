# Games: built-in games and the game description format

Akhara runs tournaments in several games. This file lists the games, their rules, which
engines can play them, and the format that describes a game. Status: planning; nothing
here is implemented yet except where marked.

## Decisions (owner, 2026-12-01)

- **8×8 board only**, for now. Smaller and larger boards are recorded under "Later" below.
- **Built-in games in the UI.** The app's game switch lists a fixed set of games; there is
  no game editor in the app.
- **The CLI plays any game a file describes**: any pieces (Betza), the author's own piece
  abbreviations. The UI shows only built-in games, whose pieces all have images.
- **The game is a property of the tournament**, chosen first in the tournament settings.
  One tournament never mixes games.
- **A separate rating for each game.** No combined rating.
- **Base 17 armies are mirrored:** the user places White, Black is the mirror image, and
  the army counter shows the sum of Fairy-Stockfish piece weights (no budget). See
  [BALANCE.md](BALANCE.md).
- **One file per game is the only source of its rules.** The referee, the start-position
  generator, the army editor, the game switch and the Fairy-Stockfish variant file all
  come from it.
- **Maharajah's rules stay as they are**, the pawn double step included; Fairy-Stockfish
  is adapted to them, not the game to it (see "The double step and Fairy-Stockfish").
- **Akhara is GPL-3 (owner, 2026-12-04; was MIT).** So Fairy-Stockfish (GPL-3.0) can be
  linked into the referee as the rules authority for any `variants.ini` game (see
  "Fairy-Stockfish and the licence").

## The games

The games of [piece-geometry](https://maharajah.one/piece-geometry.html) are nested sets
of the 17-piece base: on lines nothing, a step W or a ride R; on diagonals nothing, a step
F or a ride B; the knight or not (3 · 3 · 2 − 1 = 17, the king being W+F as a royal
piece).

| Game | Pieces | Start | Referee | Fairy-Stockfish | Maharajah engine |
| --- | --- | --- | --- | --- | --- |
| Chess | K P N B R Q | fixed | ✅ | ✅ | ✅ |
| Maharajah | + A C M | army, budget 39 | ✅ | ✅ generated `.ini`; see the per-side rules gap below | ✅ |
| Base 17 | + W F X Y Z H G U T | mirrored army | ✅ | ✅ generated `.ini` | ❌ |
| Amazon | Q → M | fixed | ✅ | ✅ (also built in as `amazon`) | ✅ |
| Almost Chess | Q → C | fixed | ✅ | ✅ (also built in as `almost`) | ✅ |
| Chigorin | White N + C, Black B + Q | fixed | ✅ | ✅ (also built in as `chigorin`) | ✅ |
| Chess960 | chess | shuffled back rank | ❌ needs 960 castling (FSF's rules: `--variant fischerandom`) | ✅ | ✅ (checked with 1.8.1) |
| Maharajah960 | Maharajah | shuffled back rank, no castling | ✅ | ✅ | ✅ |

Besides Fairy-Stockfish, the Base 17 has one engine: Akhara Sparring (`referee/sparring`,
a small alpha-beta engine on the referee's move generator, for the lab's real games).
The Maharajah engine column says whether its pieces are enough. `UCI_Chess960` is never the
user's to set: akhara sends it to every UCI engine that has it, `true` in the games that
castle as Chess960 (`Rules::chess960`: `fischerandom`, `caparandom`, `chess960 = true` in a
variants.ini), `false` in the rest.

Other 8×8 games outside the base, all built into our Fairy-Stockfish: Shatranj (alfil,
bare king, stalemate wins), Makruk (khon `FfW`, pawns on rank 3), Seirawan (A and C gated
in from reserve), Knightmate (royal knight), Nightrider (knights → nightriders). The CLI
can run them with Fairy-Stockfish as the rules authority (see below); our referee does not
know them.

## Rules of each game

**Chess.** The FIDE rules.

**Maharajah.** `Maharajah/docs/MAHARAJAH_RULES.md` (monorepo) is authoritative. In
short: each side builds an army of exactly 39 points (P 1, N 3, B 3, R 5, Q 9, A 6, C 8,
M 13); king on e1 / e8; own half only, ranks filled from the home rank outward with no
gaps; the side to move not in check and with a legal move. A side starting from the
orthodox array plays classic rules, any other army plays variant rules: no castling,
promotion also to A C M, every pawn may make one double step from any rank. The status
travels in FEN field 7, the pawns still allowed a double step in field 8. The 50-move
rule and insufficient material apply to orthodox positions only.

### The double step and Fairy-Stockfish

Maharajah's rule stays (owner, 2026-12-01): every pawn of a variant side may make one double
step, on its first move, from whatever rank it started on. Pawns are there to go forward.
(A change to chess's "from rank 2 only" was considered and dropped.)

Fairy-Stockfish ties the double step to squares, not to pawns. Akhara makes it play
Maharajah's rule anyway, without changing it:

1. **Region = the pawns' start squares.** For each start position akhara writes the squares
   of that side's pawns into the generated variant file (`doubleStepRegionWhite = a1 a3 b2
   c4`). Checked on our FSF: b2–b4, a3–a5, c4–c6 are generated, and a1 has only a1–a2 when
   a3 holds its own pawn.
2. **Where FSF still errs.** A pawn that moves (a single step or a capture) onto a square
   another pawn started from looks to FSF as if it had its double step again. It happens in
   pawn walls (pawns on ranks 2 and 3 of one file).
3. **`go searchmoves` with the referee's legal moves.** Akhara sends FSF the list of legal
   moves for every move; FSF chooses only among them (checked). So FSF never plays an illegal
   move; the error stays a small inaccuracy deep in its search, in rare positions.
4. **Done in our fork (2026-12-04):** `referee/third_party/fairy-stockfish`, branch
   `maharajah-sides`, adds the variant option `variantSides`: FSF reads and writes FEN
   fields 7 and 8 and keeps the double-step right per pawn, so points 1-3 are no longer
   needed with a fork-built FSF. The same option gives the variant side no castling, the
   extra promotions of `variantSidePromotionPieceTypes`, and the n-move rule and
   insufficient material for chess-only positions. Maharajah itself is
   `referee/fsf/maharajah.ini`. Checked against our referee: 4000 random games from random
   armies, the same legal moves, FEN and game ends on all 841062 plies
   (`rules.fsf_maharajah_agrees_with_the_referee`); FSF built from the fork, 80 games under
   each referee, no illegal move. To be offered upstream.
5. **H.G. Muller's notation, in our fork (2026-12-10):** branch `unmoved-pawns` (on top of
   `maharajah-sides`) adds `unmovedPawnChar` (a pawn that has not moved is `D` / `d` and
   double-steps once from wherever it stands), `promotionsInFen` (a field after the move
   number with each side's promotion choices, e.g. `QRBNACMqrbn`) and `chessOnlyDrawRules`.
   They write Maharajah without fields 7 and 8 (`maharajahd`, `akhara17d`). Checked: 4000
   games each, the referee's FEN translated (`rules.fsf_*_in_unmoved_letters_*`), no
   difference. One rule differs: a classic side's pawn double-steps by rank (Maharajah §7),
   so in an étude a classic pawn on its first rank would get the double step again after
   stepping to rank 2 / 7; the notation keeps it per pawn. Owner's decision (2026-12-10): a
   classic side has no pawns on its first rank, as in chess; Maharajah's rules and étude
   editor are still to say so. The draft issue for upstream is `docs/FSF_UPSTREAM.md`.

Nothing changes in Maharajah: rules, engine, app, server, site, texts and network stay.

**Base 17.** Based on Maharajah's variant rules (owner, 2026-12-01):

- army: any of the 16 non-royal pieces and pawns, mirrored, no budget; the counter shows
  the sum of SF weights;
- placement: king on e1 / e8, own half, filled from the home rank outward;
- pawns may start on any rank of the own half, as in Maharajah;
- both sides play variant rules: no castling, each pawn one double step on its first move,
  from any rank (Fairy-Stockfish as in "The double step and Fairy-Stockfish");
- promotion to any of the 16 non-royal pieces;
- end of game: mate, stalemate draw, threefold repetition, the 50-move rule (as
  Fairy-Stockfish plays it), insufficient material where no mate is possible at all.

Insufficient material is decided by a table computed once: for each piece, does any
checkmate position of king and piece against a bare king exist? Where none exists, K +
piece vs K is a draw (like K + N vs K in chess). The article's table lists the pieces that
cannot *force* mate (W, F, N, B, X); the draw rule needs the stricter "cannot mate at all",
computed by enumerating the positions as `kxk.c` does.

Referee work: promotion to the nine new pieces (now none), the 50-move rule and the
insufficient-material table for variant positions (now orthodox only).

**Amazon, Almost Chess, Chigorin.** Chess with other pieces, castling as in chess. From
Fairy-Stockfish `variant.cpp`:

| Game | Start | Promotion |
| --- | --- | --- |
| Amazon | `rnbmkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBMKBNR w KQkq - 0 1` | M R B N |
| Almost Chess | `rnbckbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBCKBNR w KQkq - 0 1` | C R B N |
| Chigorin | `rbbqkbbr/pppppppp/8/8/8/8/PPPPPPPP/RNNCKNNR w KQkq - 0 1` | White C R N, Black Q R B |

FSF writes the amazon as `a`; ours is `M` (our `A` is the Archbishop). FENs above are in
our letters.

Our referee decides a side's status from the start: a side not in the orthodox array plays
variant rules. Here that would take castling away and allow promotion to A C M, against
the rules above. So these games need side rules given by the game file (`sides`), not
derived from the start.

**Chess960.** Back rank shuffled with the bishops on opposite colours and the king between
the rooks, Black mirrored; 960 positions, No. 518 is chess. Castling ends with king and
rook on the usual squares (g1 / f1 or c1 / d1); every square between each piece and its
destination must be empty (apart from that king and rook), and the king must not be in
check or pass an attacked square. UCI writes castling as the king taking its own rook
(`e1h1`); FEN castling rights as rook files (`HAha`, Shredder-FEN).

**Maharajah960.** Proposal: a shuffled, mirrored back rank of Maharajah pieces, pawns on
rank 2 / 7, both sides variant (no castling, so no 960 castling needed). Open: a fixed
back-rank set or one chosen from the army.

## Pieces: identity, letters, images

A piece is three separate things.

| | What | Who sets it |
| --- | --- | --- |
| Identity | its moves in **Betza** notation: `QN` Maharajah, `NN` nightrider, `A` alfil, `WfF` shogi gold, `mfWcfF` pawn | the piece catalogue or the game file |
| Letters for people | any abbreviation, also of several letters (`NN`, `Am`) | the game's author, in the game file |
| Letters for engines | exactly one letter per piece kind | akhara, for each engine |

- **Betza is the identity.** The bases are generators, not lists: base 17 is every union
  of `{—, W, R} × {—, F, B} × {—, N}`. Any other piece is one more Betza string.
- **Letters belong to the game.** There is no global alphabet; the same letter may mean
  different pieces in different games (Seirawan: H = B+N; ours: H = B+W). Every PGN carries
  the game in its `Variant` tag.
- **Abbreviations of several letters** are written in FEN in parentheses: `(NN)` White,
  `(nn)` Black, e.g. `r(nn)bqkb(nn)r/…`. Square brackets are taken (FSF writes the reserve
  there, `[EHeh]`). In PGN moves such abbreviations (`(NN)f3`) are not standard SAN: our
  PGN with them opens in Akhara but not in other programs.
- **Akhara translates.** For each engine it assigns one letter per piece kind (for
  Fairy-Stockfish free letters in the generated `.ini`; for Maharajah its fixed `A C M`)
  and translates FEN and moves both ways. The author never sees these letters.
- **Limit: 26 piece kinds per game**, pawn and king included, because engines take one
  letter per kind. A limit of the engines, not of the format.
- **Checks on a game file:** two abbreviations equal, more than 26 kinds, an unknown
  Betza: the file is rejected.
- **Images (UI only).** All 17 pieces of the base, in four sets: nine from
  `maharajah_shared_ui`, the other nine (W, F, WFN, WN, FN, BW, RF, BWN, RFN) in
  `ui/assets/pieces/`, drawn in the same styles. A game
  is offered in the UI only if every piece has an image. Later maybe: a disc with the
  author's abbreviation for pieces without one.

Our built-in games keep one letter per piece, so their FEN and PGN stay standard:

| Letter | Betza | Piece | From |
| --- | --- | --- | --- |
| P N B R Q K | | chess pieces | chess |
| A | BN | Archbishop | Maharajah |
| C | RN | Chancellor | Maharajah |
| M | QN | Maharajah | Maharajah |
| W | W | Wazir | shatranj, fairy |
| F | F | Ferz | shatranj |
| X | WN | | fairy |
| Y | FN | | fairy |
| Z | WFN | | fairy |
| H | BW | Dragon horse | shogi |
| G | RF | Dragon king | shogi |
| U | BWN | | fairy |
| T | RFN | | fairy |

Shared by the referee (`referee/headers/Constants.h`), the FSF files and the UI. `D` is
never used. The letters are frozen (owner, 2026-12-01).

## Fairy-Stockfish

- It plays all 17 pieces through custom pieces in Betza notation
  (`referee/fsf/akhara17.ini`). Its moves match the referee (perft,
  `referee/tests/PerftTests.cpp`).
- It has per-colour options (`promotionPieceTypesWhite/Black`,
  `doubleStepRegionWhite/Black`), so a variant file generated for one start can carry
  Maharajah's per-side rules (classic White, variant Black). The double step per pawn is
  carried by a region of start squares and `go searchmoves` (see "The double step and
  Fairy-Stockfish").
- Castling: the rights live only in the FEN castling field (`KQkq`, or rook files as in
  Shredder-FEN / X-FEN); `K` / `Q` take the outermost rook of that wing. Options set the
  king's destination files, the castling rank, which pieces act as king and rook, and
  Chess960 castling. A side without rights in the FEN never castles, which is exactly
  Maharajah's variant side.
- Its built-in variants use their own letters (`amazon`: `a` = amazon). Akhara therefore
  always generates the variant file from our catalogue, with letters it assigns, even for
  games FSF has built in.
- It values the new pieces with its own formula (table in [BALANCE.md](BALANCE.md)).
- No other engine plays Base 17; tournaments there are FSF against FSF (other versions or
  settings).

## Fairy-Stockfish and the licence

Fairy-Stockfish is GPL-3.0; a program that contains its code must, when distributed, be
GPL-3.0 too. Until 2026-12-04 Akhara was MIT and kept FSF behind a process boundary. The
owner then chose GPL-3 for Akhara (2026-12-04): a variant arena is worth more with FSF's
rules built in than with a permissive licence. The cost, accepted: no closed forks of
Akhara, and stores that refuse GPL (Mac App Store) are harder; Akhara ships as GitHub
releases anyway.

What this allows:

- link Fairy-Stockfish's code into `akhara` (a fork, as a git submodule under
  `referee/third_party/`), as pyffish and ffish do, and use it as the referee;
- patch the fork for Maharajah's per-side rules and offer the patches upstream;
- ship FSF binaries with Akhara, with the GPL text and a link to their source.

Still required: every release carries `LICENSE` and the complete source (the submodule's
commit included). The referee's code copied from MaharajahCXX is the same author's and is
GPL-3 here; MaharajahCXX itself stays MIT in its own repository.

**FSF as the rules authority (CLI done 2026-12-04).** For games our referee does not know,
akhara links Fairy-Stockfish's position code (no search; `referee/sources/FsfRules.cpp`
behind `Rules.h`) and loads any `variants.ini` (`--variant`, `--variant-file`): legal
moves, check, game end, SAN and FEN come from it. FSF's piece tables are global, so one
FSF variant at a time per process. Checked: FSF vs FSF, 8 games each of capablanca, shogi
(drops) and xiangqi (stalemate lost) at 2+0.05, every game played to its end. All of FSF's
games are then available, also when the engines are not FSF. The limit: in those games a
bug in FSF's rules goes unnoticed. The tournament records the referee (`akhara` or `fsf`).
Games of the base keep our own referee, cross-checked with FSF by perft.

## The game description format

JSON: the referee already parses it (`referee/headers/Json.h`), Dart has `jsonDecode`.

### Piece catalogue (`games/pieces.json`, shared)

Pieces of the built-in games, keyed by Betza:

```json
{
  "N":   { "line": "none", "diag": "none", "knight": true,  "name": "piece_knight",     "sf": 781 },
  "B":   { "line": "none", "diag": "ride", "knight": false, "name": "piece_bishop",     "sf": 825 },
  "BN":  { "line": "none", "diag": "ride", "knight": true,  "name": "piece_archbishop", "sf": 1987 },
  "W":   { "line": "step", "diag": "none", "knight": false, "name": "piece_wazir",      "sf": 373 },
  "RFN": { "line": "ride", "diag": "step", "knight": true,  "name": "piece_rfn",        "sf": 2771 }
}
```

`line`, `diag`, `knight` are the three switches of the base. `name` is the l10n key of the
piece's name. `sf` is the middlegame weight for the army counter.

### Game file (`games/<id>.json`)

| Field | Meaning |
| --- | --- |
| `id`, `version` | `"maharajah"`, `1`; both go into the PGN |
| `name` | l10n key of the game's name (the 16 languages of Maharajah_ui) |
| `board` | `{ "files": 8, "ranks": 8 }`; only 8×8 for now |
| `pieces` | the game's pieces besides pawn and king: abbreviation → `{ "betza": …, "name": … }` |
| `start` | how the start position is made: `fixed`, `shuffle` or `build` |
| `rules` | named rule sets: `castling` (`none`, `standard`, `960`), `promotion` (abbreviations, or `{ "white": …, "black": … }`), `double_step` (`home-rank`, `once-any-rank`) |
| `sides` | which rule set each side plays: one name for both, `{ "white": …, "black": … }`, or `"by-start"` (Maharajah: orthodox array → classic) |
| `end` | `stalemate`, `repetition`, `fifty_moves`, `insufficient_material` (each `true`, `false` or `"classic-only"`; `insufficient_material` also `"table"`, the computed table) |
| `referee` | `"akhara"` (pieces and rules our referee knows) or `"fsf"` (FSF as the rules authority) |
| `engines` | engine kinds that know every piece of the game, e.g. `["maharajah", "fsf"]` |

A piece of the catalogue needs only its abbreviation and Betza in the game file; its name
and weight come from the catalogue.

Start types:

| Type | Games | Fields |
| --- | --- | --- |
| `fixed` | Chess, Amazon, Almost, Chigorin | `fen` |
| `shuffle` | Chess960, Maharajah960 | `back_rank`, `constraints`, `mirror` |
| `build` | Maharajah, Base 17 | `budget` and `prices`, or `show: "sf"`; `king`; `placement`; `black` (`free`, `mirror`); optional `pawn_ranks` (ranks pawns may start on) |

### Examples

Chess:

```json
{
  "id": "chess", "version": 1, "name": "game_chess",
  "board": { "files": 8, "ranks": 8 },
  "pieces": { "N": { "betza": "N" }, "B": { "betza": "B" }, "R": { "betza": "R" }, "Q": { "betza": "Q" } },
  "start": { "type": "fixed", "fen": "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1" },
  "rules": { "classic": { "castling": "standard", "promotion": "NBRQ", "double_step": "home-rank" } },
  "sides": "classic",
  "end": { "stalemate": "draw", "repetition": 3, "fifty_moves": true, "insufficient_material": true },
  "referee": "akhara",
  "engines": ["maharajah", "fsf"]
}
```

Maharajah:

```json
{
  "id": "maharajah", "version": 1, "name": "game_maharajah",
  "board": { "files": 8, "ranks": 8 },
  "pieces": {
    "N": { "betza": "N" }, "B": { "betza": "B" }, "R": { "betza": "R" }, "Q": { "betza": "Q" },
    "A": { "betza": "BN" }, "C": { "betza": "RN" }, "M": { "betza": "QN" }
  },
  "start": {
    "type": "build",
    "budget": 39,
    "prices": { "P": 1, "N": 3, "B": 3, "R": 5, "Q": 9, "A": 6, "C": 8, "M": 13 },
    "king": "e1",
    "placement": "own-half-fill-from-home",
    "black": "free"
  },
  "rules": {
    "classic": { "castling": "standard", "promotion": "NBRQ", "double_step": "home-rank" },
    "variant": { "castling": "none", "promotion": "NBRQACM", "double_step": "once-any-rank" }
  },
  "sides": "by-start",
  "end": { "stalemate": "draw", "repetition": 3, "fifty_moves": "classic-only", "insufficient_material": "classic-only" },
  "referee": "akhara",
  "engines": ["maharajah", "fsf"]
}
```

Base 17 (fields that differ from Maharajah; `pieces` lists all 16 non-royal pieces):

```json
"start": { "type": "build", "show": "sf", "king": "e1",
           "placement": "own-half-fill-from-home", "black": "mirror" },
"rules": { "variant": { "castling": "none", "promotion": "NBRQACMWFXYZHGUT", "double_step": "once-any-rank" } },
"sides": "variant",
"end": { "stalemate": "draw", "repetition": 3, "fifty_moves": true, "insufficient_material": "table" },
"engines": ["fsf"]
```

Chigorin (promotion differs by colour):

```json
"start": { "type": "fixed", "fen": "rbbqkbbr/pppppppp/8/8/8/8/PPPPPPPP/RNNCKNNR w KQkq - 0 1" },
"rules": { "classic": { "castling": "standard",
                        "promotion": { "white": "CRN", "black": "QRB" },
                        "double_step": "home-rank" } },
"sides": "classic"
```

Chess960:

```json
"start": { "type": "shuffle", "back_rank": "RNBQKBNR",
           "constraints": ["bishops-opposite-colours", "king-between-rooks"], "mirror": true },
"rules": { "classic": { "castling": "960", "promotion": "NBRQ", "double_step": "home-rank" } }
```

An author's game with an abbreviation of two letters (Nightrider, CLI only, FSF as referee):

```json
"pieces": { "(NN)": { "betza": "NN" }, "B": { "betza": "B" }, "R": { "betza": "R" }, "Q": { "betza": "Q" } },
"start": { "type": "fixed", "fen": "r(nn)bqkb(nn)r/pppppppp/8/8/8/8/PPPPPPPP/R(NN)BQKB(NN)R w KQkq - 0 1" },
"referee": "fsf",
"engines": ["fsf"]
```

### What the format gives

- The game switch is the list of built-in files in `games/`.
- One position check everywhere: allowed pieces, the `start` rules, nobody in check
  before the first move, the side to move has a legal move.
- Warnings from the file itself, e.g. a rule Fairy-Stockfish cannot express even with a
  generated variant file and `go searchmoves`: "Fairy-Stockfish plays this incompletely".
- PGN tags `[Variant "maharajah"]` and `[VariantVersion "1"]`.

## Later

- **Other board sizes.** Our referee keeps the board in 64-bit words (`u64`), so 8×8 is its
  maximum; smaller boards would need masks, larger ones a new core. Fairy-Stockfish plays
  smaller boards in our build (`maxFile`, `maxRank`) and up to 12 files × 10 ranks only in
  the `largeboards=yes` build (Capablanca, Grand Chess, xiangqi, shogi). Placement rules
  ("own half", "king on e1"), pawn rules and square names (`a10`) would have to follow the
  board size. The Maharajah engine is 8×8 only.
- **Base 26.** Giving the knight a ride (nightrider, `NN`) completes the base: every one of
  the three shortest moves of the square gets none / step / ride, 3 · 3 · 3 − 1 = 26
  pieces. With the pawn that is 27 kinds, more than 26 letters, so one game cannot hold the
  whole base; a game uses part of it. The referee would need the knight ride.
- **UI for authors' games:** a disc with the abbreviation for pieces without an image.

## Open questions

- [x] Base 17: pawns anywhere in the own half, one double step each, as in Maharajah.
- [x] Maharajah's double step stays; FSF gets a region of start squares and `go searchmoves`.
- [x] Base 17: promotion to all 16 non-royal pieces.
- [x] Base 17: 50-move rule on; insufficient material from a computed table.
- [x] Freeze the letters X Y Z H G U T.
- [ ] Compute the insufficient-material table for the 16 pieces.
- [ ] Akhara: generate the double-step region per start, send `go searchmoves` to FSF.
- [ ] Propose a per-pawn double-step right to the Fairy-Stockfish authors?
- [ ] Maharajah960: a fixed back-rank set or one chosen from the army?
- [ ] SF weights: stored in `pieces.json`, or asked from FSF at run time?
- [ ] Referee: take each side's rules from the game file (`sides`) instead of deriving them
      from the start position.
- [ ] Referee: Chess960 castling.
- [ ] Referee: move generation from Betza (leap / ride / step) instead of the fixed 17
      pieces, for pieces outside the base on 8×8.
