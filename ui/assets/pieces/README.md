# Piece images

All pieces come from Wikimedia Commons, <https://commons.wikimedia.org/wiki/Template:SVG_chess_pieces>
(downloaded 2026-12-01, owner's decision). macOS file names ignore case and Commons names
pieces by case (`Chess_alt45` archbishop, `Chess_Alt45` amazon), so the files carry
descriptive names here. Licence of each file as stated on its Commons page
(`https://commons.wikimedia.org/wiki/File:<Commons name>`).

## `commons/`: unmodified Commons files

| File here | Commons name | Akhara FEN | Author | Licence used |
| --- | --- | --- | --- | --- |
| `king_{white,black}.svg` | `Chess_k{l,d}t45.svg` | K | Colin M.L. Burnett (Cburnett) | 3-clause BSD |
| `queen_*` | `Chess_q{l,d}t45.svg` | Q | Cburnett | 3-clause BSD |
| `rook_*` | `Chess_r{l,d}t45.svg` | R | Cburnett | 3-clause BSD |
| `bishop_*` | `Chess_b{l,d}t45.svg` | B | Cburnett | 3-clause BSD |
| `knight_*` | `Chess_n{l,d}t45.svg` | N | Cburnett | 3-clause BSD |
| `pawn_*` | `Chess_p{l,d}t45.svg` | P | Cburnett | 3-clause BSD |
| `wazir_*` | `Chess_W{l,d}t45.svg` | W | Sammy2012 | CC0 |
| `ferz_*` | `Chess_F{l,d}t45.svg` | F | Sammy2012 | CC0 |
| `archbishop_*` | `Chess_a{l,d}t45.svg` | A (BN) | derived from Cburnett's bishop and knight (see the file pages) | CC BY-SA 3.0 |
| `chancellor_*` | `Chess_c{l,d}t45.svg` | C (RN) | derived from Cburnett's pieces via the archbishop (see the file pages) | CC BY-SA 3.0 |
| `amazon_white.svg` | `Chess_Alt45.svg` | M (QN) | Mszulc29 | CC BY-SA 4.0 |
| `amazon_black.svg` | `Chess_Adt45.svg` | m | Mszulc29 | CC0 |
| `centaur_white.svg` | `Chess_Clt45.svg` | Z (WFN) | Sunny3113 | CC BY-SA 4.0 |
| `centaur_black.svg` | `Chess_Cdt45.svg` | z | CheChe | CC0 |

Cburnett's pieces are also offered under GFDL, GPL and CC BY-SA 3.0; Akhara uses them
under the BSD licence below.

## `derived/`: Akhara's six pieces Commons has no image for

Made by `ui/tool/compose_pieces.py` from the files above, in Commons' own way of combining
pieces (its archbishop is a knight with the bishop's base): the base piece, made smaller and
standing at the foot of the square, with the wazir (+, orthogonal step) or ferz (×,
diagonal step) standing in front of it at the top centre. The bishop under BW's wazir is drawn
without its cross, which would read as a second +.

| File | Akhara FEN | Betza | Made from | Licence |
| --- | --- | --- | --- | --- |
| `wn_*` | X | WN | knight + wazir | 3-clause BSD (Cburnett) with CC0 parts |
| `fn_*` | Y | FN | knight + ferz | 3-clause BSD (Cburnett) with CC0 parts |
| `bw_*` | H | BW | bishop + wazir | 3-clause BSD (Cburnett) with CC0 parts |
| `rf_*` | G | RF | rook + ferz | 3-clause BSD (Cburnett) with CC0 parts |
| `bwn_*` | U | BWN | archbishop + wazir | CC BY-SA 3.0 |
| `rfn_*` | T | RFN | chancellor + ferz | CC BY-SA 3.0 |

`derived/archbishop_*` and `derived/amazon_*` are the Commons files with their CSS
classes inlined as attributes (flutter_svg ignores `<style>`); the drawing is unchanged,
the licence that of the original.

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

The CC BY-SA files (archbishop, chancellor, the white amazon and centaur, `bwn`, `rfn`,
the shogi pieces)
stay under their licence (<https://creativecommons.org/licenses/by-sa/3.0/>,
<https://creativecommons.org/licenses/by-sa/4.0/>); changes to them must be shared
alike. The rest of Akhara is GPL-3.

## 3-clause BSD licence of the Cburnett pieces

```text
Copyright (c) Colin M.L. Burnett
All rights reserved.

Redistribution and use in source and binary forms, with or without modification, are
permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this list of
   conditions and the following disclaimer.
2. Redistributions in binary form must reproduce the above copyright notice, this list of
   conditions and the following disclaimer in the documentation and/or other materials
   provided with the distribution.
3. Neither the name of the copyright holder nor the names of its contributors may be used
   to endorse or promote products derived from this software without specific prior
   written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS
OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR
TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```
