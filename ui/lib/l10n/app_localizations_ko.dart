// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get boardSection => '보드';

  @override
  String get piecesSection => '기물';

  @override
  String get cancel => '취소';

  @override
  String get classic => '클래식';

  @override
  String get contrast => '고대비';

  @override
  String get cream => '크림';

  @override
  String get docs => '도움말';

  @override
  String get emerald => '에메랄드';

  @override
  String get language => '언어';

  @override
  String get languageSystemDefault => '시스템 기본값';

  @override
  String get lavender => '라벤더';

  @override
  String get mahogany => '마호가니';

  @override
  String get mainMenuGames => '게임';

  @override
  String get midnight => '미드나이트';

  @override
  String get mint => '민트';

  @override
  String get mist => '미스트';

  @override
  String get moveHistoryTitle => '기보';

  @override
  String get moveListEmpty => '여기에 수가 표시됩니다';

  @override
  String get ocean => '오션';

  @override
  String get options => '옵션';

  @override
  String get paper => '페이퍼';

  @override
  String get quickSelect => '빠른 선택';

  @override
  String get reset => '초기화';

  @override
  String get resetAllSettings => '모든 설정 초기화';

  @override
  String get resetSettingsMessage => '모든 설정을 기본값으로 되돌릴까요?';

  @override
  String get resetSettingsTitle => '설정을 초기화할까요?';

  @override
  String get rosewood => '로즈우드';

  @override
  String get settings => '설정';

  @override
  String get sky => '스카이';

  @override
  String get slate => '슬레이트';

  @override
  String get uiSection => '화면';

  @override
  String get walnut => '월넛';

  @override
  String get wood => '오크';

  @override
  String get engines => '엔진';

  @override
  String get engine => '엔진';

  @override
  String get tournament => '토너먼트';

  @override
  String get liveGames => '실시간 대국';

  @override
  String get addEngine => '엔진 추가';

  @override
  String get noEnginesYet => '아직 엔진이 없습니다: \"엔진 추가\"로 추가하세요.';

  @override
  String get selectEngineHint => '편집하려면 왼쪽에서 엔진을 고르세요.';

  @override
  String get noCommand => '명령 없음';

  @override
  String get engineName => '이름';

  @override
  String get engineCommand => '명령 (프로그램과 인수)';

  @override
  String get engineDirectory => '작업 폴더';

  @override
  String get engineOwnTimeControl => '개별 시간 제한';

  @override
  String get engineOwnTimeControlHint =>
      '초 + 추가 시간; 비우면 토너먼트 설정 · nodes=100000';

  @override
  String get engineRestart => '대국마다 새 프로세스';

  @override
  String get engineRestartSubtitle => '대국마다 엔진을 새로 시작';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => '켬';

  @override
  String nnueOffSubtitle(String name) {
    return '끔: \"$name\"(으)로 대국';
  }

  @override
  String get readOptions => '엔진에서 옵션 읽기';

  @override
  String get readOptionsAgain => '옵션 다시 읽기';

  @override
  String get readingOptions => '옵션 읽는 중…';

  @override
  String get uciOptions => 'UCI 옵션';

  @override
  String get uciOptionsHint =>
      '바꾼 옵션 (*)은 엔진에 전송됩니다. VariantPath를 바꾼 뒤에는 옵션을 다시 읽으세요.';

  @override
  String get remove => '삭제';

  @override
  String get removeEngineTitle => '엔진을 삭제할까요?';

  @override
  String removeEngineMessage(String name) {
    return '$name이(가) 목록과 토너먼트에서 삭제됩니다.';
  }

  @override
  String get choose => '선택…';

  @override
  String get akharaBinary => 'akhara 프로그램';

  @override
  String get akharaBinaryAutomatic => '비우면 자동으로 찾음';

  @override
  String akharaUsing(String path) {
    return '사용 중: $path';
  }

  @override
  String get akharaNotFound => '찾을 수 없음: akhara 프로그램을 고르세요';

  @override
  String get playingEngines => '대국 순서의 엔진';

  @override
  String get playingEnginesHint =>
      '엔진을 눌러 추가하거나 뺍니다. 톱니바퀴는 설정을 열고, 복사 버튼은 다르게 설정할 두 번째 엔진을 추가합니다.';

  @override
  String get noEnginesForTournament => '아직 엔진이 없습니다: 엔진에서 추가하세요.';

  @override
  String ownTimeControlValue(String tc) {
    return '개별 시간 제한 $tc';
  }

  @override
  String get format => '방식';

  @override
  String get roundRobin => '리그전';

  @override
  String get gauntlet => '건틀릿';

  @override
  String get roundRobinHint => '모든 엔진이 서로 대국합니다.';

  @override
  String get gauntletHint => '첫 번째 엔진이 나머지 각 엔진과 대국하고, 나머지끼리는 대국하지 않습니다.';

  @override
  String get next => '다음';

  @override
  String get gameSettings => '대국 설정';

  @override
  String get games => '대국';

  @override
  String get engineSettingsHint => '엔진의 톱니바퀴를 눌러 여기서 설정하세요: 기력, NNUE, 기타 옵션.';

  @override
  String get rounds => '라운드';

  @override
  String get gamesAtOnce => '동시 대국 수';

  @override
  String get event => '대회명';

  @override
  String get time => '시간';

  @override
  String get timeControl => '시간 제한';

  @override
  String get timeControlHint => '초 + 추가 시간, 예: 10+0.1';

  @override
  String get timeMargin => '여유 (ms)';

  @override
  String get openings => '오프닝';

  @override
  String get openingsFile => 'FEN / EPD 파일';

  @override
  String get openingsFileHint => '비우면 표준 시작 위치';

  @override
  String get gameVariant => '게임';

  @override
  String get akharaGame => 'Akhara: 17가지 기물';

  @override
  String get variantHint =>
      '다른 게임은 Fairy-Stockfish 규칙으로 판정합니다. UCI 엔진은 UCI_Variant(와 VariantPath)를, xboard 엔진은 “variant NAME”을 받습니다';

  @override
  String get variantFile => '변형 파일';

  @override
  String get variantFileHint => 'variants.ini 파일. 그 게임들이 목록에 추가됩니다';

  @override
  String get randomOrder => '무작위 순서';

  @override
  String get randomOrderSubtitle => '시드로 오프닝을 한 번 섞기';

  @override
  String get seed => '시드';

  @override
  String get seedHint => '비우면 무작위';

  @override
  String get adjudication => '판정';

  @override
  String get adjudicationHint => '0 = 끔. 평가치는 센티폰 단위.';

  @override
  String get drawFromMove => '무승부 판정 시작 수';

  @override
  String get drawMoves => '무승부: 수';

  @override
  String get drawScore => '무승부: |평가치|';

  @override
  String get resignMoves => '기권: 수';

  @override
  String get resignScore => '기권: 평가치';

  @override
  String get maxMoves => '최대 수';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => '엔진 두 개; 라운드가 상한';

  @override
  String get sprtGain => '향상';

  @override
  String get sprtNoRegression => '퇴보 없음';

  @override
  String get sprtGainHint => '첫째 엔진이 둘째보다 강한가? 실력을 높이려는 변경에 씁니다.';

  @override
  String get sprtNoRegressionHint => '첫째 엔진이 둘째보다 약하지 않은가? 수정이나 단순화에 씁니다.';

  @override
  String get pgnFile => '대국을 덧붙일 파일';

  @override
  String get pgnFileHint => '비우면 없음; 실시간 대국에서도 저장 가능';

  @override
  String get tournamentRunning => '토너먼트가 진행 중입니다.';

  @override
  String get problemNoAkhara => 'akhara 프로그램을 찾을 수 없습니다: 설정에서 경로를 지정하세요.';

  @override
  String get problemTooFewEngines => '엔진을 두 개 이상 고르세요.';

  @override
  String get problemSameName => '고른 엔진 두 개의 이름이 같습니다.';

  @override
  String get problemSprtNeedsTwo => 'SPRT에는 엔진이 정확히 두 개 필요합니다.';

  @override
  String get problemMixedProtocols =>
      '모든 엔진은 같은 프로토콜을 써야 합니다. 모두 UCI 또는 모두 xboard로 설정하세요.';

  @override
  String get noTournamentYet => '아직 토너먼트가 없습니다: 토너먼트에서 설정하세요.';

  @override
  String get statusRunning => '진행 중';

  @override
  String get statusStarting => '시작 중';

  @override
  String get statusFinished => '종료';

  @override
  String get statusStopped => '중지됨';

  @override
  String get statusPaused => '일시정지됨';

  @override
  String get statusFailed => '실패';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total 대국';
  }

  @override
  String seedValue(int seed) {
    return '시드 $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return '$number국 · 라운드 $round';
  }

  @override
  String get startPosition => '시작 위치';

  @override
  String moveInfo(int number, String san, int ms) {
    return '$number수: $san ($ms ms)';
  }

  @override
  String get standings => '순위표';

  @override
  String get pointsShort => '점수';

  @override
  String get winDrawLossShort => '승-무-패';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis 채택';
  }

  @override
  String get finishedGames => '끝난 대국';

  @override
  String get stop => '중지';

  @override
  String get pauseTournament => '일시정지';

  @override
  String get resumeTournament => '재개';

  @override
  String get savePgn => 'PGN 저장';

  @override
  String get startTournament => '시작';

  @override
  String get skipOnboarding => '건너뛰기';

  @override
  String get onboardingTabOverview => '개요';

  @override
  String get onboardingTabPieces => '기물';

  @override
  String get onboardingSectionsLabel => '섹션';

  @override
  String get onboardingOverviewHighlightsTitle => '이런 걸 즐길 수 있어요';

  @override
  String get onboardingPieceKnightLeaps => '나이트의 도약';

  @override
  String get rulesAtAGlance => '규칙 한눈에 보기';

  @override
  String get learnAkhara => 'Akhara 알아보기';

  @override
  String get guideFeaturePieces => '17가지 기물';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => '실시간 순위';

  @override
  String get guideOverviewTitle => '체스 엔진끼리 대국하는 경기장.';

  @override
  String get guideOverviewBody =>
      'Akhara는 17가지 기물을 바탕으로, 또는 Fairy-Stockfish의 어떤 변형으로든 UCI 또는 xboard 엔진 간의 대결과 토너먼트를 진행하며, 직접 두지는 않습니다. 심판이 모든 수를 검사하고(Fairy-Stockfish가 내장되어 각 변형을 그 규칙대로 판정합니다), 여러분은 대국을 실시간으로 보고 PGN으로 저장합니다.';

  @override
  String get guideHighlightOne =>
      '엔진은 엔진 화면에서 한 번만 추가하세요(UCI 또는 xboard). Akhara가 옵션을 읽고 설정을 기억합니다.';

  @override
  String get guideHighlightTwo => '토너먼트에서 리그전이나 건틀릿을 설정하고 시작을 누르세요.';

  @override
  String get guideHighlightThree =>
      '실시간 대국에서 모든 대국을 지켜보세요. 보드, 시계, Elo가 포함된 순위표, 저장할 PGN.';

  @override
  String get guidePiecesTitle => '세 가지 간단한 요소로 된 17가지 기물.';

  @override
  String get guidePiecesBody =>
      '기물은 가로세로로 움직이지 않거나, 한 칸(W) 또는 얼마든지(R) 움직이고, 대각선으로 움직이지 않거나, 한 칸(F) 또는 얼마든지(B) 움직이며, 나이트처럼 뛰거나(N) 뛰지 않습니다. 3 × 3 × 2 − 1 = 17: 킹, 퀸, 룩, 비숍, 나이트와 12가지 더.';

  @override
  String get guidePieceOrthStep => '가로세로로 한 칸(W)';

  @override
  String get guidePieceOrthSlide => '가로세로로 얼마든지(R)';

  @override
  String get guidePieceDiagStep => '대각선으로 한 칸(F)';

  @override
  String get guidePieceDiagSlide => '대각선으로 얼마든지(B)';

  @override
  String get guidePieceKnight => '나이트처럼 뜀(N)';

  @override
  String get guidePieceRoyal => '로열: 체크 상태로 둘 수 없음';

  @override
  String guidePieceLetter(String letter) {
    return 'FEN 문자 $letter';
  }

  @override
  String get guideStepsAndSlides => '한 칸 이동과 직선 이동';

  @override
  String get guideRuleOne =>
      '그 밖에는 체스 규칙 그대로입니다. 체크, 체크메이트, 스테일메이트, 반복은 평소와 같습니다.';

  @override
  String get guideRuleTwo =>
      '정통 진영으로 시작하지 않는 쪽은 변형 규칙을 따릅니다. 캐슬링이 없고, 폰은 A, C, M으로도 승진하며, 각 폰은 어느 랭크에서든 한 번 두 칸 전진할 수 있습니다.';

  @override
  String get guideRuleThree =>
      '폰은 새 기물 9가지로는 절대 승진하지 않습니다. 그 기물이 보드에 있으면 50수 규칙과 기물 부족 규칙은 적용되지 않습니다.';

  @override
  String get guideEnginesTitle => '엔진은 한 번 추가하면 모든 토너먼트에서 쓸 수 있습니다.';

  @override
  String get guideEnginesBody =>
      '엔진은 UCI 또는 xboard로 통신하는 프로그램입니다. Akhara는 엔진을 별도 프로세스로 실행하고, 제공하는 옵션을 읽고, 바꾼 옵션을 보내며, 오류가 나면 새로 띄웁니다.';

  @override
  String get guideEnginesStepsTitle => '엔진 추가하기';

  @override
  String get guideEnginesStepOne =>
      '엔진 추가를 누르고 엔진의 프로그램 파일을 고르세요. 프로토콜(UCI 또는 xboard), 이름, 옵션은 Akhara가 알아냅니다. 인수가 필요하면 명령에 덧붙이세요.';

  @override
  String get guideEnginesStepTwo =>
      '옵션(UCI option, xboard feature option)이 아래에 나타나고, 바꾼 옵션에는 *가 붙습니다. 옵션 다시 읽기를 누르면 엔진에 다시 묻습니다.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish는 변형 파일에서 17가지 기물을 배웁니다. VariantPath를 akhara17.ini로, UCI_Variant를 akhara17sides로 설정한 뒤 옵션을 다시 읽으세요. xboard에서는 VariantPath는 같게, 변형을 akhara17sides로 설정합니다.';

  @override
  String get guideEnginesStepFour =>
      '엔진마다 자체 시간 제한을 두거나, 대국마다 새로 시작하거나, NNUE를 끄고 별도 이름으로 둘 수 있습니다.';

  @override
  String get guideTournamentTitle => '두 단계로 만드는 토너먼트.';

  @override
  String get guideTournamentBody =>
      '먼저 방식과 참가 엔진, 그다음 대국 설정입니다. 준비가 끝나면 시작 버튼이 금색이 됩니다.';

  @override
  String get guideTournamentEnginesTitle => '방식과 엔진';

  @override
  String get guideTournamentEnginesOne =>
      '리그전: 모든 엔진이 서로 대국합니다. 건틀릿: 첫 번째 엔진이 나머지 엔진과 각각 대국합니다.';

  @override
  String get guideTournamentEnginesTwo =>
      '엔진을 탭하면 참가시키거나 뺍니다. 톱니바퀴는 목록 옆에 설정을 열고, 복사 버튼은 다른 설정(예: NNUE 없음)으로 두 번째 엔진을 추가합니다.';

  @override
  String get guideTournamentGamesGame =>
      '게임: 17가지 기물의 기본, 또는 내장되었거나 variants.ini에서 온 Fairy-Stockfish의 어떤 변형. Fairy-Stockfish 규칙으로 판정하며, 엔진에는 UCI_Variant와 VariantPath, 또는 xboard의 variant로 게임을 알립니다.';

  @override
  String get guideTournamentGamesOne => '라운드 수와 동시에 진행할 대국 수.';

  @override
  String get guideTournamentGamesTwo => '시간 제한은 초 + 증가분, 예: 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      '오프닝: 내장 오프닝, 17가지 기물의 진형, 또는 FEN이나 EPD 파일. 순서대로 또는 시드로 섞어서.';

  @override
  String get guideTournamentGamesFour =>
      '판정은 결과가 뻔한 대국을 일찍 끝냅니다. 평가가 몇 수 동안 일치하면 무승부 또는 기권.';

  @override
  String get guideTournamentGamesFive => '두 엔진의 SPRT는 검정이 결론을 내리는 즉시 대결을 멈춥니다.';

  @override
  String get guideLiveTitle => '모든 대국을 진행 중에 지켜보세요.';

  @override
  String get guideLiveBody =>
      '실시간 대국은 진행 중인 토너먼트를 보여 줍니다. 고른 대국의 보드, 양쪽 시계, 수순, 그리고 바뀌는 순위표.';

  @override
  String get guideLiveResultsTitle => '순위와 결과';

  @override
  String get guideLiveResultsOne =>
      '순위표에는 승점, 승-무-패, 오차가 포함된 Elo가 나옵니다. SPRT에서는 막대가 검정이 얼마나 진행됐는지 보여 줍니다.';

  @override
  String get guideLiveResultsTwo => '끝난 대국은 표에 모입니다. 하나를 탭하면 보드에서 다시 볼 수 있습니다.';

  @override
  String get guideLiveResultsThree =>
      '일시정지는 토너먼트를 멈추고, 중지는 끝냅니다. PGN 저장은 끝난 대국을 보관합니다.';

  @override
  String get guideLiveKeysTitle => '키보드';

  @override
  String get guideLiveKeysOne => '←와 →로 수를 넘기고, Home과 End로 처음과 마지막 수로 이동합니다.';

  @override
  String get guideLiveKeysTwo => '스페이스는 보드를 현재 수에서 멈추거나 다시 대국을 따라갑니다.';

  @override
  String get engineProtocol => '프로토콜';

  @override
  String get engineVariant => '변형';

  @override
  String get engineVariantHint => 'xboard: 매 게임 전에 “variant NAME”으로 전송';

  @override
  String get onboardingTabProtocols => '프로토콜';

  @override
  String get guideProtocolsTitle => 'Akhara와 엔진 사이의 명령.';

  @override
  String get guideProtocolsBody =>
      '각 엔진은 프로토콜 설정에 따라 UCI 또는 xboard(CECP)로 통신하며, 수는 양방향 모두 좌표로 씁니다(e2e4, e7e8q, e1g1). 두 프로토콜의 모든 명령: 채워진 점은 Akhara가 쓰는 것, 빈 점은 쓰지 않는 것입니다.';

  @override
  String get guideTermsTab => '용어';

  @override
  String get guideTermsTitle => '엔진 대결의 용어를 쉬운 말로 설명합니다.';

  @override
  String get guideTermsBody => '설정, 순위표, 검정 막대의 뜻과 대국을 끝내는 체스 규칙입니다.';

  @override
  String get termSprt =>
      '순차 확률비 검정. 정해진 대국 수가 아니라 결과가 분명해지는 즉시 멈추는 두 엔진의 대결입니다.';

  @override
  String get termHypotheses =>
      '검정이 고르는 두 가지 답. H0: 첫째 엔진이 둘째보다 elo0만큼만 강하다. H1: elo1만큼 강하다.';

  @override
  String get termBounds =>
      '첫째 엔진에 대한 Elo 경계. [0, 5]는 새 버전이 더 강해졌는지, [-5, 0]은 더 약해지지 않았는지 묻습니다. 경계가 가까울수록 더 많은 대국이 필요합니다.';

  @override
  String get termErrors =>
      '잘못된 결론을 허용하는 확률. alpha는 H0이 맞는데 H1을 택할 확률, beta는 H1이 맞는데 H0을 택할 확률입니다. 0.05는 5%입니다.';

  @override
  String get termLlr =>
      '로그 가능도비. 대국 결과가 H0에 비해 H1을 얼마나 지지하는지 나타냅니다. 위 경계에서 H1, 아래 경계에서 H0을 채택하며, alpha와 beta가 0.05이면 ±2.94입니다. 실시간 대국의 막대가 이를 보여 줍니다.';

  @override
  String get termRounds => 'SPRT에서는 대결의 최대 길이입니다. 경계에 닿기 전에 끝나면 검정은 결론이 없습니다.';

  @override
  String get termElo =>
      '득점률로 계산한 실력 차이. 0은 대등한 50%, +100은 약 64%, +200은 약 76%입니다. 순위표에서는 이 토너먼트의 상대들에 대한 값입니다.';

  @override
  String get termMargin =>
      '신뢰도 95%에서 Elo의 오차. Elo 자체보다 크면 누가 더 강한지 아직 알 수 없습니다.';

  @override
  String get termWdl => '승, 무, 패. 승리는 1점, 무승부는 ½점입니다.';

  @override
  String get termLos => '우세 확률. 승패로 본, 엔진이 상대보다 강할 확률입니다. akhara 명령줄이 출력합니다.';

  @override
  String get termTimeControl =>
      '각 엔진의 시간. 10+0.1은 대국당 10초에 한 수마다 0.1초를 더한 것입니다.';

  @override
  String get termTimeMargin => '시간패가 되기 전까지 엔진이 제 시간을 넘길 수 있는 정도.';

  @override
  String get termOpenings =>
      '대국이 서로 달라지도록 시작하는 포지션. 색을 바꿔 두 번씩 두므로 어느 엔진도 이득을 보지 않습니다.';

  @override
  String get termAdjudication =>
      '엔진 자신의 평가로 대국을 일찍 끝내는 것. 둘 다 대등하다고 보면 무승부, 자기 포지션이 졌다고 보는 쪽은 패배입니다.';

  @override
  String get termCp => '센티폰, 폰의 100분의 1. 평가 150은 폰 한 개 반의 우세입니다.';

  @override
  String get termNnue =>
      '엔진이 CPU에서 포지션을 평가하는 작은 신경망. 없으면 직접 작성된 평가 함수가 있을 경우 그것을 씁니다.';

  @override
  String get termDepthName => '깊이';

  @override
  String get termDepth => '엔진이 몇 플라이 앞까지 계산했는지. 1플라이는 한쪽의 한 수입니다.';

  @override
  String get termFen =>
      '한 줄의 텍스트로 적은 포지션: 기물, 둘 차례, 캐슬링 권리. EPD는 여기에 주석을 더한 것으로 오프닝 목록에 씁니다.';

  @override
  String get termPgn => '대국의 텍스트 형식: 대국자, 결과, 수. 모든 체스 프로그램이 읽습니다.';

  @override
  String get termsChessTitle => '체스 규칙';

  @override
  String get termStalemateName => '스테일메이트';

  @override
  String get termStalemate => '둘 차례인 쪽에 합법적인 수가 없고 체크도 아님: 무승부.';

  @override
  String get termRepetitionName => '3회 동형 반복';

  @override
  String get termRepetition => '같은 포지션이 세 번째로 나타남: 무승부.';

  @override
  String get termFiftyName => '50수 규칙';

  @override
  String get termFifty => '기물을 잡지 않고 폰도 움직이지 않은 채 양쪽이 50수씩 둠: 무승부.';

  @override
  String get termMaterialName => '기물 부족';

  @override
  String get termMaterial => '어느 쪽에도 체크메이트할 기물이 남지 않음(예: 킹 대 킹): 무승부.';

  @override
  String get termPromotionName => '승진';

  @override
  String get termPromotion => '마지막 랭크에 도달한 폰은 다른 기물이 됩니다.';

  @override
  String get termCastlingName => '캐슬링';

  @override
  String get termCastling =>
      '킹과 룩이 함께 움직입니다. 둘 다 움직인 적이 없고, 사이에 기물이 없으며, 킹이 공격받는 칸을 지나지 않아야 합니다.';

  @override
  String get termEnPassantName => '앙파상';

  @override
  String get termEnPassant =>
      '방금 두 칸 전진한 폰은 한 칸만 전진한 것처럼 잡을 수 있습니다. 바로 다음 수에만 가능합니다.';

  @override
  String get protoUciToEngine => 'UCI: 엔진으로';

  @override
  String get protoUciFromEngine => 'UCI: 엔진에서';

  @override
  String get protoXboardToEngine => 'xboard: 엔진으로';

  @override
  String get protoXboardFromEngine => 'xboard: 엔진에서';

  @override
  String get protoXboardFeatures => 'xboard: feature(기능)';

  @override
  String get protoUci1 => 'UCI로 전환; 엔진은 id, option, uciok로 응답';

  @override
  String get protoUci2 => '엔진의 추가 정보';

  @override
  String get protoUci3 => '엔진이 준비될 때까지 대기(readyok)';

  @override
  String get protoUci4 => '옵션 설정; Akhara는 바꾼 옵션을 보냄';

  @override
  String get protoUci5 => '복사 방지 엔진 등록';

  @override
  String get protoUci6 => '다음 국면은 새 게임의 것';

  @override
  String get protoUci7 => '국면; Akhara는 fen과 처음부터의 모든 수를 보냄';

  @override
  String get protoUci8 => '양쪽 시계와 증가 시간(밀리초)으로 탐색';

  @override
  String get protoUci9 => '다음 시간 제한까지의 수';

  @override
  String get protoUci10 => '깊이, 노드 수 또는 메이트까지 탐색';

  @override
  String get protoUci11 => '정확히 이 시간 동안 탐색';

  @override
  String get protoUci12 => 'stop까지 탐색';

  @override
  String get protoUci13 => '이 수들만 탐색';

  @override
  String get protoUci14 => '상대 시간에 생각';

  @override
  String get protoUci15 => '탐색을 지금 중지';

  @override
  String get protoUci16 => '상대가 예상한 수를 둠';

  @override
  String get protoUci17 => '종료; Akhara는 0.5초 뒤 프로세스를 중지';

  @override
  String get protoUci18 => '엔진 이름과 제작자';

  @override
  String get protoUci19 => '핸드셰이크 끝';

  @override
  String get protoUci20 => 'isready에 대한 응답';

  @override
  String get protoUci21 => '옵션: check, spin, combo, string, button';

  @override
  String get protoUci22 => '수; 심판이 검사';

  @override
  String get protoUci23 => '예상 응수; 무시됨';

  @override
  String get protoUci24 => '평가; 판정에는 수 직전의 마지막 값이 쓰임';

  @override
  String get protoUci25 => '평가를 경계값으로 표시; 표시는 무시됨';

  @override
  String get protoUci26 => '탐색 깊이';

  @override
  String get protoUci27 => '시간, 노드, 속도';

  @override
  String get protoUci28 => '주 변화(들)';

  @override
  String get protoUci29 => '지금 탐색 중인 수';

  @override
  String get protoUci30 => '해시 사용률, 테이블베이스 적중, CPU 부하';

  @override
  String get protoUci31 => '자유 텍스트';

  @override
  String get protoUci32 => '반박 수순과 탐색 중인 수순';

  @override
  String get protoUci33 => '복사 방지와 등록 상태';

  @override
  String get protoXb1 => 'xboard 모드로 전환';

  @override
  String get protoXb2 => '프로토콜 버전; Akhara는 2를 보내고 feature를 2초 기다림; 없으면 버전 1';

  @override
  String get protoXb3 => 'feature에 대한 응답; Akhara는 모두 수락';

  @override
  String get protoXb4 => '시작 국면에서 새 게임';

  @override
  String get protoXb5 => '이 변형으로 대국';

  @override
  String get protoXb6 => '받은 수만 두고 생각하지 않음; Akhara는 버전 2 엔진을 여기 둠';

  @override
  String get protoXb7 => '둘 차례인 쪽으로 생각하고 둠';

  @override
  String get protoXb8 => '반대편을 맡고 대기';

  @override
  String get protoXb9 => '프로토콜 1: 차례와 엔진 쪽 설정';

  @override
  String get protoXb10 => '시간 제한; Akhara는 level 0 MIN:SS INC를 보냄';

  @override
  String get protoXb11 => '수당 고정 초 / 고정 깊이';

  @override
  String get protoXb12 => '시간을 노드로 계산';

  @override
  String get protoXb13 => '자기와 상대 시계(1/100초)';

  @override
  String get protoXb14 => '상대의 수; san=1이면 SAN';

  @override
  String get protoXb15 => '지금 둠';

  @override
  String get protoXb16 => 'pong N을 기다림';

  @override
  String get protoXb17 => '상대가 무승부 제안';

  @override
  String get protoXb18 => '게임 종료';

  @override
  String get protoXb19 => '국면 설정; 정통 시작이 아니면 Akhara가 보냄';

  @override
  String get protoXb20 => '프로토콜 1: 기물을 하나씩 놓아 국면 구성';

  @override
  String get protoXb21 => '힌트 / 정석 수';

  @override
  String get protoXb22 => '한 수 / 두 수 무르기';

  @override
  String get protoXb23 => '상대 시간 생각 켜기 / 끄기; Akhara는 easy를 보냄';

  @override
  String get protoXb24 => '생각 출력 켜기 / 끄기; Akhara는 post를 보냄';

  @override
  String get protoXb25 => '분석 모드와 종료';

  @override
  String get protoXb26 => '상대와 체스 서버에 관한 것';

  @override
  String get protoXb27 => '일시 정지와 재개';

  @override
  String get protoXb28 => '메모리, 스레드, 엔드게임 테이블';

  @override
  String get protoXb29 => '옵션 설정; Akhara는 바꾼 것을 보내며 체크박스는 1 또는 0';

  @override
  String get protoXb30 => '분석과 보드 강조 확장';

  @override
  String get protoXb31 => '종료';

  @override
  String get protoXb32 => '엔진의 기능; 아래 참고';

  @override
  String get protoXb33 => '수: 좌표, O-O 또는 SAN; Akhara가 변환';

  @override
  String get protoXb34 => '생각 출력: 센티폰 평가, 100000+N은 N수 메이트';

  @override
  String get protoXb35 => 'ping에 대한 응답';

  @override
  String get protoXb36 => '엔진이 기권하고 패배';

  @override
  String get protoXb37 => '결과 주장; 수 대신이면 거짓 주장으로 패배';

  @override
  String get protoXb38 => '무승부 제안; 무시됨';

  @override
  String get protoXb39 => '심판이 인정한 수를 엔진이 거부; 패배';

  @override
  String get protoXb40 => '엔진이 모르는 명령; 무시됨';

  @override
  String get protoXb41 => 'hint에 대한 응답';

  @override
  String get protoXb42 => '사용자에게 보내는 메시지와 질문';

  @override
  String get protoXb43 => '체스 서버의 메시지';

  @override
  String get protoXb44 => 'GUI용 보드 강조와 변형 설정';

  @override
  String get protoXb45 => '1: 엔진이 ping에 응답';

  @override
  String get protoXb46 => '1: edit 대신 setboard';

  @override
  String get protoXb47 => '1: 수가 usermove MOVE로 옴';

  @override
  String get protoXb48 => '1: 수를 양방향 SAN으로';

  @override
  String get protoXb49 => '엔진 이름';

  @override
  String get protoXb50 => '옵션 하나, 예: Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: 게임마다 새 프로세스';

  @override
  String get protoXb52 => '0: 더 기다림, 1: feature 완료';

  @override
  String get protoXb53 => '0: time과 otim 없음; Akhara는 그래도 보냄';

  @override
  String get protoXb54 => '엔진이 이 명령 중 무엇을 아는지';

  @override
  String get protoXb55 => 'white/black, ics, name을 원하는지';

  @override
  String get protoXb56 => '엔진이 기대하는 신호';

  @override
  String get protoXb57 => '엔진이 두는 변형';

  @override
  String get protoXb58 => '엔진이 어떤 설정을 받는지';

  @override
  String get protoXb59 => '엔진이 이 확장을 아는지';

  @override
  String get evalWhiteBetter => '백 우세';

  @override
  String get evalBlackBetter => '흑 우세';

  @override
  String get evalLevel => '균형';

  @override
  String evalDepth(int depth) {
    return '깊이 $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds초';
  }

  @override
  String get about => '정보';

  @override
  String get aboutLicenseTitle => '라이선스';

  @override
  String get aboutLicenseBody =>
      'Akhara는 GNU General Public License 버전 3에 따른 자유 소프트웨어입니다. 사용하고, 연구하고, 공유하고, 수정할 수 있으며, 복사본과 수정된 버전도 같은 라이선스를 따릅니다. 어떠한 보증도 제공되지 않습니다.';

  @override
  String get thirdPartyLicenses => '서드파티 라이선스';

  @override
  String get contributors => '기여자';

  @override
  String get contributorAuthor => '제작자';

  @override
  String get contributorNotation => '움직이지 않은 폰과 승진의 FEN 표기';

  @override
  String get contributorFairyStockfish => '심판에 내장된 Fairy-Stockfish';

  @override
  String get contributorConsultant => '자문';

  @override
  String get reportProblem => '문제 신고';

  @override
  String reportProblemBody(String address) {
    return '$address(으)로 무엇을 했는지, 무슨 일이 일어났는지, 무엇을 기대했는지 적어 보내 주세요. 대국 중에 일어났다면 그 PGN도 보내 주세요. \'PGN과 함께 쓰기\'는 마지막 토너먼트의 대국을 메일에 넣습니다. 또는 \'PGN 저장\'으로 저장한 파일을 첨부하세요.';
  }

  @override
  String get writeLetter => '메일 쓰기';

  @override
  String get writeLetterWithPgn => 'PGN과 함께 쓰기';

  @override
  String get mailBodyTemplate => '내가 한 일:\n\n일어난 일:\n\n기대한 것:\n';

  @override
  String get mailPgnInClipboard =>
      'PGN이 메일에 넣기에 너무 깁니다. 클립보드에 있으니 \'PGN:\' 아래에 붙여 넣으세요.';

  @override
  String mailNoClient(String address) {
    return '메일 앱이 열리지 않았습니다. 주소 $address를 클립보드에 복사했습니다.';
  }

  @override
  String get endCheckmate => '체크메이트';

  @override
  String endResignAdjudicated(String engine) {
    return '판정: $engine 엔진이 패배한 형세로 보고함';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine 엔진이 규칙에 없는 수를 둠: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine 엔진의 시간 초과';
  }

  @override
  String endFailure(String engine) {
    return '$engine 엔진이 작동을 멈춤';
  }

  @override
  String endResigned(String engine) {
    return '$engine 엔진이 기권함';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine 엔진이 규칙에 맞지 않는 결과를 주장함: $claim';
  }

  @override
  String get endVariantRule => '이 게임 고유의 규칙';

  @override
  String get causeFirstMove => '첫 수에서 실패했습니다. 이 게임이나 이 시작 위치를 모르는 엔진일 수 있습니다.';

  @override
  String get causeIllegal => '대개 이 게임에 맞지 않는 설정이거나 엔진의 버그입니다.';

  @override
  String get causeTime => '몇 밀리초만 늦는다면 시간 여유를 늘리세요.';

  @override
  String get causeFailure => '엔진의 명령과 파일을 확인하세요.';

  @override
  String get causeFalseClaim => '엔진이 이 게임의 규칙을 Akhara와 다르게 계산합니다.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine 엔진이 두는 게임 목록에 $game 게임이 없습니다.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine 엔진은 $game 대신 $value(으)로 설정되어 있습니다. 엔진 설정에서 변형을 확인하세요.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine 엔진은 Chess960 캐슬링을 모릅니다(UCI_Chess960 옵션 없음).';
  }

  @override
  String warnFailures(String ending) {
    return '두 번 연속 실패: $ending.';
  }

  @override
  String get warnHeld => '토너먼트를 재개할까요, 중지할까요?';

  @override
  String get tryIt => '체험하기';

  @override
  String get mode => '모드';

  @override
  String get modeQuick => '빠른 대결';

  @override
  String get modeExact => '정밀 비교';

  @override
  String get modeNewVersion => '새 버전';

  @override
  String get modeQuickHint => '엔진 쌍마다 네 판을 한 판씩 둡니다. 누가 더 잘 두는지 지켜보세요.';

  @override
  String get modeExactHint => '쌍마다 200판: 실력 차이를 약 ±40 Elo 정확도로 잽니다.';

  @override
  String get modeNewVersionHint =>
      '엔진 두 개, 새 버전을 첫 번째로: 답이 분명해지면 대결이 저절로 끝납니다.';

  @override
  String get modeOwnHint => '직접 정한 설정입니다. 모드를 고르면 라운드, 판정, SPRT가 바뀝니다.';

  @override
  String get advanced => '고급';

  @override
  String get advancedHint => '판정, SPRT, 시간 여유, PGN 파일';

  @override
  String get openingsBuiltIn => '내장 오프닝';

  @override
  String get openingsPieces17 => '17가지 기물의 진형';

  @override
  String get openingsHint =>
      '각 오프닝은 색을 바꿔 두 번 둡니다. 오프닝이 없으면 엔진은 같은 판을 되풀이하기 쉽습니다.';

  @override
  String get openingsNone =>
      '이 게임에는 내장 오프닝이 없습니다. 파일이 없으면 엔진은 같은 판을 되풀이하기 쉽습니다.';

  @override
  String get problemEngineTimeControl =>
      '엔진 개별 시간 제한이 잘못되었습니다. 초 + 증가를 소수점으로 적으세요. 예: 10+0.1.';

  @override
  String get problemTimeControl => '시간 제한: 초 + 증가를 소수점으로 적으세요. 예: 10+0.1.';

  @override
  String get problemSeed => '시드: 19자리 이하의 정수 또는 빈칸.';

  @override
  String get problemOpeningsFile => '오프닝: 있는 파일이나 다른 오프닝을 고르세요.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0은 elo1보다 작아야 하고, alpha와 beta는 0과 0.5 사이여야 합니다.';

  @override
  String estimate(String games, String time) {
    return '대국: $games · 약 $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return '대국: 최대 $games · 길어도 약 $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n초';
  }

  @override
  String durationMinutes(String n) {
    return '$n분';
  }

  @override
  String durationHours(String n) {
    return '$n시간';
  }

  @override
  String durationDays(String n) {
    return '$n일';
  }

  @override
  String get history => '기록';

  @override
  String get historyEmpty => '아직 토너먼트가 없습니다. 토너먼트는 첫 대국이 끝날 때부터 여기에 보관됩니다.';

  @override
  String get historyError => '토너먼트를 저장하지 못했습니다';

  @override
  String get removeTournamentTitle => '토너먼트를 삭제할까요?';

  @override
  String removeTournamentMessage(String date) {
    return '$date 토너먼트와 그 대국이 삭제됩니다.';
  }

  @override
  String get statusInterrupted => '중단됨';

  @override
  String get guideLiveResultsFour =>
      '메인 메뉴의 기록은 모든 토너먼트를 순위표, 설정, 대국과 함께 보관합니다. 앱을 닫아도 남습니다.';

  @override
  String get limitClock => '시계';

  @override
  String get limitNodes => '수당 노드 수';

  @override
  String get limitNodesHint =>
      '시계 없음: 각 엔진이 한 수마다 이만큼의 국면을 탐색하므로 결과가 컴퓨터 부하에 좌우되지 않습니다. UCI 엔진만 가능합니다.';

  @override
  String nodesValue(String nodes) {
    return '수당 $nodes 노드';
  }

  @override
  String estimateGames(String games) {
    return '대국: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return '대국: 최대 $games';
  }

  @override
  String get problemNodesNeedUci =>
      '수당 노드 수에는 UCI 엔진이 필요합니다. xboard에는 이 제한이 없습니다. 시계를 선택하세요.';

  @override
  String warnPgnUnwritten(String file) {
    return '$file에 쓸 수 없습니다. 디스크가 가득 찼나요? 대국은 보관되며 쓸 수 있게 되는 대로 저장됩니다.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file이(가) 불완전합니다. 마지막 대국을 쓰지 못했습니다. 아래 버튼이나 기록에서 PGN을 저장하세요.';
  }
}
