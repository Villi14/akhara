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
  String get piecesSection => '駒';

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
  String get engineOwnTimeControlHint => '秒 + 加算；空欄 = トーナメントの設定 · nodes=100000';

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
  String get gameVariant => 'ゲーム';

  @override
  String get akharaGame => 'Akhara：17種の駒';

  @override
  String get variantHint =>
      '他のゲームは Fairy-Stockfish のルールで判定します。UCI エンジンには UCI_Variant（と VariantPath）、xboard エンジンには「variant NAME」を渡します';

  @override
  String get variantFile => 'バリアントファイル';

  @override
  String get variantFileHint => 'variants.ini。そのゲームが一覧に加わります';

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
  String get sprtGain => '向上';

  @override
  String get sprtNoRegression => '後退なし';

  @override
  String get sprtGainHint => '1番目のエンジンは2番目より強いか？強くするための変更に使います。';

  @override
  String get sprtNoRegressionHint => '1番目のエンジンは2番目より弱くなっていないか？修正や簡略化に使います。';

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
  String get problemMixedProtocols =>
      'すべてのエンジンは同じプロトコルで話す必要があります。すべて UCI か、すべて xboard にしてください。';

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
  String get guideFeatureEngines => 'UCI・xboard';

  @override
  String get guideFeatureLive => 'ライブ順位表';

  @override
  String get guideOverviewTitle => 'チェスエンジン同士が対局するアリーナ。';

  @override
  String get guideOverviewBody =>
      'Akharaは17種の駒を基に、またはFairy-Stockfishの任意のバリアントで、UCIまたはxboardエンジン同士の対戦やトーナメントを行います。自分では指しません。審判がすべての手を確認し(Fairy-Stockfishを内蔵し、各バリアントをそのルールで判定します)、あなたは対局をライブで観戦してPGNとして保存できます。';

  @override
  String get guideHighlightOne =>
      'エンジンは「エンジン」で一度追加するだけ(UCIまたはxboard)。Akharaがオプションを読み取り、設定を保存します。';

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
      'エンジンとはUCI または xboard で通信するプログラムです。Akharaはそれを別プロセスで起動し、提供されるオプションを読み取り、変更したものを送り、異常があれば入れ替えます。';

  @override
  String get guideEnginesStepsTitle => 'エンジンの追加';

  @override
  String get guideEnginesStepOne =>
      '「エンジンを追加」を押し、エンジンのプログラムファイルを選びます。プロトコル(UCIかxboard)、名前、オプションはAkharaが調べます。引数が必要ならコマンドに書き足します。';

  @override
  String get guideEnginesStepTwo =>
      'オプション(UCI option、xboard feature option)が下に表示され、変更したものには*が付きます。「オプションを読み直す」でエンジンにもう一度問い合わせます。';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfishはバリアントファイルから17種の駒を学びます。VariantPathをakhara17.ini、UCI_Variantをakhara17sidesにして、オプションを読み直してください。xboardでは、VariantPathは同様に、「バリアント」をakhara17sidesにします。';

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
  String get guideTournamentGamesGame =>
      'ゲーム:17種の駒の基本、または内蔵かvariants.iniのFairy-Stockfishの任意のバリアント。Fairy-Stockfishのルールで判定し、エンジンにはUCI_VariantとVariantPath、またはxboardのvariantでゲームを伝えます。';

  @override
  String get guideTournamentGamesOne => 'ラウンド数と、同時に進める対局数。';

  @override
  String get guideTournamentGamesTwo => '持ち時間は秒+加算で、例:10+0.1。';

  @override
  String get guideTournamentGamesThree =>
      'オープニングは内蔵のもの、17種の駒の布陣、またはFENかEPDファイルから。順番どおりかシードで並べ替え。';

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

  @override
  String get engineProtocol => 'プロトコル';

  @override
  String get engineVariant => 'バリアント';

  @override
  String get engineVariantHint => 'xboard: 毎ゲームの前に「variant NAME」として送信';

  @override
  String get onboardingTabProtocols => 'プロトコル';

  @override
  String get guideProtocolsTitle => 'Akhara とエンジンの間のコマンド。';

  @override
  String get guideProtocolsBody =>
      '各エンジンはプロトコルの設定に従い UCI または xboard (CECP) で話します。指し手は双方向とも座標です (e2e4、e7e8q、e1g1)。両プロトコルの全コマンド: 塗りつぶしの点は Akhara が使うもの、白抜きの点は使わないものです。';

  @override
  String get guideTermsTab => '用語';

  @override
  String get guideTermsTitle => 'エンジン対戦の用語をやさしく説明します。';

  @override
  String get guideTermsBody => '設定、順位表、検定バーの意味と、対局を終わらせるチェスのルールです。';

  @override
  String get termSprt => '逐次確率比検定。決まった局数ではなく、結果がはっきりした時点で終わる2エンジンの対戦です。';

  @override
  String get termHypotheses =>
      '検定が選ぶ2つの答え。H0：1番目のエンジンは2番目よりelo0だけ強い。H1：elo1だけ強い。';

  @override
  String get termBounds =>
      '1番目のエンジンに対するEloの境界。[0, 5] は新しい版が強くなったか、[-5, 0] は弱くなっていないかを調べます。境界の間が狭いほど多くの対局が必要です。';

  @override
  String get termErrors =>
      '誤った結論を許す確率。alphaはH0が正しいのにH1を採る確率、betaはH1が正しいのにH0を採る確率。0.05は5%です。';

  @override
  String get termLlr =>
      '対数尤度比。対局の結果がH0に対してH1をどれだけ支持するかを示します。上の境界でH1、下の境界でH0を採択し、alphaとbetaが0.05なら±2.94です。ライブ対局のバーに表示されます。';

  @override
  String get termRounds => 'SPRTでは対戦の長さの上限です。境界に達する前に終わると、検定の結論は出ません。';

  @override
  String get termElo =>
      '得点率から計算した強さの差。0は互角の50%、+100は約64%、+200は約76%。順位表では、このトーナメントの相手に対する値です。';

  @override
  String get termMargin => '信頼度95%でのEloの誤差。Eloそのものより大きいうちは、どちらが強いかまだ分かりません。';

  @override
  String get termWdl => '勝ち、引き分け、負けの数。勝ちは1点、引き分けは½点です。';

  @override
  String get termLos =>
      '優越の確率。勝ち数と負け数から見た、そのエンジンが相手より強い確率です。akharaのコマンドラインに表示されます。';

  @override
  String get termTimeControl => '各エンジンの時間。10+0.1は1局10秒、1手ごとに0.1秒の加算です。';

  @override
  String get termTimeMargin => '時間切れ負けになるまでに、エンジンが持ち時間を超えてよい長さ。';

  @override
  String get termOpenings =>
      '対局に変化をつけるための開始局面。色を入れ替えて2回ずつ指すので、どちらのエンジンも得をしません。';

  @override
  String get termAdjudication =>
      'エンジン自身の評価値で対局を早めに終えること。両者が互角と見れば引き分け、自分の負けと見た側の負けです。';

  @override
  String get termCp => 'センチポーン。ポーンの100分の1で、評価値150はポーン1個半の優勢です。';

  @override
  String get termNnue =>
      'エンジンがCPU上で局面を評価する小さなニューラルネットワーク。使わない場合は、あれば手書きの評価関数を使います。';

  @override
  String get termDepthName => '深さ';

  @override
  String get termDepth => 'エンジンが何プライ先まで読んだか。1プライは片方の1手です。';

  @override
  String get termFen =>
      '局面を1行の文字列で表したもの：駒の配置、手番、キャスリングの権利。EPDはそれに注記を加えたもので、オープニングの一覧に使います。';

  @override
  String get termPgn => '対局のテキスト形式：対局者、結果、指し手。どのチェスソフトでも読めます。';

  @override
  String get termsChessTitle => 'チェスのルール';

  @override
  String get termStalemateName => 'ステイルメイト';

  @override
  String get termStalemate => '手番の側に合法手がなく、チェックもされていない：引き分け。';

  @override
  String get termRepetitionName => '同一局面3回';

  @override
  String get termRepetition => '同じ局面が3回目に現れる：引き分け。';

  @override
  String get termFiftyName => '50手ルール';

  @override
  String get termFifty => '駒を取らず、ポーンも動かさずに双方が50手ずつ指す：引き分け。';

  @override
  String get termMaterialName => '戦力不足';

  @override
  String get termMaterial => 'どちらにもチェックメイトできる駒が残っていない（例：キング対キング）：引き分け。';

  @override
  String get termPromotionName => '昇格';

  @override
  String get termPromotion => '最後の段に達したポーンは別の駒になります。';

  @override
  String get termCastlingName => 'キャスリング';

  @override
  String get termCastling =>
      'キングとルークが同時に動きます。どちらもまだ動いておらず、間に駒がなく、キングが攻撃されているマスを通らないことが条件です。';

  @override
  String get termEnPassantName => 'アンパッサン';

  @override
  String get termEnPassant => '2マス進んだばかりのポーンは、1マスだけ進んだものとして取れます。直後の1手に限ります。';

  @override
  String get protoUciToEngine => 'UCI: エンジンへ';

  @override
  String get protoUciFromEngine => 'UCI: エンジンから';

  @override
  String get protoXboardToEngine => 'xboard: エンジンへ';

  @override
  String get protoXboardFromEngine => 'xboard: エンジンから';

  @override
  String get protoXboardFeatures => 'xboard: feature (機能)';

  @override
  String get protoUci1 => 'UCI に切り替え。エンジンは id、option、uciok で応答';

  @override
  String get protoUci2 => 'エンジンからの追加情報';

  @override
  String get protoUci3 => 'エンジンの準備完了を待つ (readyok)';

  @override
  String get protoUci4 => 'オプションを設定。Akhara は変更したものを送る';

  @override
  String get protoUci5 => 'コピー保護されたエンジンの登録';

  @override
  String get protoUci6 => '次の局面は新しいゲームのもの';

  @override
  String get protoUci7 => '局面。Akhara は fen と最初からの全指し手を送る';

  @override
  String get protoUci8 => '両者の持ち時間と加算 (ミリ秒) で探索';

  @override
  String get protoUci9 => '次の時間制限までの手数';

  @override
  String get protoUci10 => '深さ、ノード数、詰みまで探索';

  @override
  String get protoUci11 => 'ちょうどこの時間だけ探索';

  @override
  String get protoUci12 => 'stop まで探索';

  @override
  String get protoUci13 => 'これらの手だけを探索';

  @override
  String get protoUci14 => '相手の手番に考える';

  @override
  String get protoUci15 => '探索を今すぐ止める';

  @override
  String get protoUci16 => '相手が予想手を指した';

  @override
  String get protoUci17 => '終了。Akhara は 0.5 秒後にプロセスを止める';

  @override
  String get protoUci18 => 'エンジン名と作者';

  @override
  String get protoUci19 => 'ハンドシェイクの終わり';

  @override
  String get protoUci20 => 'isready への応答';

  @override
  String get protoUci21 => 'オプション: check、spin、combo、string、button';

  @override
  String get protoUci22 => '指し手。審判が検査する';

  @override
  String get protoUci23 => '予想される応手。無視';

  @override
  String get protoUci24 => '評価値。裁定には指し手直前の最後の値を使う';

  @override
  String get protoUci25 => '評価値を境界値とする印。印は無視';

  @override
  String get protoUci26 => '探索深さ';

  @override
  String get protoUci27 => '時間、ノード数、速度';

  @override
  String get protoUci28 => '最善手順 (複数可)';

  @override
  String get protoUci29 => '現在探索中の手';

  @override
  String get protoUci30 => 'ハッシュ使用率、テーブルベース参照、CPU 負荷';

  @override
  String get protoUci31 => '自由なテキスト';

  @override
  String get protoUci32 => '反駁手順と探索中の手順';

  @override
  String get protoUci33 => 'コピー保護と登録の状態';

  @override
  String get protoXb1 => 'xboard モードに切り替え';

  @override
  String get protoXb2 => 'プロトコル版。Akhara は 2 を送り feature を 2 秒待つ。なければ版 1';

  @override
  String get protoXb3 => 'feature への応答。Akhara はすべて受け入れる';

  @override
  String get protoXb4 => '初期局面から新しいゲーム';

  @override
  String get protoXb5 => 'このバリアントで対局';

  @override
  String get protoXb6 => '与えられた手を指すだけで考えない。Akhara は版 2 のエンジンをここに置く';

  @override
  String get protoXb7 => '手番側として考えて指す';

  @override
  String get protoXb8 => '反対側を受け持ち待つ';

  @override
  String get protoXb9 => 'プロトコル 1: 手番とエンジン側を設定';

  @override
  String get protoXb10 => '持ち時間。Akhara は level 0 MIN:SS INC を送る';

  @override
  String get protoXb11 => '1 手あたりの固定秒数 / 固定深さ';

  @override
  String get protoXb12 => '時間をノード数で数える';

  @override
  String get protoXb13 => '自分と相手の持ち時間 (1/100 秒)';

  @override
  String get protoXb14 => '相手の指し手。san=1 なら SAN';

  @override
  String get protoXb15 => '今すぐ指す';

  @override
  String get protoXb16 => 'pong N を待つ';

  @override
  String get protoXb17 => '相手が引き分けを提案';

  @override
  String get protoXb18 => 'ゲーム終了';

  @override
  String get protoXb19 => '局面を設定。通常の初期局面でなければ Akhara が送る';

  @override
  String get protoXb20 => 'プロトコル 1: 駒を一つずつ置いて局面を作る';

  @override
  String get protoXb21 => 'ヒント / 定跡手';

  @override
  String get protoXb22 => '1 手 / 2 手戻す';

  @override
  String get protoXb23 => '先読み オン / オフ。Akhara は easy を送る';

  @override
  String get protoXb24 => '思考出力 オン / オフ。Akhara は post を送る';

  @override
  String get protoXb25 => '解析モードとその終了';

  @override
  String get protoXb26 => '相手とチェスサーバーについて';

  @override
  String get protoXb27 => '一時停止と再開';

  @override
  String get protoXb28 => 'メモリ、スレッド、終盤データベース';

  @override
  String get protoXb29 => 'オプションを設定。Akhara は変更分を送り、チェックボックスは 1 か 0';

  @override
  String get protoXb30 => '解析と盤面ハイライトの拡張';

  @override
  String get protoXb31 => '終了';

  @override
  String get protoXb32 => 'エンジンの機能。下記参照';

  @override
  String get protoXb33 => '指し手: 座標、O-O、SAN。Akhara が変換';

  @override
  String get protoXb34 => '思考出力: 評価値はセンチポーン、100000+N は N 手詰み';

  @override
  String get protoXb35 => 'ping への応答';

  @override
  String get protoXb36 => 'エンジンが投了し負け';

  @override
  String get protoXb37 => '結果の主張。指し手の代わりなら不正な主張として負け';

  @override
  String get protoXb38 => '引き分けの提案。無視';

  @override
  String get protoXb39 => '審判が認めた手をエンジンが拒否。負け';

  @override
  String get protoXb40 => 'エンジンの知らないコマンド。無視';

  @override
  String get protoXb41 => 'hint への応答';

  @override
  String get protoXb42 => 'ユーザーへのメッセージと質問';

  @override
  String get protoXb43 => 'チェスサーバー上のメッセージ';

  @override
  String get protoXb44 => 'GUI 向けの盤面ハイライトとバリアント設定';

  @override
  String get protoXb45 => '1: エンジンは ping に応答';

  @override
  String get protoXb46 => '1: edit の代わりに setboard';

  @override
  String get protoXb47 => '1: 指し手は usermove MOVE で届く';

  @override
  String get protoXb48 => '1: 指し手は双方向とも SAN';

  @override
  String get protoXb49 => 'エンジン名';

  @override
  String get protoXb50 => 'オプション 1 つ。例: Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: ゲームごとに新しいプロセス';

  @override
  String get protoXb52 => '0: さらに待つ、1: feature 完了';

  @override
  String get protoXb53 => '0: time と otim 不要。Akhara はそれでも送る';

  @override
  String get protoXb54 => 'エンジンがこれらのどのコマンドを知っているか';

  @override
  String get protoXb55 => 'white/black、ics、name を必要とするか';

  @override
  String get protoXb56 => 'エンジンが期待するシグナル';

  @override
  String get protoXb57 => 'エンジンが指せるバリアント';

  @override
  String get protoXb58 => 'エンジンがどの設定を受け付けるか';

  @override
  String get protoXb59 => 'エンジンがこれらの拡張を知っているか';

  @override
  String get evalWhiteBetter => '白が優勢';

  @override
  String get evalBlackBetter => '黒が優勢';

  @override
  String get evalLevel => '互角';

  @override
  String evalDepth(int depth) {
    return '深さ $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds 秒';
  }

  @override
  String get about => 'このアプリについて';

  @override
  String get aboutLicenseTitle => 'ライセンス';

  @override
  String get aboutLicenseBody =>
      'AkharaはGNU General Public License バージョン3のもとで公開されている自由ソフトウェアです。使用、研究、共有、改変ができます。複製や改変版も同じライセンスのもとに置かれます。いかなる保証もありません。';

  @override
  String get thirdPartyLicenses => 'サードパーティのライセンス';

  @override
  String get contributors => '協力者';

  @override
  String get contributorAuthor => '作者';

  @override
  String get contributorNotation => '動いていないポーンと昇格のFEN表記';

  @override
  String get contributorFairyStockfish => '審判に組み込まれたFairy-Stockfish';

  @override
  String get contributorConsultant => 'アドバイザー';

  @override
  String get reportProblem => '問題を報告';

  @override
  String reportProblemBody(String address) {
    return '$address 宛てに、行ったこと、起きたこと、期待していたことを書いてください。対局中に起きた場合は、その PGN も送ってください。「PGN 付きで書く」は最後のトーナメントの対局をメールに入れます。または「PGNを保存」で保存したファイルを添付してください。';
  }

  @override
  String get writeLetter => 'メールを書く';

  @override
  String get writeLetterWithPgn => 'PGN 付きで書く';

  @override
  String get mailBodyTemplate => '行ったこと:\n\n起きたこと:\n\n期待していたこと:\n';

  @override
  String get mailPgnInClipboard =>
      'PGN が長すぎてメールに入りません。クリップボードにあるので「PGN:」の下に貼り付けてください。';

  @override
  String mailNoClient(String address) {
    return 'メールアプリが開きませんでした。アドレス $address をクリップボードにコピーしました。';
  }

  @override
  String get endCheckmate => 'チェックメイト';

  @override
  String endResignAdjudicated(String engine) {
    return '裁定: $engine が敗勢の評価を報告';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine が反則手を指しました: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine の時間切れ';
  }

  @override
  String endFailure(String engine) {
    return '$engine が動作を停止しました';
  }

  @override
  String endResigned(String engine) {
    return '$engine が投了しました';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine がルール上成立しない結果を主張しました: $claim';
  }

  @override
  String get endVariantRule => 'このゲーム独自のルール';

  @override
  String get causeFirstMove => '最初の手で失敗しました。このゲームか開始局面に対応していない可能性があります。';

  @override
  String get causeIllegal => '多くの場合、このゲームに合わない設定か、エンジンの不具合です。';

  @override
  String get causeTime => '遅れが数ミリ秒だけなら、時間の余裕を増やしてください。';

  @override
  String get causeFailure => 'エンジンのコマンドとファイルを確認してください。';

  @override
  String get causeFalseClaim => 'エンジンはこのゲームのルールを Akhara と違う形で扱っています。';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine の対応ゲームの一覧に $game がありません。';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine の設定は $game ではなく $value です。エンジンの設定でバリアントを確認してください。';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine は Chess960 のキャスリングに対応していません (UCI_Chess960 オプションがありません)。';
  }

  @override
  String warnFailures(String ending) {
    return '2回連続の失敗: $ending。';
  }

  @override
  String get warnHeld => 'トーナメントを再開しますか、停止しますか？';

  @override
  String get tryIt => '試してみる';

  @override
  String get mode => 'モード';

  @override
  String get modeQuick => 'クイックマッチ';

  @override
  String get modeExact => '精密な比較';

  @override
  String get modeNewVersion => '新バージョン';

  @override
  String get modeQuickHint => 'エンジンの組ごとに4局を1局ずつ。どちらが強いか観戦できます。';

  @override
  String get modeExactHint => '組ごとに200局。強さの差を約±40 Eloの精度で測ります。';

  @override
  String get modeNewVersionHint => 'エンジンは2つ、新バージョンを1番目に。結論が出ると対戦は自動で終わります。';

  @override
  String get modeOwnHint => '独自の設定です。モードを選ぶとラウンド、裁定、SPRTが置き換わります。';

  @override
  String get advanced => '詳細設定';

  @override
  String get advancedHint => '裁定、SPRT、時間の余裕、PGNファイル';

  @override
  String get openingsBuiltIn => '内蔵オープニング';

  @override
  String get openingsPieces17 => '17種の駒の布陣';

  @override
  String get openingsHint =>
      '各オープニングは色を入れ替えて2回指します。オープニングがないと、エンジンは同じ対局を繰り返しがちです。';

  @override
  String get openingsNone =>
      'このゲームには内蔵オープニングがありません。ファイルがないと、エンジンは同じ対局を繰り返しがちです。';

  @override
  String get problemEngineTimeControl =>
      'エンジン個別の持ち時間が正しくありません。秒 + 加算を小数点付きで入力してください（例: 10+0.1）。';

  @override
  String get problemTimeControl => '持ち時間: 秒 + 加算を小数点付きで入力してください（例: 10+0.1）。';

  @override
  String get problemSeed => 'シード: 19桁までの整数、または空欄。';

  @override
  String get problemOpeningsFile => 'オープニング: 存在するファイルか、別のオープニングを選んでください。';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 は elo1 より小さく、alpha と beta は 0 と 0.5 の間にしてください。';

  @override
  String estimate(String games, String time) {
    return '対局数: $games · 約$time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return '対局数: 最大$games · 最長で約$time';
  }

  @override
  String durationSeconds(String n) {
    return '$n秒';
  }

  @override
  String durationMinutes(String n) {
    return '$n分';
  }

  @override
  String durationHours(String n) {
    return '$n時間';
  }

  @override
  String durationDays(String n) {
    return '$n日';
  }

  @override
  String get history => '履歴';

  @override
  String get historyEmpty => 'トーナメントはまだありません。最初の対局が終わった時点から、ここに保存されます。';

  @override
  String get historyError => 'トーナメントを保存できませんでした';

  @override
  String get removeTournamentTitle => 'トーナメントを削除しますか？';

  @override
  String removeTournamentMessage(String date) {
    return '$date のトーナメントとその対局を削除します。';
  }

  @override
  String get statusInterrupted => '中断';

  @override
  String get guideLiveResultsFour =>
      'メインメニューの履歴には、すべてのトーナメントが順位表、設定、対局とともに残ります。アプリを閉じても消えません。';

  @override
  String get limitClock => '時計';

  @override
  String get limitNodes => '1手あたりのノード数';

  @override
  String get limitNodesHint =>
      '時計なし：各エンジンは1手ごとにこの数の局面を探索するため、結果はコンピューターの負荷に左右されません。UCI エンジンのみ。';

  @override
  String nodesValue(String nodes) {
    return '1手 $nodes ノード';
  }

  @override
  String estimateGames(String games) {
    return '対局数: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return '対局数: 最大$games';
  }

  @override
  String get problemNodesNeedUci =>
      '1手あたりのノード数には UCI エンジンが必要です。xboard にはこの制限がありません。時計を選んでください。';

  @override
  String warnPgnUnwritten(String file) {
    return '$file に書き込めません。ディスクがいっぱいではありませんか？対局は保持され、書き込めるようになりしだい保存されます。';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file は不完全です。最後の対局を書き込めませんでした。下のボタンか履歴から PGN を保存してください。';
  }
}
