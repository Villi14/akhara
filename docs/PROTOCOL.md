# akhara --json: the UI line protocol

The UI runs the `akhara` binary as a child process and reads one JSON object per line from
its stdout (UTF-8, flushed per line). Human-readable errors also go to stderr. Every
object has `"event"`. Fields may be added later; readers ignore unknown ones.

## Probe an engine

`akhara --probe cmd=COMMAND [dir=DIR] [proto=uci|xboard] [option.NAME=VALUE ...] --json` → one line, exit 0:

```json
{"event":"engine","name":"Fairy-Stockfish 250726","author":"Fabian Fichter","options":[
  {"name":"Hash","type":"spin","default":"16","min":1,"max":33554432},
  {"name":"Use NNUE","type":"check","default":"true"},
  {"name":"UCI_Variant","type":"combo","default":"chess","vars":["3check","..."]},
  {"name":"Clear Hash","type":"button","default":""}]}
```

`default` is always a string (`"<empty>"` reads as `""`; a string option's default runs to
the end of the line). `min`/`max` only for spin, `vars` only for combo. Options given with
`option.` are set before `isready` (needed when e.g. `VariantPath` changes the
`UCI_Variant` list). An xboard engine of protocol version 1 has no way to give its name or
options: `name` and `author` are `""`, `options` is empty. On failure: `{"event":"error","message":"..."}`, exit 1.

## List the variants

`akhara --variants [--variant-file FILE] --json` → one line, exit 0:

```json
{"event":"variants","variants":["3check","...","xiangqi"],"file":["maharajah"]}
```

`variants`: every Fairy-Stockfish variant `--variant` takes (built in, and the file's);
`file`: the ones the file defines (empty without `--variant-file`). A file that cannot be
read: `error`, exit 2.

## Tournament

`akhara --json --engine ... [any tournament option]`. Stdin: a line `stop`, or stdin
closing, cancels (no new games; running games stop at once and count nowhere: an engine
that thinks is told to move, UCI `stop`, xboard `?`, its answer is dropped, and it is
killed after 0.5 s without one). A line `pause` holds the tournament until a line
`resume`: no new game starts, and each running game waits before its next move (the engine
on move finishes its search first, so one more `move` may come). Time on hold is on
nobody's clock. `stop` also ends a paused tournament. Events in order:

| event | fields |
| --- | --- |
| `game` | first: `variant` (`""` = Akhara's own referee, the 17-piece base), `board_style` (Fairy-Stockfish's `variantTemplate`: `xiangqi`, `janggi` = pieces on the points with palaces, `shogi` = shogi pieces, `fairy`, ...; `""` for Akhara's), `files`, `ranks` (up to 12 × 10), `hands` (captured pieces go to a hand, written `[...]` after the placement in the FEN), `start_fen`, `pieces`: `[{letter, name, betza}]` (`letter` uppercase = White, its lowercase = Black; FEN may also write a promoted piece as `+` and the letter; two letters may be the same piece: `P` and `D`, a pawn that has not moved, in `maharajahd`) |
| `seed` | `seed` (only with `order=random`, before the schedule) |
| `tournament_started` | `schedule`: `[{game, round, white, black, fen}]` (`white`/`black` index the `--engine` list) |
| `game_started` | `game`, `round` (string), `white`, `black` (names), `fen`, `white_tc`, `black_tc` (`"10+0.1"`, or `"nodes=100000"`: nodes per move, no clock, its `clock_ms` always 0), `white_clock_ms`, `black_clock_ms` |
| `move` | `game`, `ply`, `uci`, `san`, `fen` (after the move: Akhara FEN, or the variant's), `score` (`{"cp":N}`, `{"mate":N}` from the mover's side, N < 0 = being mated, or `null`: the engine gave none, as MicroChess never does), `time_ms`, `white_clock_ms`, `black_clock_ms` (after the increment) |
| `game_finished` | `game`, `result` (`1-0`, `0-1`, `1/2-1/2`), `termination` (code below), `reason` (text), `detail`, `pgn` (the game as written to `--pgnout`) |
| `game_cancelled` | `game` |
| `game_paused` | `game` (it waits for `resume`; the side to move's clock stands still) |
| `game_resumed` | `game` (the side to move's clock runs again; not sent for a game cancelled while paused) |
| `standings` | `after_game`, `standings`: `[{name, wins, draws, losses, points, elo, margin, los}]` in `--engine` order; `elo`/`margin` may be `null` |
| `sprt` | `llr`, `lower`, `upper`, `decision` (`"H0"`, `"H1"` or `null`) |
| `warning` | `kind` (below), `engine` (name; `""` for the PGN kinds), `game` (the game it should play; `chess` = Akhara's own), `value` (`other_variant`: the game it is set to; the PGN kinds: the file), `held` |
| `tournament_finished` | `cancelled`, `standings` |
| `error` | `message` (bad arguments: exit 2; an engine that cannot start, or any other failure: exit 1) |

Termination codes: `checkmate`, `stalemate`, `repetition`, `fifty_moves`,
`insufficient_material`, `adjudicated_draw`, `adjudicated_resign`, `max_moves`,
`illegal_move`, `time_forfeit`, `engine_failure`, `resignation`, `false_claim` (xboard
engines: "resign", or a result claimed instead of a move while the game goes on; a claim
that every legal move would bring at once, such as a bare king that cannot bare back,
ends the game with the claimed result and the termination of that end) and
`variant_rule` (a Fairy-Stockfish variant's own end: xiangqi stalemate, perpetual check,
extinction, ...; `detail` names it).

Warnings (`kind`): before the first game `no_variant` (the engine lists its games,
`UCI_Variant` or xboard's `variants`, and this one is not there), `other_variant` (it is set
to another one of them) and `no_chess960` (the game castles as Chess960, the engine has no
`UCI_Chess960`); an engine that lists no games gives no warning (Pikafish; Maharajah plays
`maharajahd` so), nor does one given a `VariantPath`. After a game, once an engine:
`repeated_failures`, two games running lost by `illegal_move`, `engine_failure` or
`false_claim`. The PGN file: `pgn_unwritten`, a game could not be written to `--pgnout` (a
full disk); akhara keeps the text, cuts the file back to its last whole game and tries again
after every game, and warns once until a write succeeds. `pgn_incomplete`: the tournament is
over and the file still lacks games (never held). With `--hold-on-trouble` a warning also holds the tournament, as `pause` does
(`held` true; false when no game is left): `resume` goes on, `stop` ends it.

Moves (`uci`) are as the engines write them: `a10a9` on boards with ten ranks, `P@e5` for a
drop, `e7e8m` promotes to the piece of letter `m`. `fen` is the variant's own FEN.

With `--concurrency` > 1 the events of different games interleave; `game` tells them
apart. Numbers with a fraction are written with two decimals.
