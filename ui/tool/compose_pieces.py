#!/usr/bin/env python3
"""Draws the nine pieces only Akhara has, in the style of each piece set of
maharajah_shared_ui (Classic, Classic Gradient, Noto, Noto Gradient):

  W = wazir (a disc with +)     F = ferz (a disc with x)
  WFN = centaur: the king behind the knight, as the sets' amazon is the queen
        behind the knight
  WN = knight + W     FN = knight + F     BW = bishop + W     RF = rook + F
  BWN = archbishop + W     RFN = chancellor + F

A combined piece is the set's own piece, made smaller and standing at the foot of the
square, with the wazir's or ferz's disc behind it at the top centre (owner's choice,
2026-12-19; it stood in front before). The wazir and ferz are drawn here, with the set's lines and fills. Every
image is 72 x 72 and fills its square, as the sets' own pieces do.

usage (from ui/): compose_pieces.py SETS_DIR [OUT_DIR]
SETS_DIR is assets/images/pieces of a maharajah_shared_ui checkout; OUT_DIR is
assets/pieces by default.
"""
import os
import re
import sys
import xml.etree.ElementTree as ET

SVG = 'http://www.w3.org/2000/svg'
ET.register_namespace('', SVG)

SETS = ('classic', 'classic_gradient', 'noto', 'noto_gradient')
COMBINED = {
    'wn': ('knight', 'wazir'),
    'fn': ('knight', 'ferz'),
    'bw': ('bishop', 'wazir'),
    'rf': ('rook', 'ferz'),
    'bwn': ('archbishop', 'wazir'),
    'rfn': ('chancellor', 'ferz'),
}
BASE_SCALE = 0.68
MARK_SCALE = 0.50
LINE = 1.5        # the sets' line at full size
SMALL_LINE = 1.1  # and in their own combined pieces (amazon)


def tag(el):
    return el.tag.split('}')[-1]


def subpaths(d):
    return re.findall(r'M[^M]*', d)


def is_cross(sub):
    """Whether a Noto bishop's subpath is (an edge of) the cross on its body."""
    n = [float(v) for v in re.findall(r'-?\d+\.?\d*', sub)]
    if re.search('[HV]', sub):
        return False
    xs, ys = n[0::2], n[1::2]
    return min(xs) > 26 and max(xs) < 46 and min(ys) > 14 and max(ys) < 43


def drawing(path, prefix, cross=True):
    """The set's piece as elements with ids of their own. [cross]: False leaves out the
    bishop's cross, which under a wazir's + would read as a second one."""
    root = ET.parse(path).getroot()
    if not cross:
        removed = 0
        for parent in list(root.iter()):
            for el in list(parent):
                d = el.get('d')
                if not d:
                    continue
                # Classic: the two short lines at the middle of the body
                if re.match(r'M(35\.6699 22\.01\d+V32|30\.4169 27\.2651H40)', d):
                    parent.remove(el)
                    removed += 1
                    continue
                keep = [s for s in subpaths(d) if not is_cross(s)]
                if len(keep) < len(subpaths(d)):
                    removed += 1
                    el.set('d', ''.join(keep))
        if not removed:
            raise ValueError('no cross found in ' + path)
    ids = {el.get('id') for el in root.iter() if el.get('id')}
    for parent in list(root.iter()):
        for el in list(parent):
            if tag(el) == 'clipPath':  # only the image's own square
                parent.remove(el)
    for el in root.iter():
        el.attrib.pop('clip-path', None)
        if el.get('id'):
            el.set('id', prefix + el.get('id'))
        for key, value in list(el.attrib.items()):
            for i in ids:
                if value == 'url(#%s)' % i:
                    el.set(key, 'url(#%s%s)' % (prefix, i))
    return list(root)


def el(name, **attrs):
    return ET.Element('{%s}%s' % (SVG, name), {k.replace('_', '-'): str(v) for k, v in attrs.items()})


def placed(elements, scale, left, top):
    g = el('g', transform='translate(%g %g) scale(%g)' % (left, top, scale))
    g.extend(elements)
    return g


def gradient(name, white, top, bottom):
    g = el('linearGradient', id=name, x1=36, y1=top, x2=36, y2=bottom, gradientUnits='userSpaceOnUse')
    a, b = ('white', '#999999') if white else (('#666666', 'black') if 'classic' in name else ('#5E5E5E', 'black'))
    g.append(el('stop', stop_color=a))
    g.append(el('stop', offset=1, stop_color=b))
    return g


