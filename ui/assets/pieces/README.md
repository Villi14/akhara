# Piece images

The king, queen, rook, bishop, knight, pawn, archbishop, chancellor and amazon are not
here: they are the piece sets of the `maharajah_shared_ui` package (Classic Gradient,
Classic, Noto Gradient, Noto), the same the Maharajah app draws. The set is picked in
Settings, Pieces.

## `classic/`, `classic_gradient/`, `noto/`, `noto_gradient/`: the nine pieces only Akhara has

Made in each set's style by `ui/tool/compose_pieces.py`, 72 x 72, filling the square as the
sets' own pieces do. Run again (in `ui/`) when a set changes:
`python3 tool/compose_pieces.py ../../maharajah_shared_ui/assets/images/pieces`.

| File | Akhara FEN | Betza | Made from |
| --- | --- | --- | --- |
| `wazir_*` | W | W | a disc with + (orthogonal step), drawn by the tool |
| `ferz_*` | F | F | a disc with × (diagonal step), drawn by the tool |
| `centaur_*` | Z | WFN | the set's king behind its knight, as the amazon is the queen behind it |
| `wn_*` | X | WN | knight + wazir |
| `fn_*` | Y | FN | knight + ferz |
| `bw_*` | H | BW | bishop + wazir |
| `rf_*` | G | RF | rook + ferz |
| `bwn_*` | U | BWN | archbishop + wazir |
| `rfn_*` | T | RFN | chancellor + ferz |

In the last six the base piece, made smaller, stands at the foot of the square with the wazir's
or ferz's disc behind it at the top centre. The bishop under BW's wazir is drawn without its
cross, which would read as a second +.

The disc with + or × follows Sammy2012's wazir and ferz on Wikimedia Commons (CC0). The licence
is that of the set the pieces are made from: 3-clause BSD for the two Classic sets (derived from
Cburnett's pieces; `LICENSE.txt` beside them), SIL Open Font License 1.1 for the two Noto sets
(`OFL.txt` beside them).

## `shogi/`: shogi pieces

The Ryoko set by Luffykudo, Wikimedia Commons (downloaded 2026-12-04), CC BY-SA 4.0
(<https://creativecommons.org/licenses/by-sa/4.0/>), files unmodified. Used for games of
Fairy-Stockfish's shogi family (`board_style` `shogi`); the second player's pieces are the
same images turned round.

| File | Commons name | Piece |
| --- | --- | --- |
| `fuhyo.svg` | `Fuhyo (Ryoko).svg` | pawn |
| `kyosha.svg` | `Kyosha (Ryoko).svg` | lance |
| `keima.svg` | `Keima (Ryoko).svg` | knight |
| `ginsho.svg` | `Ginsho (Ryoko).svg` | silver |
| `kinsho.svg` | `Kinsho (Ryoko).svg` | gold |
| `kakugyo.svg` | `Kakugyo (Ryoko).svg` | bishop |
| `hisha.svg` | `Hisha (Ryoko).svg` | rook |
| `gyokusho.svg` | `Gyokusho (Ryoko).svg` | the first player's king |
| `ousho.svg` | `Ousho (Ryoko).svg` | the second player's king |
| `tokin.svg` | `Tokin (Ryoko, Red).svg` | promoted pawn |
| `narikyo.svg` | `Narikyo (Ryoko, Red).svg` | promoted lance |
| `narikei.svg` | `Narikei (Ryoko, Red).svg` | promoted knight |
| `narigin.svg` | `Narigin (Ryoko, Red).svg` | promoted silver |
| `ryuma.svg` | `Ryuma (Ryoko, Red).svg` | horse (promoted bishop) |
| `ryuou.svg` | `Ryuou (Ryoko, Red).svg` | dragon (promoted rook) |

The shogi pieces stay under their licence; changes to them must be shared alike. The rest
of Akhara is GPL-3.
