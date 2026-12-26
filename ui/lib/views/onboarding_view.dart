// Maharajah_ui's OnboardingView ("Learn Maharajah") as Akhara's docs: the
// same three layouts (phone carousel, tablet tabs, desktop side navigation),
// first-run rules and widgets; the pages tell about Akhara instead.

import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/logic/platform_support.dart';
import 'package:maharajah_shared_ui/logic/script_metrics.dart';
import 'package:maharajah_shared_ui/model/app_colors.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/app_theme_of.dart';
import 'package:maharajah_shared_ui/views/components/shared/background_glows.dart';
import 'package:maharajah_shared_ui/views/components/shared/compact_layout.dart';
import 'package:maharajah_shared_ui/views/components/shared/game_style.dart';
import 'package:maharajah_shared_ui/views/components/shared/screen_header.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../model/app_model.dart';
import 'components/onboarding_view/move_diagram.dart';
import 'components/onboarding_view/onboarding_layout_components.dart';
import 'components/onboarding_view/onboarding_models.dart';
import 'components/onboarding_view/onboarding_widgets.dart';
import 'components/onboarding_view/protocol_reference.dart';
import 'components/onboarding_view/terms_reference.dart';
import 'main_menu_view.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({
    super.key,
    this.autoAdvance = false,
    this.autoAdvanceInterval = const Duration(seconds: 8),
    this.autoAdvancePageIndexes,
    this.autoAdvancePageDurations,
  });

  /// Used by the screen-recording tool to present every onboarding chapter
  /// without Accessibility-driven clicks or any overlay outside the app UI.
  final bool autoAdvance;
  final Duration autoAdvanceInterval;
  final List<int>? autoAdvancePageIndexes;
  final List<Duration>? autoAdvancePageDurations;

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late final PageController _pageController;
  Timer? _autoAdvanceTimer;
  final Set<int> _visitedPageIndexes = {0};
  int _pageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    if (widget.autoAdvance) {
      final firstPage = widget.autoAdvancePageIndexes?.firstOrNull;
      if (firstPage != null) {
        _pageIndex = firstPage;
        _visitedPageIndexes
          ..clear()
          ..add(firstPage);
      }
      WidgetsBinding.instance.addPostFrameCallback((_) => _startAutoAdvance());
    }
  }

  @override
  void dispose() {
    _autoAdvanceTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoAdvance() {
    final pageCount = _buildPageData(
      context,
      context.read<AppModel>().theme,
      useWideLayout(context),
    ).length;
    final pageIndexes =
        widget.autoAdvancePageIndexes ??
        List<int>.generate(pageCount, (i) => i);
    var sequenceIndex = pageIndexes.indexOf(_pageIndex);
    final durations = widget.autoAdvancePageDurations;
    void scheduleNextPage() {
      if (!mounted || sequenceIndex >= pageIndexes.length - 1) return;
      final delay = durations != null && sequenceIndex < durations.length
          ? durations[sequenceIndex]
          : widget.autoAdvanceInterval;
      _autoAdvanceTimer = Timer(delay, () {
        if (!mounted) return;
        sequenceIndex++;
        _goToPage(pageIndexes[sequenceIndex]);
        scheduleNextPage();
      });
    }

    scheduleNextPage();
  }

  void _goToPage(int index) {
    if (_pageIndex == index && _visitedPageIndexes.contains(index)) return;
    setState(() {
      _pageIndex = index;
      _visitedPageIndexes.add(index);
    });
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _markPageVisited(int index) {
    if (_pageIndex == index && _visitedPageIndexes.contains(index)) return;
    setState(() {
      _pageIndex = index;
      _visitedPageIndexes.add(index);
    });
  }

  void _finish() {
    final appModel = context.read<AppModel>();
    final isFirstRun = !appModel.hasSeenOnboarding;
    if (isFirstRun) {
      // The app's home turns from the docs to the main menu (main.dart).
      appModel.setHasSeenOnboarding(true);
    } else {
      Navigator.of(context).pop();
    }
  }

  void _skipForNow() {
    Navigator.of(
      context,
    ).pushReplacement(CupertinoPageRoute(builder: (_) => const MainMenuView()));
  }

  @override
  Widget build(BuildContext context) {
    return Selector<AppModel, AppTheme>(
      selector: (_, model) => model.theme,
      builder: (context, theme, child) {
        final appModel = context.read<AppModel>();
        final isFirstRun = !appModel.hasSeenOnboarding;
        final l10n = AppLocalizations.of(context)!;
        final desktopLayout = useWideLayout(context);
        final phoneLayout = isPhoneViewport(context) && !desktopLayout;
        final horizontalPadding = desktopLayout
            ? AppConstants.pagePadding
            : AppConstants.pageHorizontalPadding;
        final pages = _buildPageData(context, theme, desktopLayout);
        final tabs = [for (final page in pages) page.navLabel];
        final hasVisitedAllPages = _visitedPageIndexes.length >= pages.length;
        final showCompletionBackButton = !isFirstRun || hasVisitedAllPages;
        final showSkipButton = isFirstRun && !hasVisitedAllPages;

        return PopScope(
          canPop: !isFirstRun,
          child: Stack(
            children: [
              Positioned.fill(child: BackgroundGlows(theme: theme)),
              SafeArea(
                bottom: true,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    desktopLayout
                        ? AppConstants.screenTopPaddingDesktop
                        : AppConstants.screenTopPaddingMobile,
                    horizontalPadding,
                    phoneLayout ? 0 : AppConstants.pagePadding,
                  ),
                  child: LayoutBuilder(
                    builder: (context, _) {
                      if (phoneLayout) {
                        return _PhoneCarouselView(
                          pages: pages,
                          theme: theme,
                          currentIndex: _pageIndex,
                          autoScrollPageContent: widget.autoAdvance,
                          onFinish: _finish,
                          onSkip: _skipForNow,
                          showBackButton: showCompletionBackButton,
                          showSkipButton: showSkipButton,
                          onPageChanged: _markPageVisited,
                        );
                      }

                      if (desktopLayout) {
                        return _WideDocView(
                          title: l10n.learnAkhara,
                          currentIndex: _pageIndex,
                          onFinish: _finish,
                          onSelected: _goToPage,
                          labels: tabs,
                          page: pages[_pageIndex],
                          theme: theme,
                          showBackButton: showCompletionBackButton,
                          showSkipButton: showSkipButton,
                          onSkip: _skipForNow,
                        );
                      }

                      return _TabletDocView(
                        title: l10n.learnAkhara,
                        labels: tabs,
                        currentIndex: _pageIndex,
                        onFinish: _finish,
                        onSelected: _goToPage,
                        pageController: _pageController,
                        pages: pages,
                        theme: theme,
                        showBackButton: showCompletionBackButton,
                        showSkipButton: showSkipButton,
                        onSkip: _skipForNow,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<OnboardingPageData> _buildPageData(
    BuildContext context,
    AppTheme theme,
    bool desktop,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return [
      OnboardingPageData(
        navLabel: l10n.onboardingTabOverview,
        title: l10n.guideOverviewTitle,
        description: l10n.guideOverviewBody,
        hero: _HeroPanel(theme: theme, desktop: desktop),
        overviewSplit: true,
        sections: [
          OnboardingSectionData(
            title: l10n.onboardingOverviewHighlightsTitle,
            bullets: [
              l10n.guideHighlightOne,
              l10n.guideHighlightTwo,
              l10n.guideHighlightThree,
            ],
          ),
        ],
      ),
      OnboardingPageData(
        navLabel: l10n.onboardingTabPieces,
        title: l10n.guidePiecesTitle,
        description: l10n.guidePiecesBody,
        customContent: MoveDiagram(theme: theme),
        fullWidthSections: true,
        sections: [
          OnboardingSectionData(
            title: l10n.rulesAtAGlance,
            bullets: [
              l10n.guideRuleOne,
              l10n.guideRuleTwo,
              l10n.guideRuleThree,
            ],
          ),
        ],
      ),
      OnboardingPageData(
        navLabel: l10n.engines,
        title: l10n.guideEnginesTitle,
        description: l10n.guideEnginesBody,
        fullWidthSections: true,
        sections: [
          OnboardingSectionData(
            title: l10n.guideEnginesStepsTitle,
            bullets: [
              l10n.guideEnginesStepOne,
              l10n.guideEnginesStepTwo,
              l10n.guideEnginesStepThree,
              l10n.guideEnginesStepFour,
            ],
          ),
        ],
      ),
      OnboardingPageData(
        navLabel: l10n.tournament,
        title: l10n.guideTournamentTitle,
        description: l10n.guideTournamentBody,
        fullWidthSections: true,
        sections: [
          OnboardingSectionData(
            title: l10n.guideTournamentEnginesTitle,
            bullets: [
              l10n.guideTournamentEnginesOne,
              l10n.guideTournamentEnginesTwo,
            ],
          ),
          OnboardingSectionData(
            title: l10n.gameSettings,
            bullets: [
              l10n.guideTournamentGamesGame,
              l10n.guideTournamentGamesOne,
              l10n.guideTournamentGamesTwo,
              l10n.guideTournamentGamesThree,
              l10n.guideTournamentGamesFour,
              l10n.guideTournamentGamesFive,
            ],
          ),
        ],
      ),
      OnboardingPageData(
        navLabel: l10n.liveGames,
        title: l10n.guideLiveTitle,
        description: l10n.guideLiveBody,
        fullWidthSections: true,
        sections: [
          OnboardingSectionData(
            title: l10n.guideLiveResultsTitle,
            bullets: [
              l10n.guideLiveResultsOne,
              l10n.guideLiveResultsTwo,
              l10n.guideLiveResultsThree,
              l10n.guideLiveResultsFour,
            ],
          ),
          OnboardingSectionData(
            title: l10n.guideLiveKeysTitle,
            bullets: [l10n.guideLiveKeysOne, l10n.guideLiveKeysTwo],
          ),
        ],
      ),
      OnboardingPageData(
        navLabel: l10n.onboardingTabProtocols,
        title: l10n.guideProtocolsTitle,
        description: l10n.guideProtocolsBody,
        fullWidthSections: true,
        sections: protocolReference(l10n),
      ),
      OnboardingPageData(
        navLabel: l10n.guideTermsTab,
        title: l10n.guideTermsTitle,
        description: l10n.guideTermsBody,
        fullWidthSections: true,
        sections: termsReference(l10n),
      ),
    ];
  }
}

class _SkipButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _SkipButton({required this.onPressed});

  // GameFace's own outline; a button under 40 px has a lip of 2.
  static const double _outline = 2.2;
  static const double _lip = 2;

  @override
  Widget build(BuildContext context) {
    // A game button like the header's (owner, 2026-10-20); the flat one's
    // 12 x 8 padding pays for the outline and the lip, so it keeps its size.
    final face = GamePalette.of(appThemeOf(context)).face;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      onPressed: onPressed,
      child: GameFace(
        face: face,
        outline: GamePalette.of(appThemeOf(context)).outline,
        radius: AppConstants.buttonRadius,
        lip: _lip,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            12 - _outline,
            8 - _outline,
            12 - _outline,
            8 - _outline - _lip,
          ),
          child: Text(
            AppLocalizations.of(context)!.skipOnboarding,
            style: TextStyle(
              color: GamePalette.labelOn(face),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _TabletDocView extends StatelessWidget {
  final String title;
  final List<String> labels;
  final int currentIndex;
  final VoidCallback onFinish;
  final VoidCallback onSkip;
  final ValueChanged<int> onSelected;
  final PageController pageController;
  final List<OnboardingPageData> pages;
  final AppTheme theme;
  final bool showBackButton;
  final bool showSkipButton;

  const _TabletDocView({
    required this.title,
    required this.labels,
    required this.currentIndex,
    required this.onFinish,
    required this.onSkip,
    required this.onSelected,
    required this.pageController,
    required this.pages,
    required this.theme,
    this.showBackButton = true,
    this.showSkipButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScreenHeader(
          title: title,
          onBack: onFinish,
          desktop: false,
          showBackButton: showBackButton,
          trailing: showSkipButton ? _SkipButton(onPressed: onSkip) : null,
        ),
        const SizedBox(height: AppConstants.screenHeaderContentGap),
        TabBarStrip(
          labels: labels,
          currentIndex: currentIndex,
          onSelected: onSelected,
          theme: theme,
        ),
        const SizedBox(height: AppConstants.sectionGapM),
        Expanded(
          child: PageView.builder(
            controller: pageController,
            // Each page is a card casting a deep shadow; clipping the pages
            // to the view would cut it off at the card's own edges.
            clipBehavior: Clip.none,
            itemCount: pages.length,
            onPageChanged: onSelected,
            itemBuilder: (context, index) =>
                _DocPage(data: pages[index], theme: theme, desktop: false),
          ),
        ),
      ],
    );
  }
}

class _WideDocView extends StatelessWidget {
  final String title;
  final int currentIndex;
  final VoidCallback onFinish;
  final VoidCallback onSkip;
  final ValueChanged<int> onSelected;
  final List<String> labels;
  final OnboardingPageData page;
  final AppTheme theme;
  final bool showBackButton;
  final bool showSkipButton;

  const _WideDocView({
    required this.title,
    required this.currentIndex,
    required this.onFinish,
    required this.onSkip,
    required this.onSelected,
    required this.labels,
    required this.page,
    required this.theme,
    this.showBackButton = true,
    this.showSkipButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScreenHeader(
          title: title,
          onBack: onFinish,
          desktop: true,
          showBackButton: showBackButton,
          showDocs: false,
          trailing: showSkipButton ? _SkipButton(onPressed: onSkip) : null,
        ),
        const SizedBox(height: AppConstants.screenHeaderContentGap),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 196,
                child: OnboardingCard(
                  theme: theme,
                  padding: _scrollCardPadding,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: _scrollSideRoom,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.onboardingSectionsLabel,
                          style: TextStyle(
                            color: theme.mutedText,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: AppConstants.sectionGapM),
                        for (var i = 0; i < labels.length; i++) ...[
                          SideNavButton(
                            key: ValueKey('onboarding-side-nav-$i'),
                            label: labels[i],
                            selected: i == currentIndex,
                            onPressed: () => onSelected(i),
                            theme: theme,
                          ),
                          if (i != labels.length - 1)
                            const SizedBox(height: AppConstants.sectionGapS),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppConstants.sectionGapL),
              Expanded(
                child: _DocPage(data: page, theme: theme, desktop: true),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PhoneCarouselView extends StatefulWidget {
  final List<OnboardingPageData> pages;
  final AppTheme theme;
  final int currentIndex;
  final bool autoScrollPageContent;
  final VoidCallback onFinish;
  final VoidCallback onSkip;
  final bool showBackButton;
  final bool showSkipButton;
  final ValueChanged<int>? onPageChanged;

  const _PhoneCarouselView({
    required this.pages,
    required this.theme,
    required this.currentIndex,
    this.autoScrollPageContent = false,
    required this.onFinish,
    required this.onSkip,
    this.showBackButton = true,
    this.showSkipButton = false,
    this.onPageChanged,
  });

  @override
  State<_PhoneCarouselView> createState() => _PhoneCarouselViewState();
}

class _PhoneCarouselViewState extends State<_PhoneCarouselView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late final PageController _pageController;
  late ScrollPhysics _pageSwipePhysics;
  late List<ScrollController> _scrollControllers;
  Timer? _autoScrollTimer;
  var _pageSwipePhysicsReady = false;

  @override
  void initState() {
    super.initState();
    _tabController = _createTabController(widget.pages.length);
    _pageController = PageController();
    _scrollControllers = _createScrollControllers(widget.pages.length);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scheduleAutoScroll(0));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_pageSwipePhysicsReady) return;
    _pageSwipePhysics = _LightPageScrollPhysics(
      parent: Theme.of(context).platform == TargetPlatform.iOS
          ? const BouncingScrollPhysics()
          : const ClampingScrollPhysics(),
    );
    _pageSwipePhysicsReady = true;
  }

  TabController _createTabController(int length) {
    final controller = TabController(length: length, vsync: this);
    controller.addListener(() {
      if (controller.indexIsChanging) {
        _goToPage(controller.index);
      }
    });
    return controller;
  }

  @override
  void didUpdateWidget(covariant _PhoneCarouselView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _goToPage(widget.currentIndex);
    }
    if (oldWidget.pages.length == widget.pages.length) {
      return;
    }
    final index = _tabController.index.clamp(0, widget.pages.length - 1);
    _tabController.dispose();
    _tabController = _createTabController(widget.pages.length)..index = index;
    for (final controller in _scrollControllers) {
      controller.dispose();
    }
    _scrollControllers = _createScrollControllers(widget.pages.length);
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _tabController.dispose();
    _pageController.dispose();
    for (final controller in _scrollControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  List<ScrollController> _createScrollControllers(int count) {
    return List<ScrollController>.generate(count, (_) => ScrollController());
  }

  void _scrollPageToTop(int index) {
    if (index < 0 || index >= _scrollControllers.length) {
      return;
    }
    final controller = _scrollControllers[index];
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !controller.hasClients) {
        return;
      }
      controller.jumpTo(0);
      _scheduleAutoScroll(index);
    });
  }

  void _scheduleAutoScroll(int index) {
    _autoScrollTimer?.cancel();
    if (!widget.autoScrollPageContent ||
        index < 0 ||
        index >= _scrollControllers.length) {
      return;
    }
    _autoScrollTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      final controller = _scrollControllers[index];
      if (!controller.hasClients) return;
      final target = controller.position.maxScrollExtent.clamp(0.0, 230.0);
      controller.animateTo(
        target,
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  int get _visiblePageIndex {
    if (!_pageController.hasClients) return _tabController.index;
    return _pageController.page?.round() ?? _tabController.index;
  }

  void _onPageChanged(int index) {
    if (index == _tabController.index) return;
    _tabController.index = index;
    _scrollPageToTop(index);
    widget.onPageChanged?.call(index);
  }

  void _goToPage(int index) {
    if (index < 0 || index >= widget.pages.length) return;
    if (index == _visiblePageIndex) return;
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 250),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        ScreenHeader(
          title: l10n.learnAkhara,
          onBack: widget.onFinish,
          desktop: false,
          showBackButton: widget.showBackButton,
          trailing: widget.showSkipButton
              ? _SkipButton(onPressed: widget.onSkip)
              : null,
        ),
        const SizedBox(height: AppConstants.sectionGapS),
        SizedBox(
          height: 44,
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            indicatorColor: widget.theme.accent,
            labelColor: widget.theme.foreground,
            unselectedLabelColor: widget.theme.mutedText,
            dividerColor: AppColors.transparent,
            tabAlignment: TabAlignment.start,
            padding: EdgeInsets.zero,
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              fontFamily: 'Montserrat',
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              fontFamily: 'Montserrat',
            ),
            tabs: [
              for (var i = 0; i < widget.pages.length; i++)
                Tab(
                  key: ValueKey('onboarding-phone-tab-$i'),
                  text: widget.pages[i].navLabel,
                ),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.sectionGapM),
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            // Each page is a card casting a deep shadow; clipping the pages
            // to the view would cut it off at the card's own edges.
            clipBehavior: Clip.none,
            onPageChanged: _onPageChanged,
            physics: _pageSwipePhysics,
            itemCount: widget.pages.length,
            itemBuilder: (context, i) {
              return _CarouselPage(
                index: i,
                data: widget.pages[i],
                theme: widget.theme,
                scrollController: _scrollControllers[i],
              );
            },
          ),
        ),
        const SizedBox(height: AppConstants.sectionGapM),
        _PageIndicator(
          count: widget.pages.length,
          controller: _tabController,
          onSelected: _goToPage,
          theme: widget.theme,
        ),
        const SizedBox(height: AppConstants.sectionGapM),
      ],
    );
  }
}

class _CarouselPage extends StatelessWidget {
  final int index;
  final OnboardingPageData data;
  final AppTheme theme;
  final ScrollController scrollController;

  const _CarouselPage({
    required this.index,
    required this.data,
    required this.theme,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: OnboardingCard(
        theme: theme,
        // The scroll view reaches 4 px into the card's side padding and pads
        // its content back by as much: the content stays put, and the game
        // buttons' shadows have room to fade instead of being cut.
        padding: _scrollCardPadding,
        child: SizedBox.expand(
          child: _AxisLockedVerticalScroll(
            key: ValueKey('onboarding-phone-scroll-$index'),
            controller: scrollController,
            child: Column(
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
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 180),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.title,
                        style: TextStyle(
                          color: theme.foreground,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          height: displayLineHeight(context, 1.1),
                        ),
                      ),
                      const SizedBox(height: AppConstants.sectionGapM),
                      Text(
                        data.description,
                        style: TextStyle(
                          color: theme.mutedText,
                          fontSize: 15,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.sectionGapM),
                if (data.hero != null) ...[
                  data.hero!,
                  const SizedBox(height: AppConstants.sectionGapM),
                ],
                if (data.customContent != null) data.customContent!,
                if (data.sections.isNotEmpty) ...[
                  const SizedBox(height: AppConstants.sectionGapL),
                  for (final section in data.sections) ...[
                    Text(
                      section.title,
                      style: TextStyle(
                        color: theme.foreground,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppConstants.sectionGapM),
                    for (var i = 0; i < section.bullets.length; i++) ...[
                      OnboardingPoint(
                        text: section.bullets[i],
                        theme: theme,
                        lead: section.leads?[i],
                        hollow: section.used != null && !section.used![i],
                      ),
                      const SizedBox(height: AppConstants.sectionGapS),
                    ],
                    const SizedBox(height: AppConstants.sectionGapM),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Room beside a page's (or the side nav's) scrolling content for its game
/// faces' shadows: the scroll view reaches this far into the card's side
/// padding and pads its content back by as much, so the content stays put.
const double _scrollSideRoom = 4;

/// [OnboardingCard]'s 18 with [_scrollSideRoom] handed to the scroll view.
const EdgeInsets _scrollCardPadding = EdgeInsets.symmetric(
  horizontal: 18 - _scrollSideRoom,
  vertical: 18,
);

class _AxisLockedVerticalScroll extends StatefulWidget {
  final ScrollController controller;
  final Widget child;

  const _AxisLockedVerticalScroll({
    super.key,
    required this.controller,
    required this.child,
  });

  @override
  State<_AxisLockedVerticalScroll> createState() =>
      _AxisLockedVerticalScrollState();
}

class _LightPageScrollPhysics extends PageScrollPhysics {
  const _LightPageScrollPhysics({super.parent});

  static const double _pageCommitBias = 0.40;
  static const double _slowDragSnapOffset = 0.40;

  @override
  _LightPageScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return _LightPageScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  double get minFlingVelocity => 35;

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    if ((velocity <= 0.0 && position.pixels <= position.minScrollExtent) ||
        (velocity >= 0.0 && position.pixels >= position.maxScrollExtent)) {
      return super.createBallisticSimulation(position, velocity);
    }
    final tolerance = toleranceFor(position);
    final target = _targetPixels(position, tolerance, velocity);
    if (target != position.pixels) {
      return ScrollSpringSimulation(
        spring,
        position.pixels,
        target,
        velocity,
        tolerance: tolerance,
      );
    }
    return null;
  }

  double _targetPixels(
    ScrollMetrics position,
    Tolerance tolerance,
    double velocity,
  ) {
    final pageWidth = position.viewportDimension;
    if (pageWidth == 0) return position.pixels;

    var page = position.pixels / pageWidth;
    if (velocity < -tolerance.velocity) {
      page -= _pageCommitBias;
    } else if (velocity > tolerance.velocity) {
      page += _pageCommitBias;
    } else {
      page = (page + _slowDragSnapOffset).roundToDouble();
    }
    return page.roundToDouble() * pageWidth;
  }
}

class _AxisLockedVerticalScrollState extends State<_AxisLockedVerticalScroll> {
  static const double _axisLockThreshold = 12.0;

  Axis? _lockedAxis;
  Offset _dragDelta = Offset.zero;

  void _resetLock() {
    _lockedAxis = null;
    _dragDelta = Offset.zero;
  }

  void _lockToAxis(Axis axis) {
    if (_lockedAxis == axis) return;
    setState(() => _lockedAxis = axis);
  }

  void _endPointer() {
    if (_lockedAxis == null) return;
    setState(_resetLock);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => setState(_resetLock),
      onPointerMove: (event) {
        if (_lockedAxis != null) return;
        _dragDelta += event.delta;
        if (_dragDelta.distance < _axisLockThreshold) return;
        _lockToAxis(
          _dragDelta.dy.abs() > _dragDelta.dx.abs()
              ? Axis.vertical
              : Axis.horizontal,
        );
      },
      onPointerUp: (_) => _endPointer(),
      onPointerCancel: (_) => _endPointer(),
      child: IgnorePointer(
        ignoring: _lockedAxis == Axis.horizontal,
        child: SingleChildScrollView(
          controller: widget.controller,
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: _scrollSideRoom),
          child: widget.child,
        ),
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  final int count;
  final TabController controller;
  final ValueChanged<int> onSelected;
  final AppTheme theme;

  const _PageIndicator({
    required this.count,
    required this.controller,
    required this.onSelected,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final currentIndex = controller.index;
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(count, (index) {
            final active = index == currentIndex;
            return GestureDetector(
              onTap: () => onSelected(index),
              behavior: HitTestBehavior.opaque,
              // The page you are on a small gold face, like Next; the rest
              // pits in the well.
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: active ? 24 : 8,
                decoration: active
                    ? null
                    : onboardingWellDecoration(context, radius: 4),
                child: active
                    ? GameFace(
                        face: GamePalette.gold,
                        outline: GamePalette.edgeOf(
                          GamePalette.goldOutline,
                          theme,
                        ),
                        radius: 4,
                        lip: 1.5,
                        outlineWidth: 1,
                        rim: false,
                        shadows: const [
                          BoxShadow(
                            color: Color(0x2E000000),
                            blurRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                        child: const SizedBox.expand(),
                      )
                    : null,
              ),
            );
          }),
        );
      },
    );
  }
}

class _DocPage extends StatelessWidget {
  final OnboardingPageData data;
  final AppTheme theme;
  final bool desktop;

  const _DocPage({
    required this.data,
    required this.theme,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return OnboardingCard(
      theme: theme,
      padding: _scrollCardPadding,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: _scrollSideRoom),
        child: DocPageContent(data: data, theme: theme, desktop: desktop),
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  final AppTheme theme;
  final bool desktop;

  const _HeroPanel({required this.theme, required this.desktop});

  @override
  Widget build(BuildContext context) {
    final compact = isCompactViewport(context);
    final phone = isPhoneViewport(context);
    final chips = [
      FeatureChip(
        label: AppLocalizations.of(context)!.guideFeaturePieces,
        theme: theme,
      ),
      FeatureChip(
        label: AppLocalizations.of(context)!.guideFeatureEngines,
        theme: theme,
      ),
      FeatureChip(
        label: AppLocalizations.of(context)!.guideFeatureLive,
        theme: theme,
      ),
    ];
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: desktop ? 14 : 12,
        vertical: compact ? 10 : 12,
      ),
      decoration: BoxDecoration(
        color: theme.chipBackground,
        borderRadius: BorderRadius.circular(AppConstants.heroPanelRadius),
        border: Border.all(
          color: theme.panelBorder,
          width: AppConstants.adaptivePanelBorderWidth(context),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: phone
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < chips.length; i++) ...[
                        chips[i],
                        if (i != chips.length - 1) const SizedBox(height: 8),
                      ],
                    ],
                  )
                : Wrap(
                    spacing: AppConstants.sectionGapS,
                    runSpacing: 8,
                    children: chips,
                  ),
          ),
        ],
      ),
    );
  }
}
