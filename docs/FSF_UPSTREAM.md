# Draft: issue for fairy-stockfish/Fairy-Stockfish

Not posted. Title and body below, as they would go to GitHub.

---

**Title:** Per-piece initial-move right (the pawn's double step kept per pawn, in the FEN)

**Body:**

Today the right to an initial move (a pawn's double step, any `i` move) is decided by
square: a piece may make it when it stands in `doubleStepRegion`. That works when every
pawn starts on one rank and cannot come back to it. It breaks when pieces with initial
moves start on more than one rank or anywhere the player chooses:

- #885 (closed as a duplicate of #618): in Wolf chess a sergeant that steps onto a square
  a pawn started from may double-step again.
- Maharajah chess (https://maharajah.one): each side builds its army freely on its first
  three ranks; a pawn may double-step once, from whichever rank it started on, and loses
  the right when it moves. No region expresses this: a pawn that moves from rank 2 to
  rank 3 must not regain the right that the pawn which started on rank 3 still has.

#618 (regions per piece type) would not cover these cases: the right belongs to the
piece, not to its type or its square.

**Proposal.** An opt-in variant option that keeps the right per piece, the way
`gatesBB` already keeps Seirawan's "has not moved" per square:

- a bitboard in `StateInfo` of the pieces that still have their initial move;
- `do_move` clears the `from` and `to` squares (a piece that moves or is captured loses it);
- move generation and `pseudo_legal` use that bitboard instead of the region;
- the FEN carries the set (an extra field listing the squares, `-` if none) so positions
  round-trip; without the field the region gives the starting set, so existing FENs and
  variants behave as now.

**An implementation exists** in a fork, for pawns:
https://github.com/Villi14/Fairy-Stockfish/commit/e08447149 (branch `maharajah-sides`,
about 130 lines). It is wrapped in an option `variantSides` together with other per-side
rules of Maharajah chess (no castling for a "variant" side, extra promotion types, the
n-move rule only for chess-only positions). It was checked against an independent
implementation of Maharajah's rules: 4000 random games from random armies, the same legal
moves, FEN and game end on all 841,062 plies; a second check on a 17-piece army set
(4000 games) agrees as well.

The set is not in the hash key in the fork: it changes only on irreversible moves, so it
cannot affect repetition, and a TT move is re-checked by `pseudo_legal`. Happy to add it to
the key if you prefer.

**Question.** Would you accept this upstream, and in which form?

1. the generic piece above alone (per-piece initial-move right, for all `pawnTypes` / `i`
   moves), with Maharajah's remaining per-side rules kept in the fork; or
2. the fork's `variantSides` as it is, plus Maharajah in `variants.ini`.

I would prepare the PR in the form you choose, with tests.
