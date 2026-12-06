import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/logic/script_metrics.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';

import 'onboarding_models.dart';
import 'onboarding_widgets.dart';

class TabBarStrip extends StatelessWidget {
  final List<String> labels;
  final int currentIndex;
  final ValueChanged<int> onSelected;
  final AppTheme theme;

  const TabBarStrip({
    super.key,
    required this.labels,
    required this.currentIndex,
    required this.onSelected,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppConstants.sectionGapS,
      runSpacing: AppConstants.sectionGapS,
      children: [
        for (var i = 0; i < labels.length; i++)
          TabPill(
            label: labels[i],
            selected: i == currentIndex,
            onPressed: () => onSelected(i),
            theme: theme,
          ),
      ],
    );
  }
}

class TabPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onPressed;
  final AppTheme theme;

  const TabPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onPressed,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      onPressed: onPressed,
      // A stadium: 20 is past half the pill's height.
      child: OnboardingChoiceFace(
        selected: selected,
        radius: 20,
        // The flat pill's 14 x 10 and its 1 px border.
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
        child: Text(
          label,
          style: TextStyle(
            color: OnboardingChoiceFace.labelColor(context, selected: selected),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class SideNavButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onPressed;
  final AppTheme theme;

  const SideNavButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onPressed,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      onPressed: onPressed,
      child: SizedBox(
        width: double.infinity,
        child: OnboardingChoiceFace(
          selected: selected,
          radius: 16,
          padding: const EdgeInsets.all(14),
          child: Text(
            label,
            // The column is a fixed 196 wide: a full-screen window's text
            // scale broke words like "Розстановка" in two.
            textScaler: MediaQuery.textScalerOf(context)
                .clamp(maxScaleFactor: 1.1),
            style: TextStyle(
              color: OnboardingChoiceFace.labelColor(
                context,
                selected: selected,
              ),
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class DocPageContent extends StatelessWidget {
  final OnboardingPageData data;
  final AppTheme theme;
  final bool desktop;
  final bool compact;
  final bool showHeader;

  const DocPageContent({
    super.key,
    required this.data,
    required this.theme,
    required this.desktop,
    this.compact = false,
    this.showHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    final useOverviewSplit = data.overviewSplit && !compact;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (data.imagePath != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              data.imagePath!,
              fit: BoxFit.fitWidth,
              width: double.infinity,
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapM),
        ],
        if (!useOverviewSplit)
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: desktop ? 160 : 180),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showHeader) ...[
                  Text(
                    data.title,
                    style: TextStyle(
                      color: theme.foreground,
                      fontSize: desktop ? 30 : (compact ? 20 : 24),
                      fontWeight: FontWeight.w700,
                      height: displayLineHeight(context, 1.05),
                    ),
                  ),
                  const SizedBox(height: AppConstants.sectionGapS),
                ],
                IntroBlock(
                  description: data.description,
                  hero: data.hero,
                  theme: theme,
                  desktop: desktop,
                ),
              ],
            ),
          )
        else if (showHeader) ...[
          Text(
            data.title,
            style: TextStyle(
              color: theme.foreground,
              fontSize: desktop ? 30 : (compact ? 20 : 24),
              fontWeight: FontWeight.w700,
              height: displayLineHeight(context, 1.05),
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapS),
        ],
        if (!useOverviewSplit) const SizedBox(height: AppConstants.sectionGapM),
        if (data.customContent != null) ...[
          data.customContent!,
          const SizedBox(height: AppConstants.sectionGapM),
        ],
        if (useOverviewSplit)
          LayoutBuilder(
            builder: (context, constraints) {
              final split = constraints.maxWidth >= 760;
              if (!split) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IntroBlock(
                      description: data.description,
                      hero: data.hero,
                      theme: theme,
                      desktop: desktop,
                    ),
                    if (data.sections.isNotEmpty) ...[
                      const SizedBox(height: AppConstants.sectionGapL),
                      InfoPanel(
                        title: data.sections.first.title,
                        bullets: data.sections.first.bullets,
                        theme: theme,
                      ),
                    ],
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: IntroBlock(
                      description: data.description,
                      hero: data.hero,
                      theme: theme,
                      desktop: desktop,
                    ),
                  ),
                  const SizedBox(width: AppConstants.sectionGapM),
                  Expanded(
                    child: InfoPanel(
                      title: data.sections.first.title,
                      bullets: data.sections.first.bullets,
                      theme: theme,
                    ),
                  ),
                ],
              );
            },
          ),
        if (!useOverviewSplit || data.sections.length > 1) ...[
          const SizedBox(height: AppConstants.sectionGapL),
          LayoutBuilder(
            builder: (context, constraints) {
              final twoColumns = desktop || constraints.maxWidth >= 760;
              final panelWidth = data.fullWidthSections
                  ? constraints.maxWidth
                  : twoColumns
                  ? (constraints.maxWidth - AppConstants.sectionGapM) / 2
                  : constraints.maxWidth;
              final sectionsToRender = useOverviewSplit
                  ? data.sections.skip(1).toList()
                  : data.sections;
              return Wrap(
                spacing: AppConstants.sectionGapM,
                runSpacing: AppConstants.sectionGapM,
                children: [
                  for (final section in sectionsToRender)
                    SizedBox(
                      width: panelWidth,
                      child: InfoPanel(
                        title: section.title,
                        bullets: section.bullets,
                        leads: section.leads,
                        used: section.used,
                        theme: theme,
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}

class IntroBlock extends StatelessWidget {
  final String description;
  final Widget? hero;
  final AppTheme theme;
  final bool desktop;

  const IntroBlock({
    super.key,
    required this.description,
    required this.hero,
    required this.theme,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          description,
          style: TextStyle(
            color: theme.mutedText,
            fontSize: desktop ? 16 : 14,
            height: 1.35,
          ),
        ),
        if (hero != null) ...[
          const SizedBox(height: AppConstants.sectionGapM),
          hero!,
        ],
      ],
    );
  }
}

class InfoPanel extends StatelessWidget {
  final String title;
  final List<String> bullets;
  final List<String>? leads;
  final List<bool>? used;
  final AppTheme theme;

  const InfoPanel({
    super.key,
    required this.title,
    required this.bullets,
    this.leads,
    this.used,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.chipBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: theme.foreground,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppConstants.sectionGapM),
          for (var i = 0; i < bullets.length; i++) ...[
            OnboardingPoint(
              text: bullets[i],
              theme: theme,
              lead: leads?[i],
              hollow: used != null && !used![i],
            ),
            if (i != bullets.length - 1)
              const SizedBox(height: AppConstants.sectionGapS),
          ],
        ],
      ),
    );
  }
}
