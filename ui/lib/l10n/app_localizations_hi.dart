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
  String get piecesSection => 'मोहरे';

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
      'सेकंड + वृद्धि; खाली = टूर्नामेंट वाला · nodes=100000';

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
  String get gameVariant => 'खेल';

  @override
  String get akharaGame => 'Akhara: 17 मोहरे';

  @override
  String get variantHint =>
      'किसी दूसरे खेल का फ़ैसला Fairy-Stockfish के नियम करते हैं; UCI इंजनों को UCI_Variant (और VariantPath) मिलता है, xboard इंजनों को “variant NAME”';

  @override
  String get variantFile => 'वेरिएंट फ़ाइल';

  @override
  String get variantFileHint => 'एक variants.ini; उसके खेल सूची में जुड़ते हैं';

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
  String get sprtGain => 'बढ़त';

  @override
  String get sprtNoRegression => 'गिरावट नहीं';

  @override
  String get sprtGainHint =>
      'क्या पहला इंजन दूसरे से मज़बूत है? ऐसे बदलाव के लिए जिससे ताकत बढ़नी चाहिए।';

  @override
  String get sprtNoRegressionHint =>
      'क्या पहला इंजन दूसरे से कमज़ोर नहीं है? सुधार या सरलीकरण के लिए।';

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
  String get problemMixedProtocols =>
      'सभी इंजन एक ही प्रोटोकॉल बोलें: सभी को UCI या सभी को xboard पर रखें।';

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
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'लाइव तालिका';

  @override
  String get guideOverviewTitle =>
      'एक अखाड़ा जहाँ शतरंज इंजन आपस में खेलते हैं।';

  @override
  String get guideOverviewBody =>
      'Akhara 17 मोहरों के आधार पर या किसी भी Fairy-Stockfish वैरिएंट में UCI या xboard इंजनों के बीच मुकाबले और टूर्नामेंट चलाता है; वह ख़ुद नहीं खेलता। निर्णायक हर चाल जाँचता है — उसमें Fairy-Stockfish बना हुआ है, जो हर वैरिएंट का फ़ैसला उसके अपने नियमों से करता है — और आप खेल लाइव देखते हैं और उन्हें PGN में सहेजते हैं।';

  @override
  String get guideHighlightOne =>
      'इंजन में किसी इंजन को एक बार जोड़ें, UCI या xboard: Akhara उसके विकल्प पढ़ता है और आपकी सेटिंग याद रखता है।';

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
      'इंजन एक प्रोग्राम है जो UCI या xboard बोलता है। Akhara उसे अलग प्रोसेस में चलाता है, उसके विकल्प पढ़ता है, आपके बदले हुए भेजता है और विफल होने पर उसे बदल देता है।';

  @override
  String get guideEnginesStepsTitle => 'इंजन जोड़ना';

  @override
  String get guideEnginesStepOne =>
      'इंजन जोड़ें दबाएँ और इंजन की प्रोग्राम फ़ाइल चुनें: Akhara उसका प्रोटोकॉल (UCI या xboard), नाम और विकल्प खुद पता कर लेता है। तर्क चाहिए हों तो उन्हें कमांड में जोड़ें।';

  @override
  String get guideEnginesStepTwo =>
      'विकल्प (UCI option, xboard feature option) नीचे दिखते हैं, और आपके बदले हुए * से चिह्नित होते हैं। विकल्प फिर से पढ़ें इंजन से दोबारा पूछता है।';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish 17 मोहरे एक वैरिएंट फ़ाइल से सीखता है: VariantPath में akhara17.ini और UCI_Variant में akhara17sides डालें, फिर विकल्प दोबारा पढ़ें। xboard में: VariantPath वैसे ही, और वेरिएंट में akhara17sides।';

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
  String get guideTournamentGamesGame =>
      'खेल: 17 मोहरों का आधार या कोई भी Fairy-Stockfish वैरिएंट, अंतर्निहित या किसी variants.ini से। उसका फ़ैसला Fairy-Stockfish के नियम करते हैं, और इंजनों को खेल बताया जाता है: UCI_Variant और VariantPath, या xboard में variant।';

  @override
  String get guideTournamentGamesOne => 'राउंड, और एक साथ कितने खेल चलें।';

  @override
  String get guideTournamentGamesTwo =>
      'समय नियंत्रण सेकंड + वृद्धि में, जैसे 10+0.1।';

  @override
  String get guideTournamentGamesThree =>
      'ओपनिंग: अंतर्निहित, 17 मोहरों की जमावटें, या FEN या EPD फ़ाइल, क्रम में या सीड से फेंटकर।';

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

  @override
  String get engineProtocol => 'प्रोटोकॉल';

  @override
  String get engineVariant => 'वेरिएंट';

  @override
  String get engineVariantHint =>
      'xboard: हर खेल से पहले “variant NAME” के रूप में भेजा जाता है';

  @override
  String get onboardingTabProtocols => 'प्रोटोकॉल';

  @override
  String get guideProtocolsTitle => 'Akhara और इंजन के बीच के कमांड।';

  @override
  String get guideProtocolsBody =>
      'हर इंजन अपनी प्रोटोकॉल सेटिंग के अनुसार UCI या xboard (CECP) बोलता है; चालें दोनों ओर निर्देशांकों में लिखी जाती हैं (e2e4, e7e8q, e1g1)। दोनों प्रोटोकॉल के सभी कमांड: भरा बिंदु — Akhara इसका उपयोग करता है, खाली — नहीं।';

  @override
  String get guideTermsTab => 'शब्दावली';

  @override
  String get guideTermsTitle => 'इंजन मुकाबलों के शब्द, सरल भाषा में।';

  @override
  String get guideTermsBody =>
      'सेटिंग्स, तालिका और परीक्षण की पट्टी का अर्थ, और शतरंज के वे नियम जिनसे खेल समाप्त होता है।';

  @override
  String get termSprt =>
      'अनुक्रमिक प्रायिकता अनुपात परीक्षण: दो इंजनों का मुकाबला, जो तय संख्या में खेलों के बाद नहीं, बल्कि परिणाम स्पष्ट होते ही रुक जाता है।';

  @override
  String get termHypotheses =>
      'वे दो उत्तर जिनमें से परीक्षण चुनता है। H0: पहला इंजन दूसरे से केवल elo0 जितना मज़बूत है; H1: elo1 जितना।';

  @override
  String get termBounds =>
      'पहले इंजन के लिए Elo में सीमाएँ। [0, 5] पूछता है कि नया संस्करण बेहतर हुआ या नहीं; [-5, 0] पूछता है कि वह कमज़ोर तो नहीं। सीमाएँ जितनी पास, उतने अधिक खेल चाहिए।';

  @override
  String get termErrors =>
      'गलत निर्णय की स्वीकृत संभावनाएँ: alpha, H0 सही होने पर H1 मानना; beta, H1 सही होने पर H0 मानना। 0.05 यानी 5%।';

  @override
  String get termLlr =>
      'लॉग-संभाविता अनुपात: खेल H0 के मुकाबले H1 का कितना समर्थन करते हैं। ऊपरी सीमा पर H1 और निचली पर H0 स्वीकार होता है; alpha और beta 0.05 हों तो ये ±2.94 हैं। लाइव खेल की पट्टी इसे दिखाती है।';

  @override
  String get termRounds =>
      'SPRT में मुकाबले की अधिकतम लंबाई। सीमा तक पहुँचने से पहले ये समाप्त हो जाएँ, तो परीक्षण का कोई निर्णय नहीं होता।';

  @override
  String get termElo =>
      'स्कोर से निकाला गया ताकत का अंतर: 0 यानी बराबर 50%, +100 लगभग 64%, +200 लगभग 76%। तालिका में, इस टूर्नामेंट के प्रतिद्वंद्वियों की तुलना में।';

  @override
  String get termMargin =>
      '95% विश्वास पर Elo की त्रुटि। जब तक यह स्वयं Elo से बड़ी है, परिणाम नहीं बताता कि कौन मज़बूत है।';

  @override
  String get termWdl => 'जीत, ड्रॉ और हार। जीत का 1 अंक, ड्रॉ का ½।';

  @override
  String get termLos =>
      'श्रेष्ठता की संभावना: जीत और हार के आधार पर इंजन के अपने प्रतिद्वंद्वियों से मज़बूत होने की संभावना। इसे akhara की कमांड लाइन दिखाती है।';

  @override
  String get termTimeControl =>
      'हर इंजन का समय। 10+0.1 यानी खेल के लिए 10 सेकंड और हर चाल पर 0.1 सेकंड और।';

  @override
  String get termTimeMargin =>
      'समय से हारने से पहले इंजन अपनी घड़ी से कितना आगे जा सकता है।';

  @override
  String get termOpenings =>
      'वे स्थितियाँ जिनसे खेल शुरू होते हैं, ताकि खेल अलग-अलग हों। हर एक रंग बदलकर दो बार खेली जाती है, इसलिए किसी इंजन को लाभ नहीं मिलता।';

  @override
  String get termAdjudication =>
      'इंजनों के अपने मूल्यांकन से खेल जल्दी समाप्त करना: दोनों बराबरी देखें तो ड्रॉ, जो अपनी स्थिति हारी हुई माने उसकी हार।';

  @override
  String get termCp =>
      'सेंटीपॉन, प्यादे का सौवाँ हिस्सा: 150 का मूल्यांकन डेढ़ प्यादे की बढ़त है।';

  @override
  String get termNnue =>
      'एक छोटा न्यूरल नेटवर्क जिससे इंजन प्रोसेसर पर स्थितियों का मूल्यांकन करता है। इसके बिना इंजन हाथ से लिखा मूल्यांकन इस्तेमाल करता है, यदि उसके पास हो।';

  @override
  String get termDepthName => 'गहराई';

  @override
  String get termDepth =>
      'इंजन ने कितनी अर्ध-चालें आगे तक गणना की। अर्ध-चाल एक पक्ष की चाल है।';

  @override
  String get termFen =>
      'एक पंक्ति के पाठ में स्थिति: मोहरे, किसकी चाल है, कैसलिंग के अधिकार। EPD वही है, टिप्पणियों के साथ, ओपनिंग की सूचियों के लिए।';

  @override
  String get termPgn =>
      'खेलों का पाठ प्रारूप: खिलाड़ी, परिणाम और चालें। हर शतरंज प्रोग्राम इसे पढ़ता है।';

  @override
  String get termsChessTitle => 'शतरंज के नियम';

  @override
  String get termStalemateName => 'स्टेलमेट';

  @override
  String get termStalemate =>
      'जिसकी चाल है उसके पास कोई वैध चाल नहीं और उसे शह भी नहीं: ड्रॉ।';

  @override
  String get termRepetitionName => 'तीन बार दोहराव';

  @override
  String get termRepetition => 'वही स्थिति तीसरी बार आती है: ड्रॉ।';

  @override
  String get termFiftyName => 'पचास चालों का नियम';

  @override
  String get termFifty =>
      'दोनों पक्षों की पचास-पचास चालें बिना किसी मोहरे को मारे और बिना प्यादा चले: ड्रॉ।';

  @override
  String get termMaterialName => 'अपर्याप्त सामग्री';

  @override
  String get termMaterial =>
      'किसी पक्ष के पास मात देने लायक मोहरे नहीं बचे, जैसे राजा बनाम राजा: ड्रॉ।';

  @override
  String get termPromotionName => 'पदोन्नति';

  @override
  String get termPromotion =>
      'अंतिम पंक्ति पर पहुँचा प्यादा दूसरा मोहरा बन जाता है।';

  @override
  String get termCastlingName => 'कैसलिंग';

  @override
  String get termCastling =>
      'राजा और हाथी एक साथ चलते हैं, यदि दोनों पहले न चले हों, बीच में कुछ न हो और राजा शह वाले घर से न गुज़रे।';

  @override
  String get termEnPassantName => 'एन पासां';

  @override
  String get termEnPassant =>
      'जो प्यादा अभी दो घर चला है, उसे ऐसे मारा जा सकता है मानो वह एक घर चला हो, पर केवल ठीक अगली चाल में।';

  @override
  String get protoUciToEngine => 'UCI: इंजन को';

  @override
  String get protoUciFromEngine => 'UCI: इंजन से';

  @override
  String get protoXboardToEngine => 'xboard: इंजन को';

  @override
  String get protoXboardFromEngine => 'xboard: इंजन से';

  @override
  String get protoXboardFeatures => 'xboard: features (सुविधाएँ)';

  @override
  String get protoUci1 =>
      'UCI पर जाएँ; इंजन id, option और uciok से उत्तर देता है';

  @override
  String get protoUci2 => 'इंजन से अतिरिक्त जानकारी';

  @override
  String get protoUci3 => 'इंजन के तैयार होने की प्रतीक्षा (readyok)';

  @override
  String get protoUci4 => 'विकल्प सेट करें; Akhara आपके बदले हुए भेजता है';

  @override
  String get protoUci5 => 'सुरक्षित इंजन का पंजीकरण';

  @override
  String get protoUci6 => 'अगली स्थिति नए खेल की है';

  @override
  String get protoUci7 => 'स्थिति; Akhara fen और शुरू से सभी चालें भेजता है';

  @override
  String get protoUci8 =>
      'दोनों घड़ियों और इंक्रीमेंट के साथ खोज, मिलीसेकंड में';

  @override
  String get protoUci9 => 'अगले समय नियंत्रण तक चालें';

  @override
  String get protoUci10 => 'गहराई, नोड संख्या या मात तक खोज';

  @override
  String get protoUci11 => 'ठीक इतनी देर खोज';

  @override
  String get protoUci12 => 'stop तक खोज';

  @override
  String get protoUci13 => 'केवल इन चालों में खोज';

  @override
  String get protoUci14 => 'प्रतिद्वंद्वी के समय में सोचना';

  @override
  String get protoUci15 => 'खोज अभी रोकें';

  @override
  String get protoUci16 => 'प्रतिद्वंद्वी ने अपेक्षित चाल चली';

  @override
  String get protoUci17 =>
      'बाहर निकलें; Akhara आधे सेकंड बाद प्रोसेस रोक देता है';

  @override
  String get protoUci18 => 'इंजन का नाम और लेखक';

  @override
  String get protoUci19 => 'हैंडशेक का अंत';

  @override
  String get protoUci20 => 'isready का उत्तर';

  @override
  String get protoUci21 => 'विकल्प: check, spin, combo, string या button';

  @override
  String get protoUci22 => 'चाल; रेफ़री उसे जाँचता है';

  @override
  String get protoUci23 => 'अपेक्षित उत्तर; अनदेखा';

  @override
  String get protoUci24 =>
      'मूल्यांकन; निर्णय के लिए चाल से पहले का अंतिम गिना जाता है';

  @override
  String get protoUci25 => 'मूल्यांकन को सीमा चिह्नित करता है; चिह्न अनदेखा';

  @override
  String get protoUci26 => 'खोज की गहराई';

  @override
  String get protoUci27 => 'समय, नोड और गति';

  @override
  String get protoUci28 => 'मुख्य वेरिएशन (एक या अधिक)';

  @override
  String get protoUci29 => 'अभी खोजी जा रही चाल';

  @override
  String get protoUci30 => 'हैश उपयोग, टेबलबेस हिट, CPU भार';

  @override
  String get protoUci31 => 'मुक्त पाठ';

  @override
  String get protoUci32 => 'खंडन और खोजी जा रही लाइनें';

  @override
  String get protoUci33 => 'सुरक्षा और पंजीकरण की स्थिति';

  @override
  String get protoXb1 => 'xboard मोड पर जाएँ';

  @override
  String get protoXb2 =>
      'प्रोटोकॉल संस्करण; Akhara 2 भेजता है और features के लिए 2 सेकंड रुकता है; न मिलें तो संस्करण 1';

  @override
  String get protoXb3 => 'feature का उत्तर; Akhara सभी स्वीकार करता है';

  @override
  String get protoXb4 => 'शुरुआती स्थिति से नया खेल';

  @override
  String get protoXb5 => 'यह वेरिएंट खेलें';

  @override
  String get protoXb6 =>
      'दी गई चालें चलें, सोचें नहीं; Akhara संस्करण 2 के इंजन को यहीं रखता है';

  @override
  String get protoXb7 => 'जिसकी बारी है उसके लिए सोचें और चलें';

  @override
  String get protoXb8 => 'दूसरी ओर से खेलें और प्रतीक्षा करें';

  @override
  String get protoXb9 => 'प्रोटोकॉल 1: बारी और इंजन की ओर तय करें';

  @override
  String get protoXb10 => 'समय नियंत्रण; Akhara level 0 MIN:SS INC भेजता है';

  @override
  String get protoXb11 => 'प्रति चाल निश्चित सेकंड / निश्चित गहराई';

  @override
  String get protoXb12 => 'समय को नोड में गिनें';

  @override
  String get protoXb13 =>
      'अपनी और प्रतिद्वंद्वी की घड़ी सेकंड के सौवें भाग में';

  @override
  String get protoXb14 => 'प्रतिद्वंद्वी की चाल; san=1 के बाद SAN में';

  @override
  String get protoXb15 => 'अभी चलें';

  @override
  String get protoXb16 => 'pong N की प्रतीक्षा';

  @override
  String get protoXb17 => 'प्रतिद्वंद्वी ड्रॉ प्रस्तावित करता है';

  @override
  String get protoXb18 => 'खेल समाप्त';

  @override
  String get protoXb19 =>
      'स्थिति सेट करें; शुरुआत पारंपरिक न हो तो Akhara भेजता है';

  @override
  String get protoXb20 => 'प्रोटोकॉल 1: मोहरा-दर-मोहरा स्थिति जमाएँ';

  @override
  String get protoXb21 => 'संकेत / पुस्तक की चालें';

  @override
  String get protoXb22 => 'एक / दो चालें वापस लें';

  @override
  String get protoXb23 =>
      'प्रतिद्वंद्वी के समय सोचना चालू / बंद; Akhara easy भेजता है';

  @override
  String get protoXb24 => 'सोच का आउटपुट चालू / बंद; Akhara post भेजता है';

  @override
  String get protoXb25 => 'विश्लेषण मोड और उससे बाहर निकलना';

  @override
  String get protoXb26 => 'प्रतिद्वंद्वी और शतरंज सर्वर के बारे में';

  @override
  String get protoXb27 => 'रोकें और जारी रखें';

  @override
  String get protoXb28 => 'मेमोरी, थ्रेड, एंडगेम टेबल';

  @override
  String get protoXb29 =>
      'विकल्प सेट करें; Akhara बदले हुए भेजता है, चेकबॉक्स 1 या 0';

  @override
  String get protoXb30 => 'विश्लेषण और बोर्ड हाइलाइट के अतिरिक्त';

  @override
  String get protoXb31 => 'बाहर निकलें';

  @override
  String get protoXb32 => 'इंजन की सुविधाएँ; नीचे देखें';

  @override
  String get protoXb33 => 'चाल: निर्देशांक, O-O या SAN; Akhara उसे बदलता है';

  @override
  String get protoXb34 =>
      'सोच का आउटपुट: सेंटीपॉन में मूल्यांकन, 100000+N यानी N में मात';

  @override
  String get protoXb35 => 'ping का उत्तर';

  @override
  String get protoXb36 => 'इंजन हार मानता है और हारता है';

  @override
  String get protoXb37 =>
      'परिणाम का दावा; चाल के बजाय हो तो झूठे दावे के रूप में हार';

  @override
  String get protoXb38 => 'ड्रॉ का प्रस्ताव; अनदेखा';

  @override
  String get protoXb39 => 'इंजन रेफ़री द्वारा स्वीकृत चाल ठुकराता है; हार';

  @override
  String get protoXb40 => 'ऐसा कमांड जो इंजन नहीं जानता; अनदेखा';

  @override
  String get protoXb41 => 'hint का उत्तर';

  @override
  String get protoXb42 => 'उपयोगकर्ता के लिए संदेश और प्रश्न';

  @override
  String get protoXb43 => 'शतरंज सर्वर पर संदेश';

  @override
  String get protoXb44 => 'GUI के लिए बोर्ड हाइलाइट और वेरिएंट सेटअप';

  @override
  String get protoXb45 => '1: इंजन ping का उत्तर देता है';

  @override
  String get protoXb46 => '1: edit के बजाय setboard';

  @override
  String get protoXb47 => '1: चालें usermove MOVE के रूप में आती हैं';

  @override
  String get protoXb48 => '1: चालें दोनों ओर SAN में';

  @override
  String get protoXb49 => 'इंजन का नाम';

  @override
  String get protoXb50 => 'एक विकल्प, जैसे Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: हर खेल के लिए नई प्रोसेस';

  @override
  String get protoXb52 => '0: और प्रतीक्षा, 1: features पूर्ण';

  @override
  String get protoXb53 => '0: time और otim नहीं; Akhara फिर भी भेजता है';

  @override
  String get protoXb54 => 'इंजन इनमें से कौन-से कमांड जानता है';

  @override
  String get protoXb55 => 'क्या वह white/black, ics और name चाहता है';

  @override
  String get protoXb56 => 'इंजन जिन सिग्नल की अपेक्षा करता है';

  @override
  String get protoXb57 => 'इंजन जो वेरिएंट खेलता है';

  @override
  String get protoXb58 => 'इंजन इनमें से कौन-सी सेटिंग लेता है';

  @override
  String get protoXb59 => 'क्या इंजन ये अतिरिक्त जानता है';

  @override
  String get evalWhiteBetter => 'सफ़ेद बेहतर';

  @override
  String get evalBlackBetter => 'काला बेहतर';

  @override
  String get evalLevel => 'बराबर';

  @override
  String evalDepth(int depth) {
    return 'गहराई $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds से';
  }

  @override
  String get about => 'परिचय';

  @override
  String get aboutLicenseTitle => 'लाइसेंस';

  @override
  String get aboutLicenseBody =>
      'Akhara GNU General Public License, संस्करण 3 के अंतर्गत मुक्त सॉफ़्टवेयर है। आप इसे इस्तेमाल कर सकते हैं, इसका अध्ययन कर सकते हैं, इसे साझा कर सकते हैं और बदल सकते हैं; प्रतियाँ और बदले हुए संस्करण उसी लाइसेंस के अंतर्गत रहते हैं। इसकी कोई वारंटी नहीं है।';

  @override
  String get thirdPartyLicenses => 'तृतीय-पक्ष लाइसेंस';

  @override
  String get contributors => 'योगदानकर्ता';

  @override
  String get contributorAuthor => 'लेखक';

  @override
  String get contributorNotation =>
      'न चले प्यादों और पदोन्नति के लिए FEN संकेतन';

  @override
  String get contributorFairyStockfish =>
      'Fairy-Stockfish, निर्णायक में अंतर्निहित';

  @override
  String get contributorConsultant => 'सलाहकार';

  @override
  String get reportProblem => 'समस्या बताएँ';

  @override
  String reportProblemBody(String address) {
    return '$address पर लिखें: आपने क्या किया, क्या हुआ और आप क्या उम्मीद कर रहे थे। अगर यह किसी खेल में हुआ, तो उसका PGN भी भेजें: “PGN के साथ लिखें” पिछले टूर्नामेंट के खेल पत्र में डाल देता है, या “PGN सहेजें” से सहेजी फ़ाइल संलग्न करें।';
  }

  @override
  String get writeLetter => 'पत्र लिखें';

  @override
  String get writeLetterWithPgn => 'PGN के साथ लिखें';

  @override
  String get mailBodyTemplate =>
      'मैंने क्या किया:\n\nक्या हुआ:\n\nमैं क्या उम्मीद कर रहा/रही थी:\n';

  @override
  String get mailPgnInClipboard =>
      'PGN पत्र के लिए बहुत लंबा है: यह क्लिपबोर्ड में है, इसे “PGN:” के नीचे चिपकाएँ।';

  @override
  String mailNoClient(String address) {
    return 'कोई मेल ऐप नहीं खुला: पता $address क्लिपबोर्ड में है।';
  }

  @override
  String get endCheckmate => 'मात';

  @override
  String endResignAdjudicated(String engine) {
    return 'निर्णय: $engine ने हारी हुई स्थिति बताई';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine ने अवैध चाल चली: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine का समय समाप्त हो गया';
  }

  @override
  String endFailure(String engine) {
    return '$engine ने काम करना बंद कर दिया';
  }

  @override
  String endResigned(String engine) {
    return '$engine ने हार मान ली';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine ने ऐसे परिणाम का दावा किया जो नियम नहीं देते: $claim';
  }

  @override
  String get endVariantRule => 'इस खेल का अपना नियम';

  @override
  String get causeFirstMove =>
      'पहली ही चाल पर विफल: इंजन शायद यह खेल या यह आरंभिक स्थिति नहीं जानता।';

  @override
  String get causeIllegal =>
      'आम तौर पर ऐसी सेटिंग जो इस खेल से मेल नहीं खाती, या इंजन की कोई त्रुटि।';

  @override
  String get causeTime =>
      'यदि देरी केवल कुछ मिलीसेकंड की है, तो अतिरिक्त समय बढ़ाएँ।';

  @override
  String get causeFailure => 'इंजन का कमांड और उसकी फ़ाइलें जाँचें।';

  @override
  String get causeFalseClaim =>
      'इंजन इस खेल के नियम Akhara से अलग ढंग से गिनता है।';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine अपने खेलों की सूची में $game नहीं बताता।';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine $game के बजाय $value पर सेट है: उसकी सेटिंग में वेरिएंट जाँचें।';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine Chess960 की कैसलिंग नहीं जानता (UCI_Chess960 विकल्प नहीं है)।';
  }

  @override
  String warnFailures(String ending) {
    return 'लगातार दूसरी विफलता: $ending।';
  }

  @override
  String get warnHeld => 'टूर्नामेंट जारी रखें या समाप्त करें?';

  @override
  String get tryIt => 'आज़माएँ';

  @override
  String get mode => 'मोड';

  @override
  String get modeQuick => 'त्वरित मैच';

  @override
  String get modeExact => 'सटीक तुलना';

  @override
  String get modeNewVersion => 'नया संस्करण';

  @override
  String get modeQuickHint =>
      'हर इंजन जोड़ी के लिए चार बाज़ियाँ, एक-एक करके: देखें कौन बेहतर खेलता है।';

  @override
  String get modeExactHint =>
      'हर जोड़ी के लिए 200 बाज़ियाँ: ताकत का अंतर लगभग ±40 Elo तक सटीक।';

  @override
  String get modeNewVersionHint =>
      'दो इंजन, नया संस्करण पहले: उत्तर स्पष्ट होते ही मैच अपने आप रुक जाता है।';

  @override
  String get modeOwnHint =>
      'आपकी अपनी सेटिंग। मोड राउंड, निर्णय और SPRT को बदल देगा।';

  @override
  String get advanced => 'उन्नत';

  @override
  String get advancedHint => 'निर्णय, SPRT, अतिरिक्त समय, PGN फ़ाइल';

  @override
  String get openingsBuiltIn => 'अंतर्निहित ओपनिंग';

  @override
  String get openingsPieces17 => '17 मोहरों की जमावटें';

  @override
  String get openingsHint =>
      'हर ओपनिंग रंग बदलकर दो बार खेली जाती है। ओपनिंग के बिना इंजन अक्सर वही बाज़ी दोहराते हैं।';

  @override
  String get openingsNone =>
      'इस खेल की कोई अंतर्निहित ओपनिंग नहीं है। फ़ाइल के बिना इंजन अक्सर वही बाज़ी दोहराते हैं।';

  @override
  String get problemEngineTimeControl =>
      'एक इंजन का अपना समय नियंत्रण ग़लत है: सेकंड + वृद्धि लिखें, दशमलव बिंदु के साथ, जैसे 10+0.1।';

  @override
  String get problemTimeControl =>
      'समय नियंत्रण: सेकंड + वृद्धि लिखें, दशमलव बिंदु के साथ, जैसे 10+0.1।';

  @override
  String get problemSeed => 'सीड: 19 अंकों तक की पूर्ण संख्या, या खाली।';

  @override
  String get problemOpeningsFile =>
      'ओपनिंग: मौजूद फ़ाइल या दूसरी ओपनिंग चुनें।';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0, elo1 से कम हो; alpha और beta 0 और 0.5 के बीच हों।';

  @override
  String estimate(String games, String time) {
    return 'बाज़ियाँ: $games · लगभग $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'बाज़ियाँ: अधिकतम $games · ज़्यादा से ज़्यादा लगभग $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n से.';
  }

  @override
  String durationMinutes(String n) {
    return '$n मि.';
  }

  @override
  String durationHours(String n) {
    return '$n घं.';
  }

  @override
  String durationDays(String n) {
    return '$n दिन';
  }

  @override
  String get history => 'इतिहास';

  @override
  String get historyEmpty =>
      'अभी कोई टूर्नामेंट नहीं। हर टूर्नामेंट पहली ख़त्म हुई बाज़ी से यहाँ रखा जाता है।';

  @override
  String get historyError => 'टूर्नामेंट सहेजा नहीं जा सका';

  @override
  String get removeTournamentTitle => 'टूर्नामेंट हटाएँ?';

  @override
  String removeTournamentMessage(String date) {
    return '$date का टूर्नामेंट और उसकी बाज़ियाँ हटा दी जाएँगी।';
  }

  @override
  String get statusInterrupted => 'बीच में रुका';

  @override
  String get guideLiveResultsFour =>
      'मुख्य मेनू का इतिहास हर टूर्नामेंट को तालिका, सेटिंग और बाज़ियों के साथ रखता है, ऐप बंद होने के बाद भी।';

  @override
  String get limitClock => 'घड़ी';

  @override
  String get limitNodes => 'प्रति चाल नोड';

  @override
  String get limitNodesHint =>
      'घड़ी नहीं: हर इंजन हर चाल पर इतनी स्थितियाँ खोजता है, इसलिए नतीजे कंप्यूटर के भार पर निर्भर नहीं करते। केवल UCI इंजन।';

  @override
  String nodesValue(String nodes) {
    return 'प्रति चाल $nodes नोड';
  }

  @override
  String estimateGames(String games) {
    return 'बाज़ियाँ: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'बाज़ियाँ: अधिकतम $games';
  }

  @override
  String get problemNodesNeedUci =>
      'प्रति चाल नोड के लिए UCI इंजन चाहिए: xboard में यह सीमा नहीं है। घड़ी चुनें।';

  @override
  String warnPgnUnwritten(String file) {
    return '$file में लिखा नहीं जा सका: क्या डिस्क भरी है? बाज़ियाँ सुरक्षित हैं और संभव होते ही लिख दी जाएँगी।';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file अधूरी है: आखिरी बाज़ियाँ लिखी नहीं जा सकीं। नीचे के बटन से या इतिहास से PGN सहेजें।';
  }
}
