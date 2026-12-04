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
  String get engineOwnTimeControlHint => '초 + 추가 시간; 비우면 토너먼트 설정';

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
  String get guideFeatureEngines => 'UCI 엔진';

  @override
  String get guideFeatureLive => '실시간 순위';

  @override
  String get guideOverviewTitle => '체스 엔진끼리 대국하는 경기장.';

  @override
  String get guideOverviewBody =>
      'Akhara는 17가지 기물을 바탕으로 UCI 엔진 간의 대결과 토너먼트를 진행하며, 직접 두지는 않습니다. 심판이 모든 수를 검사하고, 여러분은 대국을 실시간으로 보고 PGN으로 저장합니다.';

  @override
  String get guideHighlightOne =>
      '엔진은 엔진 화면에서 한 번만 추가하세요. Akhara가 UCI 옵션을 읽고 설정을 기억합니다.';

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
      '엔진은 UCI로 통신하는 프로그램입니다. Akhara는 엔진을 별도 프로세스로 실행하고, 제공하는 옵션을 읽고, 바꾼 옵션을 보내며, 오류가 나면 새로 띄웁니다.';

  @override
  String get guideEnginesStepsTitle => '엔진 추가하기';

  @override
  String get guideEnginesStepOne =>
      '엔진 추가를 누르고 이름과 명령(실행 파일과 인수)을 입력하세요. 필요하면 작업 폴더도 지정합니다.';

  @override
  String get guideEnginesStepTwo =>
      '엔진에서 옵션 읽기를 누르면 UCI 옵션이 아래에 나타나고, 바꾼 옵션에는 *가 붙습니다.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish는 변형 파일에서 17가지 기물을 배웁니다. VariantPath를 akhara17.ini로, UCI_Variant를 akhara17로 설정한 뒤 옵션을 다시 읽으세요.';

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
  String get guideTournamentGamesOne => '라운드 수와 동시에 진행할 대국 수.';

  @override
  String get guideTournamentGamesTwo => '시간 제한은 초 + 증가분, 예: 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      '오프닝은 FEN 또는 EPD 파일에서, 순서대로 또는 시드로 섞어서. 비우면 정통 시작 위치.';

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
}
