// A check the visual tests and the live tests share: no text on the screen is cut.

import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/widgets.dart' show RichText;
import 'package:flutter_test/flutter_test.dart';

/// No text on the screen is cut: none ends in an ellipsis or runs past its box (a
/// button's label at a large window's text size, a long word in a narrow column).
void expectNoClippedText(WidgetTester tester) {
  final clipped = <String>[];
  for (final element in find.byType(RichText).evaluate()) {
    final paragraph = element.renderObject! as RenderParagraph;
    if (!paragraph.attached || !paragraph.hasSize) continue;
    final oneLine = !paragraph.softWrap || paragraph.maxLines == 1;
    final runsPast = oneLine && paragraph.getMaxIntrinsicWidth(double.infinity) > paragraph.size.width + 0.5;
    if (paragraph.didExceedMaxLines || runsPast) clipped.add('"${paragraph.text.toPlainText()}"');
  }
  expect(clipped, isEmpty, reason: 'text cut off');
}
