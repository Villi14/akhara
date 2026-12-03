#!/usr/bin/env python3
"""Draws Akhara's six pieces that Wikimedia Commons has no image for, in Commons' own
way of combining pieces: the base piece (Cburnett's knight, bishop or rook, or Commons'
archbishop / chancellor), made smaller and standing at the foot of the square, with the
wazir (+) or ferz (x) standing in front of it at the top centre (owner's choice,
2026-12-03; it replaced a small mark in the top-left corner).

  WN = knight + W     FN = knight + F
  BW = bishop + W     RF = rook + F
  BWN = archbishop + W     RFN = chancellor + F

Also writes flutter_svg-ready copies of Commons files that style through CSS classes
(flutter_svg ignores <style>): archbishop and amazon, the classes inlined as attributes,
the drawing unchanged. Composites are inlined the same way.

usage: compose_pieces.py SOURCE_DIR OUT_DIR
SOURCE_DIR holds the Commons files under their descriptive names (see
assets/pieces/README.md): knight_white.svg, wazir_black.svg, ...
"""
import re
import sys
import xml.etree.ElementTree as ET

SVG = 'http://www.w3.org/2000/svg'
ET.register_namespace('', SVG)
# Cburnett's bishop draws its cross in one path with the two bands at its foot; under
# a wazir's + it would read as a second +, so a composite leaves the cross out
# (owner's choice, 2026-12-03).
BISHOP_CROSS = ' M 22.5,15.5 L 22.5,20.5 M 20,18 L 25,18'
BASE_SIZE = 32.0   # of the 45 x 45 square, centred at the bottom
MARK_SIZE = 22.0   # centred at the top, drawn over the base

PIECES = {
    'wn': ('knight', 'wazir'),
    'fn': ('knight', 'ferz'),
    'bw': ('bishop', 'wazir'),
    'rf': ('rook', 'ferz'),
    'bwn': ('archbishop', 'wazir'),
    'rfn': ('chancellor', 'ferz'),
}


def drawing(path, prefix):
    """The root's drawable children, with ids and CSS classes prefixed; and the
    root's viewBox width."""
    root = ET.parse(path).getroot()
    box = root.get('viewBox')
    width = float(box.split()[2]) if box else float(re.sub('[a-z]+$', '', root.get('width', '45')))
    keep = []
    for child in root:
        tag = child.tag.split('}')[-1]
        if not child.tag.startswith('{' + SVG + '}') or tag in ('metadata', 'title', 'desc'):
            continue
        keep.append(child)
    # Commons' black wazir and ferz carry an Inkscape bitmap outside their page; a
    # page of its own hides it, a composite would not.
    for parent in [e for c in keep for e in c.iter()]:
        for child in list(parent):
            if child.tag.split('}')[-1] == 'image':
                parent.remove(child)
    for el in [e for c in keep for e in c.iter()]:
        if el.get('id'):
            el.set('id', prefix + el.get('id'))
        if el.get('class'):
            el.set('class', ' '.join(prefix + c for c in el.get('class').split()))
        for key, value in list(el.attrib.items()):
            if 'url(#' in value:
                el.set(key, value.replace('url(#', 'url(#' + prefix))
            if key.endswith('href') and value.startswith('#'):
                el.set(key, '#' + prefix + value[1:])
        # drop editor attributes (sodipodi, inkscape)
        for key in [k for k in el.attrib if k.startswith('{') and not k.startswith('{http://www.w3.org/')]:
            del el.attrib[key]
        if el.tag.split('}')[-1] == 'style' and el.text:
            el.text = re.sub(r'\.([A-Za-z_][\w-]*)', lambda m: '.' + prefix + m.group(1), el.text)
            el.text = el.text.replace('url(#', 'url(#' + prefix)
    return keep, width


# Commons pieces copied with their CSS inlined
INLINED = ('archbishop', 'amazon')


def inline_styles(root):
    """Applies `.class { prop: value }` rules of <style> elements as presentation
    attributes (a class rule beats an attribute, so it overrides; an element's own
    style="" still wins), then drops the <style> elements and class attributes."""
    rules = {}
    for parent in list(root.iter()):
        for child in list(parent):
            if child.tag.split('}')[-1] != 'style':
                continue
            for selector, body in re.findall(r'([^{}]+)\{([^}]*)\}', child.text or ''):
                selector = selector.strip()
                if not re.fullmatch(r'\.[\w-]+', selector):
                    raise ValueError('unsupported CSS selector ' + selector)
                decls = [d.split(':', 1) for d in body.split(';') if ':' in d]
                rules[selector[1:]] = [(k.strip(), v.strip()) for k, v in decls]
            parent.remove(child)
    for el in root.iter():
        for cls in (el.attrib.pop('class', '') or '').split():
            for key, value in rules.get(cls, []):
                el.set(key, value)
    return root


def compose(base_path, mark_path):
    out = ET.Element('{%s}svg' % SVG, {'width': '45', 'height': '45', 'viewBox': '0 0 45 45'})
    for path, prefix, size, top in ((base_path, 'b-', BASE_SIZE, 45 - BASE_SIZE),
                                    (mark_path, 'm-', MARK_SIZE, 0)):
        elements, width = drawing(path, prefix)
        for el in [e for c in elements for e in c.iter()]:
            if BISHOP_CROSS in el.get('d', ''):
                el.set('d', el.get('d').replace(BISHOP_CROSS, ''))
        ET.SubElement(out, '{%s}g' % SVG, {'transform': 'translate(%g %g) scale(%g)' % (
            (45 - size) / 2, top, size / width)}).extend(elements)
    return inline_styles(out)


def main(source, target):
    for name in INLINED:
        for colour in ('white', 'black'):
            root, _ = drawing('%s/%s_%s.svg' % (source, name, colour), '')
            svg = ET.Element('{%s}svg' % SVG, {'width': '45', 'height': '45', 'viewBox': '0 0 45 45'})
            svg.extend(root)
            inline_styles(svg)
            ET.indent(svg)
            ET.ElementTree(svg).write('%s/%s_%s.svg' % (target, name, colour), xml_declaration=True, encoding='utf-8')
    for name, (base, mark) in PIECES.items():
        for colour in ('white', 'black'):
            svg = compose('%s/%s_%s.svg' % (source, base, colour), '%s/%s_%s.svg' % (source, mark, colour))
            ET.indent(svg)
            ET.ElementTree(svg).write('%s/%s_%s.svg' % (target, name, colour), xml_declaration=True, encoding='utf-8')


if __name__ == '__main__':
    main(*sys.argv[1:3])
