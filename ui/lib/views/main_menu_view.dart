import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/logic/platform_support.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:provider/provider.dart';

import '../model/app_model.dart';
import 'components/main_menu_view/main_menu_layout.dart';

class MainMenuView extends StatefulWidget {
  const MainMenuView({super.key});

  @override
  State<MainMenuView> createState() => _MainMenuViewState();
}

class _MainMenuViewState extends State<MainMenuView> {
  static const double _aboutDesktopOffset = AppConstants.sectionGapS;

  @override
  Widget build(BuildContext context) {
    return Selector<AppModel, AppTheme>(
      selector: (_, model) => model.theme,
      builder: (context, theme, child) {
        final topPadding = AppConstants.logoTopExtraPadding + 18;
        final desktopLayout = useWideLayout(context);

        return MainMenuLayout(
          theme: theme,
          desktopLayout: desktopLayout,
          topPadding: topPadding,
          aboutDesktopOffset: _aboutDesktopOffset,
        );
      },
    );
  }
}
