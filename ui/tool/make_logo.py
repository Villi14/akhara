#!/usr/bin/env python3
"""Builds assets/images/logo.png: Maharajah_ui's logo with the name Akhara.

Maharajah_ui's logo.png (893 x 267) is its crowned knight and the word Maharajah in a
calligraphic hand, silver, with a dark rim, thicker to the lower right, and a soft
shadow. This keeps the knight as it is (the left of that image) and sets "Akhara" in
Apple Chancery (Kris Holmes, the designer of the Lucida Calligraphy-like hand of the
original) at the original's size, with the same rim and shadow. Only the picture is
shipped, not the font.

usage: make_logo.py MAHARAJAH_LOGO OUT [TEXT]
needs ImageMagick (magick) and macOS's Apple Chancery.
"""
import os
import subprocess
import sys
import tempfile

FONT = '/System/Library/Fonts/Supplemental/Apple Chancery.ttf'
HEIGHT = 267
KNIGHT_RIGHT = 250      # the knight and its shadow end before this x
TEXT_LEFT = 288         # where the original's M starts
BASELINE = 150          # the original's baseline
WIDTH_OF_MAHARAJAH = 462  # the original's word: x 288 to 750
RIGHT_MARGIN = 143      # the original's space after its last letter


def magick(*args):
    subprocess.run(['magick', *args], check=True)


def measure_width(pointsize, tmp):
    probe = os.path.join(tmp, 'probe.png')
    magick('-size', '1200x400', 'xc:black', '-font', FONT, '-pointsize', str(pointsize),
           '-fill', 'white', '-annotate', '+50+300', 'Maharajah', probe)
    out = subprocess.run(['magick', probe, '-trim', '-format', '%w', 'info:'],
                         check=True, capture_output=True, text=True).stdout
    return int(out)


def main():
    source, out = sys.argv[1], sys.argv[2]
    text = sys.argv[3] if len(sys.argv) > 3 else 'Akhara'
    with tempfile.TemporaryDirectory() as tmp:
        p = lambda name: os.path.join(tmp, name)
        # The size at which this hand writes Maharajah as wide as the original.
        pointsize = round(100 * WIDTH_OF_MAHARAJAH / measure_width(100, tmp))
        width = 2000
        # The letters, white on black.
        magick('-size', f'{width}x{HEIGHT}', 'xc:black', '-font', FONT, '-pointsize',
               str(pointsize), '-fill', 'white', '-annotate', f'+{TEXT_LEFT}+{BASELINE}',
               text, p('thin.png'))
        # The original's strokes are heavier than this hand's.
        magick(p('thin.png'), '-morphology', 'Dilate', 'Disk:1', p('mask.png'))
        # Rim: the letters grown by two pixels, dragged two more to the lower right.
        magick(p('mask.png'), '-morphology', 'Dilate', 'Disk:2', p('grown.png'))
        magick(p('grown.png'), '(', '+clone', '-roll', '+1+1', ')', '-compose', 'lighten',
               '-composite', '(', '+clone', '-roll', '+1+1', ')', '-compose', 'lighten',
               '-composite', p('rim.png'))
        # Silver face: near white, greying towards its edge.
        magick(p('mask.png'), '-blur', '0x1.6', '-level', '0,100%', '+level', '86%,98%',
               p('face_grey.png'))
        # Shadow: the rim blurred and pushed down-right, half dark.
        magick(p('rim.png'), '-blur', '0x4', '-roll', '+5+6', '-evaluate', 'multiply', '0.55',
               p('shadow_alpha.png'))
        magick('-size', f'{width}x{HEIGHT}', 'xc:black', p('shadow_alpha.png'), '-alpha', 'off',
               '-compose', 'CopyOpacity', '-composite', p('shadow.png'))
        magick('-size', f'{width}x{HEIGHT}', 'xc:#0a0a0a', p('rim.png'), '-alpha', 'off',
               '-compose', 'CopyOpacity', '-composite', p('rim_layer.png'))
        magick(p('face_grey.png'), p('mask.png'), '-alpha', 'off', '-compose', 'CopyOpacity',
               '-composite', p('face.png'))
        # The knight: the original's left part.
        magick(source, '-crop', f'{KNIGHT_RIGHT}x{HEIGHT}+0+0', '+repage', '-background',
               'none', '-extent', f'{width}x{HEIGHT}', p('knight.png'))
        magick(p('knight.png'), p('shadow.png'), '-compose', 'over', '-composite',
               p('rim_layer.png'), '-compose', 'over', '-composite',
               p('face.png'), '-compose', 'over', '-composite', p('whole.png'))
        # As wide as the letters need, with the original's margin after them.
        right = subprocess.run(['magick', p('rim.png'), '-trim', '-format', '%[fx:page.x+w]',
                                'info:'], check=True, capture_output=True, text=True).stdout
        magick(p('whole.png'), '-crop', f'{int(float(right)) + RIGHT_MARGIN}x{HEIGHT}+0+0',
               '+repage', '-strip', out)
    print(f'{out}: "{text}" at {pointsize} pt')


if __name__ == '__main__':
    sys.exit(main())
