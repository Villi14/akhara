# Equal starts and piece prices

Akhara runs engine tournaments with different sets of the 17 pieces, and both sides must
start equal. Equality between **engines** comes from the tournament schedule (each start
played twice, colours swapped); equality between **armies** comes from piece prices.

The 17 pieces: king, P N B R Q, the compounds A (B+N), C (R+N), M (Q+N), and nine new
ones: W, F, X (W+N), Y (F+N), Z (W+F+N), H (B+W), G (R+F), U (B+W+N), T (R+F+N).

## Who does what

Fairy-Stockfish is only an engine: it gets a position over UCI and returns a move. A
tournament needs a separate arbiter, which here is akhara.

| Program | Role | What it does |
| --- | --- | --- |
| Maharajah, Fairy-Stockfish | engine | searches the position, returns a move |
| akhara | arbiter | starts the engines, checks moves against the 17-piece rules, keeps the clocks, ends games, schedules the tournament, standings, Elo, SPRT, PGN |
| Akhara app | UI | shows what akhara does |

Ready-made arbiters (fastchess, cutechess) know neither our 17 pieces nor per-side rules.
Maharajah knows only the orthodox pieces and A, C, M; sets with W F X Y Z H G U T are
played by Fairy-Stockfish only.

## Equal starts

Simplest: both sides get the same set, placed as mirror images. The start is then exactly
equal and no prices are needed.

1. **Mirrored sets.** For each start position pick a set of the 17 pieces, place it on
   White's half, give Black the mirror image. The set changes from game to game; the
   positions go into an openings file (`--openings`).
2. **Pairs with colours swapped.** Each position is played twice, the engines changing
   sides. Even an unequal position is then fair between engines: each plays each side
   once. The lab already plays this way.
3. **Classic against variant.** The classic army is exactly 39 points (8 + 6 + 6 + 10 + 9);
   the variant side builds another army of 39. A pair gives each engine the classic and
   the variant army once. To also cancel the first-move advantage, play four games: add
   the mirrored position with the classic army as Black.

Different armies are equal only approximately, by price. Strongly unequal starts make
games uninformative: the side with the better army wins, not the better engine.

## Piece prices and Fairy-Stockfish values

Game prices (army budget 39) exist for 8 pieces only; the nine new pieces have none yet.
Fairy-Stockfish gets no values from us: `referee/fsf/akhara17.ini` and
`lab/fsf/akhara_lab.ini` set no `pieceValueMg/Eg`, so it values A, C, M and the new pieces
itself with the formula in its `psqt.cpp` (counting the ways a piece moves and captures).

| Piece | Moves | Game price | SF MG / EG | SF ≈ pawns |
| --- | --- | --- | --- | --- |
| P | | 1 | 126 / 208 (built in) | 0.5 |
| N | | 3 | 781 / 854 (built in) | 3.1 |
| B | | 3 | 825 / 915 (built in) | 3.2 |
| R | | 5 | 1276 / 1380 (built in) | 5 |
| Q | | 9 | 2538 / 2682 (built in) | 10 |
| A | B+N | 6 | 1987 / 2042 | 7.8 |
| C | R+N | 8 | 2240 / 2413 | 8.8 |
| M | Q+N | 13 | 3738 / 3875 | 14.7 |
| W | W | — | 373 / 416 | 1.5 |
| F | F | — | 373 / 416 | 1.5 |
| X | W+N | — | 1203 / 1352 | 4.7 |
| Y | F+N | — | 1203 / 1352 | 4.7 |
| Z | W+F+N | — | 1663 / 1877 | 6.5 |
| H | B+W | — | 1506 / 1506 | 5.9 |
| G | R+F | — | 1742 / 1850 | 6.8 |
| U | B+W+N | — | 2501 / 2620 | 9.8 |
| T | R+F+N | — | 2771 / 3019 | 10.9 |

