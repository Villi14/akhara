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
}
