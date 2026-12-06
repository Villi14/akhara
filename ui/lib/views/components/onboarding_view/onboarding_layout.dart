import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:maharajah_shared_ui/logic/platform_support.dart';
import 'package:maharajah_shared_ui/views/components/onboarding_view/onboarding_board.dart';

const double onboardingDiagramWideBreakpoint = 500;

bool isOnboardingWideLayout(BoxConstraints constraints) =>
    constraints.maxWidth > onboardingDiagramWideBreakpoint;

double onboardingDesktopCappedWidth(
  BoxConstraints constraints, {
  double maxWidth = onboardingDiagramDesktopMaxWidth,
}) {
  if (!isOnboardingWideLayout(constraints) || !isDesktopPlatform()) {
    return constraints.maxWidth;
  }
  return math.min(maxWidth, constraints.maxWidth);
}

Widget onboardingDesktopWidthLimit({
  required BoxConstraints constraints,
  required Widget child,
  double maxWidth = onboardingDiagramDesktopMaxWidth,
  Alignment alignment = Alignment.centerLeft,
}) {
  if (!isOnboardingWideLayout(constraints) || !isDesktopPlatform()) {
    return child;
  }

  final width = math.min(maxWidth, constraints.maxWidth);
  return Align(
    alignment: alignment,
    child: SizedBox(width: width, child: child),
  );
}