Pawns on the scale rook = 5 (about 255 SF units per pawn). Game prices from
`MaharajahCXX/sources/CustomSetup.cpp`. SF values for the custom pieces were computed with
the same formula; for the rook it gives 1277 against the built-in 1276.

- The largest gap is the Archbishop: SF ≈ 7.8 pawns against a price of 6, close to the
  known Capablanca-chess estimates (A ≈ C ≈ Q minus half a pawn).
- SF values C and M close to their prices (+0.8 and +1.7).
- The formula is rough: it would give the bishop 1056 instead of the built-in 825.

## Checking prices by games

Take the classic army and, in one of the two armies, swap some pieces for others of the
same total. If the prices are right, the armies score 50%; if one wins more, its price is
wrong.

| Test | Checks | Equal points |
| --- | --- | --- |
| A instead of B+N | Archbishop | 6 = 3 + 3 |
| C instead of R+N | Chancellor | 8 = 5 + 3 |
| M instead of Q+N+P | Maharajah | 13 = 9 + 3 + 1 |
| Q instead of R+N+P | queen | 9 = 5 + 3 + 1 |
| classic against classic minus a pawn | Elo of one pawn | converts results to pawns |

- Each test: a few hundred fast games, colours swapped, played by both Maharajah and
  Fairy-Stockfish so the result does not depend on one engine.
- From one position engines play nearly the same game, so each test needs varied starts:
  a few random first moves, or different placements of the same army.
- Start with A: by SF's estimate its price is furthest off.
- The tools exist: akhara, the lab (`lab/`), SPRT.

## Integer prices

Measured values will be fractional (say A ≈ 7.4); prices must be integers. Recommended:
pawn = 1, round the rest.

| Option | How | Error per piece | Classic army budget |
| --- | --- | --- | --- |
| Pawn = 1, rounded (recommended) | A ≈ 7.4 → 7, M ≈ 13.6 → 14 | up to 0.5 pawn | 39 |
| Unit = half a pawn | P 2, N 6, B 6, R 10, Q 18 | up to 0.25 pawn | 78 |

- A measurement from a few hundred games is itself about 0.2–0.3 pawn uncertain, so finer
  prices would mean little.
- Errors add up with several pieces of one kind: three Maharajahs at +0.4 each are +1.2
  pawns. If such armies are allowed, cap the number of equal heavy pieces or switch to
  half pawns.
- Switch to half pawns later if a piece lands near the middle between two integers (7.5).
- For engine tournaments integer prices matter little: colour-swapped pairs cancel the
  rest. Integer prices are for people building armies.

## Configurable values

Make army prices configurable; engine evaluation values only as an advanced setting, later.

| | Prices for building armies | Piece values inside an engine |
| --- | --- | --- |
| Affects | the start-position generator and the equal-budget check | how the engine evaluates and plays |
| Set in | a table of the 17 pieces (integer prices) and the budget, in the tournament settings | Fairy-Stockfish: only through its variant file (`pieceValueMg/Eg`), not UCI; Maharajah: not checked |
| Default | the game's table: P 1, N 3, B 3, R 5, Q 9, A 6, C 8, M 13, budget 39 | the engine's own |
| Risk | tournaments with different prices are not comparable: record the price table in the PGN | bad values make the engine weaker, and the tournament measures the values, not the engine |
| Decision | do first | postpone |

Configurable prices allow experiments: "what if A costs 7?" Play a tournament and see
whether the results even out. The UI is a copy of Maharajah_ui, like the rest of the app.

## Open questions and next steps

- [ ] Prices for the nine new pieces (W F X Y Z H G U T).
- [ ] Price unit: pawn (budget 39) or half pawn (budget 78).
- [ ] Cap the number of equal heavy pieces in an army?
- [ ] Generator of mirrored positions from given pieces, an openings file for the tournament.
- [ ] Price table in the tournament settings, prices recorded in the PGN.
- [ ] Lab suite `balance`: equal-exchange tests, starting with A.
- [ ] Can Maharajah take piece values (UCI options)?