DISC = 'M36 1C50.9 1 62 12.1 62 27C62 41.9 50.9 53 36 53C21.1 53 10 41.9 10 27C10 12.1 21.1 1 36 1Z'
FOOT = 'M6 71C11 58 22 49.5 36 49.5C50 49.5 61 58 66 71Z'
FOOT_LINE = 'M20.5 56.4C30 61.2 42 61.2 51.5 56.4'


def disc_piece(style, white, kind, prefix, scale=1.0):
    """The wazir or ferz at full size; its lines are drawn for showing at [scale]. Below
    1 it stands behind a piece: the disc alone, its sign in the part that stays in view."""
    small = scale < 1
    line = (SMALL_LINE if small else LINE) / scale
    noto = style.startswith('noto')
    out = []
    fills = {}
    if style.endswith('gradient'):
        defs = el('defs')
        for part, top, bottom in (('disc', 1, 53), ('foot', 49.5, 71)):
            if small and part == 'foot':
                continue
            name = '%s%s-%s' % (prefix, style.replace('_', '-'), part)
            defs.append(gradient(name, white, top, bottom))
            fills[part] = 'url(#%s)' % name
        out.append(defs)
    else:
        fills = dict.fromkeys(('disc', 'foot'), 'white' if white else 'black')
    if white or not noto:
        edge = 'black'
    else:  # Noto's black pieces have a light edge
        edge = '#C4C4C4' if style.endswith('gradient') else '#9A9A9A'
    for part, d in ((('disc', DISC),) if small else (('foot', FOOT), ('disc', DISC))):
        out.append(el('path', d=d, fill=fills[part], stroke=edge, stroke_width='%g' % line, stroke_linejoin='round'))
    detail = 'black' if white else 'white'
    if not white and not small:  # the light line the sets' black pieces have where two parts meet
        out.append(el('path', d=FOOT_LINE, stroke='white', stroke_width='%g' % line, stroke_linecap='round'))
    arm = 12
    y = 23 if small else 27
    c = arm * 0.7071
    d = ('M36 %g V%g M%g %g H%g' % (y - arm, y + arm, 36 - arm, y, 36 + arm) if kind == 'wazir' else
         'M%g %g L%g %g M%g %g L%g %g' % (36 - c, y - c, 36 + c, y + c, 36 - c, y + c, 36 + c, y - c))
    out.append(el('path', d=d, stroke=detail, stroke_width='%g' % (3 if not small else 2.2 / scale),
                  stroke_linecap='butt' if noto else 'round'))
    return out


def write(path, children):
    svg = el('svg', width=72, height=72, viewBox='0 0 72 72', fill='none')
    svg.extend(children)
    ET.indent(svg)
    ET.ElementTree(svg).write(path, encoding='utf-8')


def foot(scale, centre=36.0):
    """Where a piece of [scale] stands: its middle at the square's, its foot at 71."""
    return 36 - centre * scale, 71 - 71 * scale


def main(sets, out='assets/pieces'):
    for style in SETS:
        os.makedirs(os.path.join(out, style), exist_ok=True)
        for colour in ('white', 'black'):
            white = colour == 'white'
            source = lambda piece: '%s/%s/%s_%s.svg' % (sets, style, piece, colour)
            target = lambda piece: '%s/%s/%s_%s.svg' % (out, style, piece, colour)
            for kind in ('wazir', 'ferz'):
                write(target(kind), disc_piece(style, white, kind, ''))
            write(target('centaur'), [
                placed(drawing(source('king'), 'k-'), 0.76, 36 - 36 * 0.76, 0.3),
                placed(drawing(source('knight'), 'n-'), 0.68, *foot(0.68, 38)),
            ])
            for name, (base, mark) in COMBINED.items():
                write(target(name), [
                    placed(disc_piece(style, white, mark, 'm-', MARK_SCALE), MARK_SCALE, 36 - 36 * MARK_SCALE, 0.5),
                    placed(drawing(source(base), 'b-', cross=base != 'bishop'), BASE_SCALE, *foot(BASE_SCALE)),
                ])


if __name__ == '__main__':
    main(*sys.argv[1:3])
