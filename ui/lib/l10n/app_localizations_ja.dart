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

  @override
  String get skipOnboarding => 'スキップ';

  @override
  String get onboardingTabOverview => '概要';

  @override
  String get onboardingTabPieces => '駒';

  @override
  String get onboardingSectionsLabel => 'セクション';

  @override
  String get onboardingOverviewHighlightsTitle => '特徴';

  @override
  String get onboardingPieceKnightLeaps => 'ナイトの跳び';

  @override
  String get rulesAtAGlance => 'ルールの概要';

  @override
  String get learnAkhara => 'Akharaを知る';

  @override
  String get guideFeaturePieces => '17種の駒';

  @override
  String get guideFeatureEngines => 'UCIエンジン';

  @override
  String get guideFeatureLive => 'ライブ順位表';

  @override
  String get guideOverviewTitle => 'チェスエンジン同士が対局するアリーナ。';

  @override
  String get guideOverviewBody =>
      'Akharaは17種の駒を基にUCIエンジン同士の対戦やトーナメントを行います。自分では指しません。審判がすべての手を確認し、あなたは対局をライブで観戦してPGNとして保存できます。';

  @override
  String get guideHighlightOne =>
      'エンジンは「エンジン」で一度追加するだけ。AkharaがUCIオプションを読み取り、設定を保存します。';

  @override
  String get guideHighlightTwo => '「トーナメント」で総当たりかガントレットを設定し、開始を押します。';

  @override
  String get guideHighlightThree =>
      '「ライブ対局」ですべての対局を追えます。盤面、時計、Elo付きの順位表、保存用のPGN。';

  @override
  String get guidePiecesTitle => '3つの単純な要素からなる17種の駒。';

  @override
  String get guidePiecesBody =>
      '駒は縦横に、動かない・1マス(W)・どこまでも(R)のいずれか、斜めに、動かない・1マス(F)・どこまでも(B)のいずれかで動き、ナイトのように跳ぶ(N)か跳ばないかです。3 × 3 × 2 − 1 = 17:キング、クイーン、ルーク、ビショップ、ナイトと、さらに12種。';

  @override
  String get guidePieceOrthStep => '縦横に1マス(W)';

  @override
  String get guidePieceOrthSlide => '縦横にどこまでも(R)';

  @override
  String get guidePieceDiagStep => '斜めに1マス(F)';

  @override
  String get guidePieceDiagSlide => '斜めにどこまでも(B)';

  @override
  String get guidePieceKnight => 'ナイトのように跳ぶ(N)';

  @override
  String get guidePieceRoyal => 'ロイヤル:チェックされたままにはできない';

  @override
  String guidePieceLetter(String letter) {
    return 'FENの文字 $letter';
  }

  @override
  String get guideStepsAndSlides => '1マスと直線の動き';

  @override
  String get guideRuleOne =>
      'それ以外はチェスのルール通りです。チェック、チェックメイト、ステイルメイト、繰り返しはいつも通り。';

  @override
  String get guideRuleTwo =>
      '標準の陣形で始めない側はバリアントのルールで指します。キャスリングなし、ポーンはA・C・Mにも昇格でき、各ポーンはどの段からでも一度だけ2マス進めます。';

  @override
  String get guideRuleThree =>
      'ポーンが9種の新しい駒に昇格することはありません。それらが盤上にある間は、50手ルールと戦力不足のルールは適用されません。';

  @override
  String get guideEnginesTitle => 'エンジンは一度追加すれば、どのトーナメントでも使えます。';

  @override
  String get guideEnginesBody =>
      'エンジンとはUCIで通信するプログラムです。Akharaはそれを別プロセスで起動し、提供されるオプションを読み取り、変更したものを送り、異常があれば入れ替えます。';

  @override
  String get guideEnginesStepsTitle => 'エンジンの追加';

  @override
  String get guideEnginesStepOne =>
      '「エンジンを追加」を押し、名前とコマンド(実行ファイルと引数)を入力します。必要なら作業フォルダーも。';

  @override
  String get guideEnginesStepTwo =>
      '「エンジンからオプションを読む」を押すと、UCIオプションが下に表示されます。変更したものには*が付きます。';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfishはバリアントファイルから17種の駒を学びます。VariantPathをakhara17.ini、UCI_Variantをakhara17にして、オプションを読み直してください。';

  @override
  String get guideEnginesStepFour =>
      'エンジンごとに持ち時間を設定したり、対局ごとに起動し直したり、NNUEを切って別名で対局させたりできます。';

  @override
  String get guideTournamentTitle => '2ステップでトーナメント。';

  @override
  String get guideTournamentBody => 'まず形式と参加エンジン、次に対局設定。準備が整うと開始ボタンが金色になります。';

  @override
  String get guideTournamentEnginesTitle => '形式とエンジン';

  @override
  String get guideTournamentEnginesOne =>
      '総当たり:全エンジンが互いに対戦。ガントレット:最初のエンジンが他の各エンジンと対戦。';

  @override
  String get guideTournamentEnginesTwo =>
      'エンジンをタップすると参加・除外を切り替えます。歯車でリストの横に設定が開き、コピーボタンで別設定(例:NNUEなし)の2台目を追加できます。';

  @override
  String get guideTournamentGamesOne => 'ラウンド数と、同時に進める対局数。';

  @override
  String get guideTournamentGamesTwo => '持ち時間は秒+加算で、例:10+0.1。';

  @override
  String get guideTournamentGamesThree =>
      'オープニングはFENかEPDファイルから、順番どおりかシードで並べ替え。空なら標準の初期配置。';

  @override
  String get guideTournamentGamesFour =>
      '裁定で勝負の見えた対局を早めに終えます。評価値が一定手数一致したら引き分けか投了。';

  @override
  String get guideTournamentGamesFive => '2つのエンジンでのSPRTは、検定の結論が出た時点で対戦を止めます。';

  @override
  String get guideLiveTitle => 'すべての対局を進行中に観戦。';

  @override
  String get guideLiveBody =>
      '「ライブ対局」は進行中のトーナメントを表示します。選んだ対局の盤面、両者の時計、指し手、そして変わっていく順位表。';

  @override
  String get guideLiveResultsTitle => '順位表と結果';

  @override
  String get guideLiveResultsOne =>
      '順位表には勝ち点、勝ち-引き分け-負け、誤差付きのEloが表示されます。SPRTではバーが検定の進み具合を示します。';

  @override
  String get guideLiveResultsTwo => '終わった対局は表にまとまります。タップすると盤面で再生できます。';

  @override
  String get guideLiveResultsThree =>
      '一時停止でトーナメントを止め、停止で終了します。PGNを保存で終わった対局を保存します。';

  @override
  String get guideLiveKeysTitle => 'キーボード';

  @override
  String get guideLiveKeysOne => '←と→で指し手を移動し、HomeとEndで最初と最新の手へ移ります。';

  @override
  String get guideLiveKeysTwo => 'スペースで盤面を現在の手で止めるか、再び対局を追いかけます。';
}
