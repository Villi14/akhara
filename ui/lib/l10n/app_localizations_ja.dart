// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get boardSection => '盤';

  @override
  String get cancel => 'キャンセル';

  @override
  String get classic => 'クラシック';

  @override
  String get contrast => 'コントラスト';

  @override
  String get cream => 'クリーム';

  @override
  String get docs => 'ガイド';

  @override
  String get emerald => 'エメラルド';

  @override
  String get language => '言語';

  @override
  String get languageSystemDefault => 'システムの設定';

  @override
  String get lavender => 'ラベンダー';

  @override
  String get mahogany => 'マホガニー';

  @override
  String get mainMenuGames => '対局数';

  @override
  String get midnight => 'ミッドナイト';

  @override
  String get mint => 'ミント';

  @override
  String get mist => 'ミスト';

  @override
  String get moveHistoryTitle => '棋譜';

  @override
  String get moveListEmpty => 'ここに指し手が表示されます';

  @override
  String get ocean => 'オーシャン';

  @override
  String get options => 'オプション';

  @override
  String get paper => 'ペーパー';

  @override
  String get quickSelect => 'クイック選択';

  @override
  String get reset => 'リセット';

  @override
  String get resetAllSettings => 'すべての設定をリセット';

  @override
  String get resetSettingsMessage => 'すべての設定を初期状態に戻してもよろしいですか?';

  @override
  String get resetSettingsTitle => '設定をリセットしますか?';

  @override
  String get rosewood => 'ローズウッド';

  @override
  String get settings => '設定';

  @override
  String get sky => 'スカイ';

  @override
  String get slate => 'スレート';

  @override
  String get uiSection => '表示';

  @override
  String get walnut => 'ウォールナット';

  @override
  String get wood => 'オーク';

  @override
  String get engines => 'エンジン';

  @override
  String get engine => 'エンジン';

  @override
  String get tournament => 'トーナメント';

  @override
  String get liveGames => 'ライブ対局';

  @override
  String get addEngine => 'エンジンを追加';

  @override
  String get noEnginesYet => 'エンジンがまだありません：「エンジンを追加」で追加してください。';

  @override
  String get selectEngineHint => '編集するには左のエンジンを選んでください。';

  @override
  String get noCommand => 'コマンドなし';

  @override
  String get engineName => '名前';

  @override
  String get engineCommand => 'コマンド（プログラムと引数）';

  @override
  String get engineDirectory => '作業フォルダ';

  @override
  String get engineOwnTimeControl => '個別の持ち時間';

  @override
  String get engineOwnTimeControlHint => '秒 + 加算；空欄 = トーナメントの設定';

  @override
  String get engineRestart => '対局ごとに新しいプロセス';

  @override
  String get engineRestartSubtitle => '対局ごとにエンジンを起動し直す';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'オン';

  @override
  String nnueOffSubtitle(String name) {
    return 'オフ：「$name」として対局';
  }

  @override
  String get readOptions => 'エンジンからオプションを読む';

  @override
  String get readOptionsAgain => 'オプションを読み直す';

  @override
  String get readingOptions => 'オプションを読み込み中…';

  @override
  String get uciOptions => 'UCIオプション';

  @override
  String get uciOptionsHint =>
      '変更したオプション (*) がエンジンに送られます。VariantPath を変えたらオプションを読み直してください。';

  @override
  String get remove => '削除';

  @override
  String get removeEngineTitle => 'エンジンを削除しますか？';

  @override
  String removeEngineMessage(String name) {
    return '$name をリストとトーナメントから削除します。';
  }

  @override
  String get choose => '選択…';

  @override
  String get akharaBinary => 'akhara プログラム';

  @override
  String get akharaBinaryAutomatic => '空欄 = 自動で探す';

  @override
  String akharaUsing(String path) {
    return '使用中：$path';
  }

  @override
  String get akharaNotFound => '見つかりません：akhara プログラムを選んでください';

  @override
  String get playingEngines => '対局順のエンジン';

  @override
  String get playingEnginesHint =>
      'エンジンをタップして追加・除外します。歯車で設定を開き、コピーで設定の違う2つ目を追加します。';

  @override
  String get noEnginesForTournament => 'エンジンがまだありません：「エンジン」で追加してください。';

  @override
  String ownTimeControlValue(String tc) {
    return '個別の持ち時間 $tc';
  }

  @override
  String get format => '形式';

  @override
  String get roundRobin => '総当たり';

  @override
  String get gauntlet => 'ガントレット';

  @override
  String get roundRobinHint => 'すべてのエンジンが互いに対戦します。';

  @override
  String get gauntletHint => '先頭のエンジンが他の各エンジンと対戦し、他のエンジン同士は対戦しません。';

  @override
  String get next => '次へ';

  @override
  String get gameSettings => '対局設定';

  @override
  String get games => '対局';

  @override
  String get engineSettingsHint =>
      'エンジンの歯車をタップすると、ここで設定できます：強さ、NNUE、その他のオプション。';

  @override
  String get rounds => 'ラウンド';

  @override
  String get gamesAtOnce => '同時対局数';

  @override
  String get event => '大会名';

  @override
  String get time => '時間';

  @override
  String get timeControl => '持ち時間';

  @override
  String get timeControlHint => '秒 + 加算、例 10+0.1';

  @override
  String get timeMargin => '余裕 (ms)';

  @override
  String get openings => 'オープニング';

  @override
  String get openingsFile => 'FEN / EPD ファイル';

  @override
  String get openingsFileHint => '空欄 = 通常の初期配置';

  @override
  String get randomOrder => 'ランダムな順序';

  @override
  String get randomOrderSubtitle => 'シードでオープニングを一度シャッフル';

  @override
  String get seed => 'シード';

  @override
  String get seedHint => '空欄 = ランダム';

  @override
  String get adjudication => '裁定';

  @override
  String get adjudicationHint => '0 = オフ。評価値はセンチポーン。';

  @override
  String get drawFromMove => '引き分け判定の開始手';

  @override
  String get drawMoves => '引き分け：手数';

  @override
  String get drawScore => '引き分け：|評価値|';

  @override
  String get resignMoves => '投了：手数';

  @override
  String get resignScore => '投了：評価値';

  @override
  String get maxMoves => '最大手数';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'エンジン2つ；ラウンドが上限';

  @override
  String get pgnFile => '対局の追記先';

  @override
  String get pgnFileHint => '空欄 = なし；ライブ対局からも保存できます';

  @override
  String get tournamentRunning => 'トーナメント進行中です。';

  @override
  String get problemNoAkhara => 'akhara プログラムが見つかりません：設定でパスを指定してください。';

  @override
  String get problemTooFewEngines => 'エンジンを2つ以上選んでください。';

  @override
  String get problemSameName => '選んだエンジンのうち2つが同じ名前です。';

  @override
  String get problemSprtNeedsTwo => 'SPRT にはちょうど2つのエンジンが必要です。';

  @override
  String get noTournamentYet => 'トーナメントはまだありません：「トーナメント」で設定してください。';

  @override
  String get statusRunning => '進行中';

  @override
  String get statusStarting => '開始中';

  @override
  String get statusFinished => '終了';

  @override
  String get statusStopped => '停止';

  @override
  String get statusPaused => '一時停止中';

  @override
  String get statusFailed => '失敗';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total 局';
  }

  @override
  String seedValue(int seed) {
    return 'シード $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return '第$number局 · ラウンド $round';
  }

  @override
  String get startPosition => '初期配置';

  @override
  String moveInfo(int number, String san, int ms) {
    return '$number手目：$san（$ms ms）';
  }

  @override
  String get standings => '順位表';

  @override
  String get pointsShort => '勝点';

  @override
  String get winDrawLossShort => '勝-分-負';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis を採択';
  }

  @override
  String get finishedGames => '終了した対局';

  @override
  String get stop => '停止';

  @override
  String get pauseTournament => '一時停止';

  @override
  String get resumeTournament => '再開';

  @override
  String get savePgn => 'PGNを保存';

  @override
  String get startTournament => '開始';
}
