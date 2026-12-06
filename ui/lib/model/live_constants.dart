/// Akhara's own layout sizes (the shared ones are maharajah_shared_ui's
/// AppConstants).
abstract final class LiveConstants {
  /// The wide live page: the finished games take this share of the height
  /// below the header, the board and its columns the rest; the columns split
  /// the width beside the board (no narrower than [liveSidebarMinWidth]).
  static const double liveFinishedShare = 0.25;
  static const double liveSidebarMinWidth = 220;
}
