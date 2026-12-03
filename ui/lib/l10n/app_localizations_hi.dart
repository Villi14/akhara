// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get boardSection => 'बोर्ड';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get classic => 'क्लासिक';

  @override
  String get contrast => 'कंट्रास्ट';

  @override
  String get cream => 'क्रीम';

  @override
  String get docs => 'दस्तावेज़';

  @override
  String get emerald => 'पन्ना';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystemDefault => 'सिस्टम की भाषा';

  @override
  String get lavender => 'लैवेंडर';

  @override
  String get mahogany => 'महोगनी';

  @override
  String get mainMenuGames => 'बाज़ियाँ';

  @override
  String get midnight => 'आधी रात';

  @override
  String get mint => 'पुदीना';

  @override
  String get mist => 'धुंध';

  @override
  String get moveHistoryTitle => 'चालों का इतिहास';

  @override
  String get moveListEmpty => 'चालें यहाँ दिखेंगी';

  @override
  String get ocean => 'समंदर';

  @override
  String get options => 'विकल्प';

  @override
  String get paper => 'काग़ज़';

  @override
  String get quickSelect => 'झटपट चयन';

  @override
  String get reset => 'रीसेट';

  @override
  String get resetAllSettings => 'सभी सेटिंग्स रीसेट करें';

  @override
  String get resetSettingsMessage =>
      'क्या आप वाकई सभी सेटिंग्स डिफ़ॉल्ट पर लौटाना चाहते हैं?';

  @override
  String get resetSettingsTitle => 'सेटिंग्स रीसेट करें?';

  @override
  String get rosewood => 'शीशम';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get sky => 'आकाश';

  @override
  String get slate => 'स्लेट';

  @override
  String get uiSection => 'इंटरफ़ेस';

  @override
  String get walnut => 'अख़रोट';

  @override
  String get wood => 'ओक';

  @override
  String get engines => 'इंजन';

  @override
  String get engine => 'इंजन';

  @override
  String get tournament => 'टूर्नामेंट';

  @override
  String get liveGames => 'लाइव खेल';

  @override
  String get addEngine => 'इंजन जोड़ें';

  @override
  String get noEnginesYet => 'अभी कोई इंजन नहीं: «इंजन जोड़ें» से एक जोड़ें।';

  @override
  String get selectEngineHint => 'बदलने के लिए बाईं ओर एक इंजन चुनें।';

  @override
  String get noCommand => 'कोई कमांड नहीं';

  @override
  String get engineName => 'नाम';

  @override
  String get engineCommand => 'कमांड (प्रोग्राम और आर्गुमेंट)';

  @override
  String get engineDirectory => 'कार्य फ़ोल्डर';

  @override
  String get engineOwnTimeControl => 'अपना समय नियंत्रण';

  @override
  String get engineOwnTimeControlHint =>
      'सेकंड + वृद्धि; खाली = टूर्नामेंट वाला';

  @override
  String get engineRestart => 'हर खेल में नई प्रक्रिया';

  @override
  String get engineRestartSubtitle => 'हर खेल के लिए इंजन नए सिरे से चलाएँ';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'चालू';

  @override
  String nnueOffSubtitle(String name) {
    return 'बंद: «$name» के रूप में खेलता है';
  }

  @override
  String get readOptions => 'इंजन से विकल्प पढ़ें';

  @override
  String get readOptionsAgain => 'विकल्प फिर से पढ़ें';

  @override
  String get readingOptions => 'विकल्प पढ़े जा रहे हैं…';

  @override
  String get uciOptions => 'UCI विकल्प';

  @override
  String get uciOptionsHint =>
      'बदले गए विकल्प (*) इंजन को भेजे जाते हैं। VariantPath बदलने के बाद विकल्प फिर से पढ़ें।';

  @override
  String get remove => 'हटाएँ';

  @override
  String get removeEngineTitle => 'इंजन हटाएँ?';

  @override
  String removeEngineMessage(String name) {
    return '$name सूची और टूर्नामेंट से हटा दिया जाएगा।';
  }

  @override
  String get choose => 'चुनें…';

  @override
  String get akharaBinary => 'akhara प्रोग्राम';

  @override
  String get akharaBinaryAutomatic => 'खाली = अपने आप खोजा जाएगा';

  @override
  String akharaUsing(String path) {
    return '$path उपयोग में';
  }

  @override
  String get akharaNotFound => 'नहीं मिला: akhara प्रोग्राम चुनें';

  @override
  String get playingEngines => 'खेल के क्रम में इंजन';

  @override
  String get playingEnginesHint =>
      'जोड़ने या हटाने के लिए इंजन पर टैप करें। गियर उसकी सेटिंग खोलता है; कॉपी बटन अलग सेटिंग के लिए दूसरा इंजन जोड़ता है।';

  @override
  String get noEnginesForTournament =>
      'अभी कोई इंजन नहीं: उन्हें इंजन में जोड़ें।';

  @override
  String ownTimeControlValue(String tc) {
    return 'अपना समय नियंत्रण $tc';
  }

  @override
  String get format => 'प्रारूप';

  @override
  String get roundRobin => 'राउंड रॉबिन';

  @override
  String get gauntlet => 'गौंटलेट';

  @override
  String get roundRobinHint => 'हर इंजन हर दूसरे इंजन से खेलता है।';

  @override
  String get gauntletHint =>
      'पहला इंजन बाकी हर इंजन से खेलता है; बाकी आपस में नहीं खेलते।';

  @override
  String get next => 'आगे';

  @override
  String get gameSettings => 'खेल सेटिंग';

  @override
  String get games => 'बाज़ियाँ';

  @override
  String get engineSettingsHint =>
      'इंजन को यहाँ सेट करने के लिए उसके गियर पर टैप करें: ताकत, NNUE, अन्य विकल्प।';

  @override
  String get rounds => 'राउंड';

  @override
  String get gamesAtOnce => 'एक साथ खेल';

  @override
  String get event => 'आयोजन';

  @override
  String get time => 'समय';

  @override
  String get timeControl => 'समय नियंत्रण';

  @override
  String get timeControlHint => 'सेकंड + वृद्धि, जैसे 10+0.1';

  @override
  String get timeMargin => 'अतिरिक्त समय (ms)';

  @override
  String get openings => 'ओपनिंग';

  @override
  String get openingsFile => 'FEN / EPD फ़ाइल';

  @override
  String get openingsFileHint => 'खाली = सामान्य प्रारंभिक स्थिति';

  @override
  String get randomOrder => 'यादृच्छिक क्रम';

  @override
  String get randomOrderSubtitle => 'सीड से ओपनिंग एक बार फेंटें';

  @override
  String get seed => 'सीड';

  @override
  String get seedHint => 'खाली = यादृच्छिक';

  @override
  String get adjudication => 'निर्णय';

  @override
  String get adjudicationHint => '0 = बंद। मूल्यांकन प्यादे के सौवें भाग में।';

  @override
  String get drawFromMove => 'इस चाल से ड्रॉ';

  @override
  String get drawMoves => 'ड्रॉ: चालें';

  @override
  String get drawScore => 'ड्रॉ: |मूल्यांकन|';

  @override
  String get resignMoves => 'हार मानना: चालें';

  @override
  String get resignScore => 'हार मानना: मूल्यांकन';

  @override
  String get maxMoves => 'अधिकतम चालें';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'दो इंजन; राउंड ऊपरी सीमा हैं';

  @override
  String get pgnFile => 'खेल यहाँ जोड़ें';

  @override
  String get pgnFileHint => 'खाली = कहीं नहीं; लाइव खेल भी इन्हें सहेज सकता है';

  @override
  String get tournamentRunning => 'एक टूर्नामेंट चल रहा है।';

  @override
  String get problemNoAkhara =>
      'akhara प्रोग्राम नहीं मिला: सेटिंग्स में उसका पथ दें।';

  @override
  String get problemTooFewEngines => 'कम से कम दो इंजन चुनें।';

  @override
  String get problemSameName => 'दो चुने गए इंजनों का नाम एक जैसा है।';

  @override
  String get problemSprtNeedsTwo => 'SPRT के लिए ठीक दो इंजन चाहिए।';

  @override
  String get noTournamentYet =>
      'अभी कोई टूर्नामेंट नहीं: टूर्नामेंट में एक बनाएँ।';

  @override
  String get statusRunning => 'चल रहा है';

  @override
  String get statusStarting => 'शुरू हो रहा है';

  @override
  String get statusFinished => 'समाप्त';

  @override
  String get statusStopped => 'रोका गया';

  @override
  String get statusPaused => 'रुका हुआ';

  @override
  String get statusFailed => 'विफल';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total खेल';
  }

  @override
  String seedValue(int seed) {
    return 'सीड $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'खेल $number · राउंड $round';
  }

  @override
  String get startPosition => 'प्रारंभिक स्थिति';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'चाल $number: $san ($ms ms)';
  }

  @override
  String get standings => 'तालिका';

  @override
  String get pointsShort => 'अंक';

  @override
  String get winDrawLossShort => 'जी-ड्र-हा';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis स्वीकृत';
  }

  @override
  String get finishedGames => 'खेले गए खेल';

  @override
  String get stop => 'रोकें';

  @override
  String get pauseTournament => 'रोकें';

  @override
  String get resumeTournament => 'फिर शुरू करें';

  @override
  String get savePgn => 'PGN सहेजें';

  @override
  String get startTournament => 'शुरू करें';
}
