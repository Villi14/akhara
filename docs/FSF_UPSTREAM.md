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
starts on, and loses the right when it moves. A side that uses the new
pieces (archbishop, chancellor, maharajah) may also promote to them and never castles.

H.G. Muller suggested the idea of writing all of this in a FEN with no new concepts. The
details below, the field's format included, are ours, so any mistakes in them are ours too:

1. **An unmoved pawn is its own piece, `D` / `d`.** It moves like a pawn plus the double step,
   and turns into an ordinary `P` / `p` after its first move. The right travels with the pawn,
   so nothing else has to remember it. In Fairy-Stockfish this needs a piece to change type
   when it moves anywhere on the board, which is what #618 (regions per piece type) would
   give.
2. **A FEN field with the promotion choices of each side**, for example `QRBNACMqrbn`: White
   may promote to Q R B N A C M, Black only to q r b n. Then a game can give the two sides
   different promotion sets.

Castling needs nothing new: the castling field already says who may castle.

An example, White with the new pieces and Black with the orthodox army:

```text
rnbqkbnr/pppppppp/8/8/8/2DDND2/DDDDDDDD/NNBAKBNN w kq - 0 1 QRBNACMqrbn
```

Would you accept these two features upstream? We would gladly do the work and send a pull
request, in whatever form suits you. We already have a working fork with our first approach
(a list of the pawns that may still double-step in an extra FEN field,
<https://github.com/Villi14/Fairy-Stockfish/commit/e08447149>), checked on thousands of random
games against our own rules implementation.

Why it matters to us: we are building Akhara (<https://github.com/Villi14/akhara>), an arena
where chess engines play each other, with Fairy-Stockfish built in as the referee. We would
rather follow Fairy-Stockfish itself than keep a fork, and we would like Maharajah to be
playable wherever Fairy-Stockfish is used.

Thank you for Fairy-Stockfish!
