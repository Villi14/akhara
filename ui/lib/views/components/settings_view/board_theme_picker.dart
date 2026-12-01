import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../model/app_constants.dart';
import '../../../model/app_model.dart';
import '../../../model/board_themes.dart';
import 'board_preview.dart';

class BoardThemePicker extends StatefulWidget {
  const BoardThemePicker({super.key});

  @override
  State<BoardThemePicker> createState() => _BoardThemePickerState();
}

class _BoardThemePickerState extends State<BoardThemePicker> {
  late FixedExtentScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    final appModel = Provider.of<AppModel>(context, listen: false);
    _scrollController = FixedExtentScrollController(
      initialItem: appModel.boardThemeIndex,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Selector<AppModel, int>(
      selector: (_, m) => m.boardThemeIndex,
      builder: (context, boardThemeIndex, child) {
        final theme = context.select((AppModel model) => model.theme);
        if (_scrollController.hasClients &&
            _scrollController.selectedItem != boardThemeIndex) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_scrollController.hasClients &&
                _scrollController.selectedItem != boardThemeIndex) {
              _scrollController.jumpToItem(boardThemeIndex);
            }
          });
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(AppConstants.buttonRadius),
              ),
              child: Container(
                height: AppConstants.pickerPanelHeight,
                decoration: BoxDecoration(
                  color: theme.panelBackground,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(AppConstants.buttonRadius),
                  ),
                  border: Border.all(
                    color: theme.panelBorder,
                    width: AppConstants.adaptivePanelBorderWidth(context),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: _scrollController,
                        selectionOverlay:
                            CupertinoPickerDefaultSelectionOverlay(
                              background: theme.accentMuted,
                            ),
                        itemExtent: AppConstants.pickerItemExtent,
                        onSelectedItemChanged: Provider.of<AppModel>(
                          context,
                          listen: false,
                        ).setBoardTheme,
                        children: boardThemeList
                            .map(
                              (theme) => Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.all(
                                  AppConstants.sectionGapS,
                                ),
                                child: Text(
                                  _localizedThemeName(
                                    AppLocalizations.of(context)!,
                                    theme.name,
                                  ),
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    SizedBox(
                      height: AppConstants.pickerPanelHeight,
                      width: AppConstants.piecePreviewWidth,
                      child: const BoardPreview(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String _localizedThemeName(AppLocalizations l10n, String themeName) {
    return switch (themeName) {
      'Classic' => l10n.classic,
      'Ocean' => l10n.ocean,
      'Emerald' => l10n.emerald,
      'Walnut' => l10n.walnut,
      'Slate' => l10n.slate,
      'Midnight' => l10n.midnight,
      'Contrast' => l10n.contrast,
      'Coral' => 'Coral',
      'Wood' => l10n.wood,
      'Mahogany' => l10n.mahogany,
      'Rosewood' => l10n.rosewood,
      _ => themeName,
    };
  }
}
