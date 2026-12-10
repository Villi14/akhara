# Draft: issue for fairy-stockfish/Fairy-Stockfish

Not posted. Title and body below, as they would go to GitHub.

---

**Title:** Pawns that keep their double step until they move, and promotion choices in the FEN

**Body:**

Hi Fabian,

In Fairy-Stockfish a pawn may double-step when it stands in `doubleStepRegion`. So the right
belongs to the square, not to the pawn: a piece that steps onto such a square gets the double
step again. That is #885 (Wolf chess, closed as a duplicate of #618).

We have the same problem in our game, Maharajah chess (<https://maharajah.one>). Each side
sets up its army freely in its own half, ranks 1–4, filled from home outward, so pawns can
start on any of the four ranks. Every pawn may double-step once, from whatever rank it
starts on, and loses the right when it moves. A side that does not bring the orthodox army
never castles and may also promote to the archbishop, chancellor and maharajah (queen +
knight).

H.G. Muller suggested writing all of this in a FEN with no new concepts. The details below,
the field's format included, are ours, so any mistakes in them are ours too:

1. **A pawn that has not moved is written `D` / `d`.** It may double-step once, from wherever
   it stands, and is written as an ordinary `P` / `p` after it moves. No other pawn
   double-steps, so the right travels with the pawn.
2. **A FEN field with the promotion choices of each side**, after the move number, for
   example `NBRQACMnbrq`: White may promote to N B R Q A C M, Black only to n b r q. Then
   the two sides of one game can promote differently.

Castling needs nothing new: the castling field already says who may castle.

An example, White with the new pieces and Black with the orthodox army (its pawns are `d`
too, since they have not moved):

```text
rnbqkbnr/dddddddd/8/8/8/2DDND2/DDDDDDDD/NNBAKBNN w kq - 0 1 NBRQACMnbrq
```

**We have implemented it** in our fork, as three variant options:
<https://github.com/Villi14/Fairy-Stockfish/commit/8b9b9d7> (branch `unmoved-pawns`).

- `unmovedPawnChar = d`: inside, `D` is an ordinary pawn with a bit set in `StateInfo`, so
  en passant, promotion and move notation (`c2c4`) stay as they are;
- `promotionsInFen = true`: the field above;
- `chessOnlyDrawRules = true`: Maharajah keeps the 50-move rule and insufficient material
  for positions of chess pieces alone.

It was checked against our own rules implementation: 4000 random games from random armies,
the same legal moves, FEN and game end on every ply (about 790,000 plies), and the same for
an army set of 17 piece types.

Would you accept this upstream? The fork's branch sits on top of our first approach, so we
would rebase it onto your master as a clean pull request, in whatever form suits you.

Why it matters to us: we are building Akhara (<https://github.com/Villi14/akhara>), an arena
where chess engines play each other, with Fairy-Stockfish built in as the referee. We would
rather follow Fairy-Stockfish itself than keep a fork, and we would like Maharajah to be
playable wherever Fairy-Stockfish is used.

Thank you for Fairy-Stockfish!
