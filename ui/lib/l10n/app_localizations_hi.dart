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

  @override
  String get skipOnboarding => 'छोड़ें';

  @override
  String get onboardingTabOverview => 'सारांश';

  @override
  String get onboardingTabPieces => 'मोहरे';

  @override
  String get onboardingSectionsLabel => 'खंड';

  @override
  String get onboardingOverviewHighlightsTitle => 'क्या उम्मीद करें';

  @override
  String get onboardingPieceKnightLeaps => 'घोड़े की छलाँग';

  @override
  String get rulesAtAGlance => 'नियम एक नज़र में';

  @override
  String get learnAkhara => 'Akhara को जानें';

  @override
  String get guideFeaturePieces => '17 मोहरे';

  @override
  String get guideFeatureEngines => 'UCI इंजन';

  @override
  String get guideFeatureLive => 'लाइव तालिका';

  @override
  String get guideOverviewTitle =>
      'एक अखाड़ा जहाँ शतरंज इंजन आपस में खेलते हैं।';

  @override
  String get guideOverviewBody =>
      'Akhara 17 मोहरों के आधार पर UCI इंजनों के बीच मुकाबले और टूर्नामेंट चलाता है; वह ख़ुद नहीं खेलता। निर्णायक हर चाल जाँचता है, और आप खेल लाइव देखते हैं और उन्हें PGN में सहेजते हैं।';

  @override
  String get guideHighlightOne =>
      'इंजन में किसी इंजन को एक बार जोड़ें: Akhara उसके UCI विकल्प पढ़ता है और आपकी सेटिंग याद रखता है।';

  @override
  String get guideHighlightTwo =>
      'टूर्नामेंट में राउंड रॉबिन या गौंटलेट तैयार करें और शुरू करें दबाएँ।';

  @override
  String get guideHighlightThree =>
      'लाइव खेल में हर खेल देखें: बोर्ड, घड़ियाँ, Elo के साथ तालिका, और सहेजने के लिए PGN।';

  @override
  String get guidePiecesTitle => 'तीन सरल हिस्सों से बने सत्रह मोहरे।';

  @override
  String get guidePiecesBody =>
      'सीधी दिशा में मोहरा बिल्कुल नहीं चलता, एक घर (W) या कितनी भी दूर (R) चलता है; तिरछे बिल्कुल नहीं, एक घर (F) या कितनी भी दूर (B); और घोड़े की तरह कूदता है (N) या नहीं। 3 × 3 × 2 − 1 = 17: राजा, वज़ीर, हाथी, ऊँट और घोड़ा, और बारह और।';

  @override
  String get guidePieceOrthStep => 'सीधी दिशा में एक घर (W)';

  @override
  String get guidePieceOrthSlide => 'सीधी दिशा में कितनी भी दूर (R)';

  @override
  String get guidePieceDiagStep => 'तिरछे एक घर (F)';

  @override
  String get guidePieceDiagSlide => 'तिरछे कितनी भी दूर (B)';

  @override
  String get guidePieceKnight => 'घोड़े की तरह कूदता है (N)';

  @override
  String get guidePieceRoyal => 'शाही: इसे कभी शह में नहीं छोड़ा जा सकता';

  @override
  String guidePieceLetter(String letter) {
    return 'FEN अक्षर $letter';
  }

  @override
  String get guideStepsAndSlides => 'एक घर और लंबी चालें';

  @override
  String get guideRuleOne =>
      'बाकी शतरंज के नियम: शह, मात, स्टेलमेट और दोहराव हमेशा की तरह।';

  @override
  String get guideRuleTwo =>
      'जो पक्ष पारंपरिक सेना से शुरू नहीं करता, वह वैरिएंट नियमों से खेलता है: कैसलिंग नहीं, प्यादे A, C और M में भी बदल सकते हैं, और हर प्यादा किसी भी पंक्ति से एक बार दो घर चल सकता है।';

  @override
  String get guideRuleThree =>
      'प्यादे कभी नौ नए मोहरों में नहीं बदलते; जब वे बोर्ड पर हों, पचास चालों और अपर्याप्त सामग्री के नियम लागू नहीं होते।';

  @override
  String get guideEnginesTitle =>
      'इंजन एक बार जोड़ें, हर टूर्नामेंट में इस्तेमाल करें।';

  @override
  String get guideEnginesBody =>
      'इंजन एक प्रोग्राम है जो UCI बोलता है। Akhara उसे अलग प्रोसेस में चलाता है, उसके विकल्प पढ़ता है, आपके बदले हुए भेजता है और विफल होने पर उसे बदल देता है।';

  @override
  String get guideEnginesStepsTitle => 'इंजन जोड़ना';

  @override
  String get guideEnginesStepOne =>
      'इंजन जोड़ें दबाएँ और नाम व कमांड भरें: प्रोग्राम और उसके तर्क, और ज़रूरत हो तो एक कार्य फ़ोल्डर।';

  @override
  String get guideEnginesStepTwo =>
      'इंजन से विकल्प पढ़ें दबाएँ: उसके UCI विकल्प नीचे दिखते हैं, और आपके बदले हुए * से चिह्नित होते हैं।';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish 17 मोहरे एक वैरिएंट फ़ाइल से सीखता है: VariantPath में akhara17.ini और UCI_Variant में akhara17 डालें, फिर विकल्प दोबारा पढ़ें।';

  @override
  String get guideEnginesStepFour =>
      'इंजन का अपना समय नियंत्रण हो सकता है, वह हर खेल में नए सिरे से शुरू हो सकता है, या NNUE बंद करके अपने नाम से खेल सकता है।';

  @override
  String get guideTournamentTitle => 'दो चरणों में टूर्नामेंट।';

  @override
  String get guideTournamentBody =>
      'पहले प्रारूप और खेलने वाले इंजन, फिर खेल सेटिंग। तैयारी पूरी होते ही शुरू करें सुनहरा हो जाता है।';

  @override
  String get guideTournamentEnginesTitle => 'प्रारूप और इंजन';

  @override
  String get guideTournamentEnginesOne =>
      'राउंड रॉबिन: हर इंजन हर दूसरे से खेलता है। गौंटलेट: पहला इंजन बाकी हर इंजन से खेलता है।';

  @override
  String get guideTournamentEnginesTwo =>
      'किसी इंजन को जोड़ने या हटाने के लिए उसे टैप करें। गियर सूची के पास उसकी सेटिंग खोलता है; कॉपी बटन दूसरी सेटिंग के साथ, जैसे बिना NNUE, दूसरा इंजन जोड़ता है।';

  @override
  String get guideTournamentGamesOne => 'राउंड, और एक साथ कितने खेल चलें।';

  @override
  String get guideTournamentGamesTwo =>
      'समय नियंत्रण सेकंड + वृद्धि में, जैसे 10+0.1।';

  @override
  String get guideTournamentGamesThree =>
      'ओपनिंग FEN या EPD फ़ाइल से, क्रम में या सीड से फेंटकर; खाली हो तो पारंपरिक शुरुआत।';

  @override
  String get guideTournamentGamesFour =>
      'निर्णय साफ़ खेलों को जल्दी ख़त्म करता है: कुछ चालों तक आकलन मेल खाएँ तो ड्रॉ या हार मानना।';

  @override
  String get guideTournamentGamesFive =>
      'दो इंजनों के साथ SPRT परीक्षण का निर्णय होते ही मुकाबला रोक देता है।';

  @override
  String get guideLiveTitle => 'हर खेल को चलते हुए देखें।';

  @override
  String get guideLiveBody =>
      'लाइव खेल चल रहा टूर्नामेंट दिखाता है: चुने हुए खेल का बोर्ड, दोनों घड़ियाँ, चालें, और बदलती तालिका।';

  @override
  String get guideLiveResultsTitle => 'तालिका और नतीजे';

  @override
  String get guideLiveResultsOne =>
      'तालिका अंक, जीत-ड्रॉ-हार और त्रुटि सहित Elo देती है; SPRT में एक पट्टी दिखाती है कि परीक्षण कितना आगे बढ़ा।';

  @override
  String get guideLiveResultsTwo =>
      'ख़त्म हुए खेल एक तालिका में जमा होते हैं; बोर्ड पर दोबारा देखने के लिए किसी को टैप करें।';

  @override
  String get guideLiveResultsThree =>
      'रोकें बटन टूर्नामेंट को थामते और ख़त्म करते हैं; PGN सहेजें ख़त्म हुए खेल रखता है।';

  @override
  String get guideLiveKeysTitle => 'कीबोर्ड';

  @override
  String get guideLiveKeysOne =>
      '← और → से चालें आगे-पीछे करें; Home और End शुरुआत और आख़िरी चाल पर ले जाते हैं।';

  @override
  String get guideLiveKeysTwo =>
      'स्पेस बोर्ड को मौजूदा चाल पर रोकता है, या फिर से खेल के साथ चलता है।';
}
