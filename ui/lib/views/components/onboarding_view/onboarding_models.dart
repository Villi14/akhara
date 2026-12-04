import 'package:cupertino_ui/cupertino_ui.dart';

class OnboardingSectionData {
  final String title;
  final List<String> bullets;

  /// per bullet, a command shown in bold before its text (a reference list)
  final List<String>? leads;

  /// per bullet, whether Akhara uses it: a filled dot, else a hollow one
  final List<bool>? used;

  const OnboardingSectionData({
    required this.title,
    required this.bullets,
    this.leads,
    this.used,
  });
}

class OnboardingPageData {
  final String navLabel;
  final String title;
  final String description;
  final String? imagePath;
  final Widget? customContent;
  final Widget? hero;
  final bool overviewSplit;
  final bool fullWidthSections;
  final List<OnboardingSectionData> sections;

  const OnboardingPageData({
    required this.navLabel,
    required this.title,
    required this.description,
    required this.sections,
    this.imagePath,
    this.customContent,
    this.hero,
    this.overviewSplit = false,
    this.fullWidthSections = false,
  });
}
