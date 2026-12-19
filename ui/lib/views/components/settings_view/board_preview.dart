import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';
import 'package:maharajah_shared_ui/views/components/shared/board_tile_image.dart';
import 'package:provider/provider.dart';

import '../../../model/app_model.dart';
import '../board/fen_board.dart' show FenPieceImage;

class BoardPreview extends StatelessWidget {
  const BoardPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final preview = context.select(
      (AppModel model) =>
          (pieceTheme: model.pieceTheme, boardTheme: model.boardTheme),
    );
    // Maharajah_ui's six pieces, as FEN letters of Akhara's piece images.
    const pieceByCell = <int, String>{
      0: 'k',
      1: 'M',
      2: 'R',
      3: 'b',
      4: 'n',
      5: 'P',
    };

    // A slice of a real board, tile textures and all, so it keeps its
    // left-to-right layout in RTL locales like the boards it previews.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: 6,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (context, index) {
          final row = index ~/ 2;
          final col = index % 2;
          final isLight = (row + col).isEven;
          final boardTileNo = (row * 8) + col;
          return Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(
                color: isLight
                    ? preview.boardTheme.lightTile
                    : preview.boardTheme.darkTile,
              ),
              if (preview.boardTheme.usesBoardImage)
                BoardTileImage(theme: preview.boardTheme, tileNo: boardTileNo),
              Padding(
                padding: const EdgeInsets.all(
                  AppConstants.piecePreviewPieceInset,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) => Center(
                    child: FenPieceImage(
                      letter: pieceByCell[index],
                      size: constraints.biggest.shortestSide,
                      pieceTheme: preview.pieceTheme,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
