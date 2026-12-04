// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get boardSection => 'বোর্ড';

  @override
  String get cancel => 'বাতিল';

  @override
  String get classic => 'ক্লাসিক';

  @override
  String get contrast => 'কনট্রাস্ট';

  @override
  String get cream => 'ক্রিম';

  @override
  String get docs => 'নথিপত্র';

  @override
  String get emerald => 'পান্না';

  @override
  String get language => 'ভাষা';

  @override
  String get languageSystemDefault => 'সিস্টেমের ভাষা';

  @override
  String get lavender => 'ল্যাভেন্ডার';

  @override
  String get mahogany => 'মেহগনি';

  @override
  String get mainMenuGames => 'খেলা';

  @override
  String get midnight => 'মধ্যরাত';

  @override
  String get mint => 'পুদিনা';

  @override
  String get mist => 'কুয়াশা';

  @override
  String get moveHistoryTitle => 'চালের তালিকা';

  @override
  String get moveListEmpty => 'চালগুলো এখানে দেখা যাবে';

  @override
  String get ocean => 'সমুদ্র';

  @override
  String get options => 'বিকল্প';

  @override
  String get paper => 'কাগজ';

  @override
  String get quickSelect => 'দ্রুত বাছাই';

  @override
  String get reset => 'রিসেট';

  @override
  String get resetAllSettings => 'সব সেটিংস রিসেট করুন';

  @override
  String get resetSettingsMessage =>
      'আপনি কি সত্যিই সব সেটিংস আগের অবস্থায় ফেরাতে চান?';

  @override
  String get resetSettingsTitle => 'সেটিংস রিসেট করবেন?';

  @override
  String get rosewood => 'শিশম';

  @override
  String get settings => 'সেটিংস';

  @override
  String get sky => 'আকাশ';

  @override
  String get slate => 'স্লেট';

  @override
  String get uiSection => 'ইন্টারফেস';

  @override
  String get walnut => 'আখরোট';

  @override
  String get wood => 'ওক';

  @override
  String get engines => 'ইঞ্জিন';

  @override
  String get engine => 'ইঞ্জিন';

  @override
  String get tournament => 'টুর্নামেন্ট';

  @override
  String get liveGames => 'লাইভ খেলা';

  @override
  String get addEngine => 'ইঞ্জিন যোগ করুন';

  @override
  String get noEnginesYet =>
      'এখনও কোনো ইঞ্জিন নেই: «ইঞ্জিন যোগ করুন» দিয়ে একটি যোগ করুন।';

  @override
  String get selectEngineHint => 'সম্পাদনা করতে বাঁ দিকে একটি ইঞ্জিন বেছে নিন।';

  @override
  String get noCommand => 'কোনো কমান্ড নেই';

  @override
  String get engineName => 'নাম';

  @override
  String get engineCommand => 'কমান্ড (প্রোগ্রাম ও আর্গুমেন্ট)';

  @override
  String get engineDirectory => 'কাজের ফোল্ডার';

  @override
  String get engineOwnTimeControl => 'নিজস্ব সময় নিয়ন্ত্রণ';

  @override
  String get engineOwnTimeControlHint =>
      'সেকেন্ড + বৃদ্ধি; ফাঁকা = টুর্নামেন্টেরটি';

  @override
  String get engineRestart => 'প্রতি খেলায় নতুন প্রসেস';

  @override
  String get engineRestartSubtitle =>
      'প্রতি খেলার জন্য ইঞ্জিন নতুন করে চালু করুন';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'চালু';

  @override
  String nnueOffSubtitle(String name) {
    return 'বন্ধ: «$name» নামে খেলে';
  }

  @override
  String get readOptions => 'ইঞ্জিন থেকে অপশন পড়ুন';

  @override
  String get readOptionsAgain => 'অপশন আবার পড়ুন';

  @override
  String get readingOptions => 'অপশন পড়া হচ্ছে…';

  @override
  String get uciOptions => 'UCI অপশন';

  @override
  String get uciOptionsHint =>
      'বদলানো অপশন (*) ইঞ্জিনে পাঠানো হয়। VariantPath বদলানোর পরে অপশন আবার পড়ুন।';

  @override
  String get remove => 'সরান';

  @override
  String get removeEngineTitle => 'ইঞ্জিন সরাবেন?';

  @override
  String removeEngineMessage(String name) {
    return '$name তালিকা ও টুর্নামেন্ট থেকে সরানো হবে।';
  }

  @override
  String get choose => 'বেছে নিন…';

  @override
  String get akharaBinary => 'akhara প্রোগ্রাম';

  @override
  String get akharaBinaryAutomatic => 'ফাঁকা = স্বয়ংক্রিয়ভাবে খোঁজা হবে';

  @override
  String akharaUsing(String path) {
    return 'ব্যবহার হচ্ছে $path';
  }

  @override
  String get akharaNotFound => 'পাওয়া যায়নি: akhara প্রোগ্রাম বেছে নিন';

  @override
  String get playingEngines => 'খেলার ক্রমে ইঞ্জিন';

  @override
  String get playingEnginesHint =>
      'যোগ করতে বা বাদ দিতে একটি ইঞ্জিনে ট্যাপ করুন। গিয়ার এর সেটিংস খোলে; কপি বোতাম ভিন্নভাবে সাজানোর জন্য দ্বিতীয় একটি যোগ করে।';

  @override
  String get noEnginesForTournament =>
      'এখনও কোনো ইঞ্জিন নেই: ইঞ্জিন অংশে যোগ করুন।';

  @override
  String ownTimeControlValue(String tc) {
    return 'নিজস্ব সময় নিয়ন্ত্রণ $tc';
  }

  @override
  String get format => 'ধরন';

  @override
  String get roundRobin => 'রাউন্ড রবিন';

  @override
  String get gauntlet => 'গন্টলেট';

  @override
  String get roundRobinHint => 'প্রতিটি ইঞ্জিন প্রতিটির সঙ্গে খেলে।';

  @override
  String get gauntletHint =>
      'প্রথম ইঞ্জিন বাকি প্রত্যেকের সঙ্গে খেলে; বাকিরা নিজেদের মধ্যে খেলে না।';

  @override
  String get next => 'পরবর্তী';

  @override
  String get gameSettings => 'খেলার সেটিংস';

  @override
  String get games => 'খেলা';

  @override
  String get engineSettingsHint =>
      'এখানে সাজাতে ইঞ্জিনের গিয়ারে ট্যাপ করুন: শক্তি, NNUE, অন্যান্য অপশন।';

  @override
  String get rounds => 'রাউন্ড';

  @override
  String get gamesAtOnce => 'একসাথে খেলা';

  @override
  String get event => 'ইভেন্ট';

  @override
  String get time => 'সময়';

  @override
  String get timeControl => 'সময় নিয়ন্ত্রণ';

  @override
  String get timeControlHint => 'সেকেন্ড + বৃদ্ধি, যেমন 10+0.1';

  @override
  String get timeMargin => 'অতিরিক্ত সময় (ms)';

  @override
  String get openings => 'ওপেনিং';

  @override
  String get openingsFile => 'FEN / EPD ফাইল';

  @override
  String get openingsFileHint => 'ফাঁকা = সাধারণ প্রারম্ভিক অবস্থান';

  @override
  String get randomOrder => 'এলোমেলো ক্রম';

  @override
  String get randomOrderSubtitle => 'সিড অনুযায়ী ওপেনিং একবার মেশান';

  @override
  String get seed => 'সিড';

  @override
  String get seedHint => 'ফাঁকা = এলোমেলো';

  @override
  String get adjudication => 'নিষ্পত্তি';

  @override
  String get adjudicationHint => '0 = বন্ধ। মূল্যায়ন বোড়ের শতাংশে।';

  @override
  String get drawFromMove => 'এই চাল থেকে ড্র';

  @override
  String get drawMoves => 'ড্র: চাল';

  @override
  String get drawScore => 'ড্র: |মূল্যায়ন|';

  @override
  String get resignMoves => 'হার স্বীকার: চাল';

  @override
  String get resignScore => 'হার স্বীকার: মূল্যায়ন';

  @override
  String get maxMoves => 'সর্বোচ্চ চাল';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'দুটি ইঞ্জিন; রাউন্ডগুলো ঊর্ধ্বসীমা';

  @override
  String get pgnFile => 'খেলা এখানে যোগ করুন';

  @override
  String get pgnFileHint =>
      'ফাঁকা = কোথাও নয়; লাইভ খেলাও এগুলো সংরক্ষণ করতে পারে';

  @override
  String get tournamentRunning => 'একটি টুর্নামেন্ট চলছে।';

  @override
  String get problemNoAkhara =>
      'akhara প্রোগ্রাম পাওয়া যায়নি: সেটিংসে এর পথ দিন।';

  @override
  String get problemTooFewEngines => 'অন্তত দুটি ইঞ্জিন বেছে নিন।';

  @override
  String get problemSameName => 'বেছে নেওয়া দুটি ইঞ্জিনের নাম একই।';

  @override
  String get problemSprtNeedsTwo => 'SPRT-এর জন্য ঠিক দুটি ইঞ্জিন দরকার।';

  @override
  String get noTournamentYet =>
      'এখনও কোনো টুর্নামেন্ট নেই: টুর্নামেন্টে একটি তৈরি করুন।';

  @override
  String get statusRunning => 'চলছে';

  @override
  String get statusStarting => 'শুরু হচ্ছে';

  @override
  String get statusFinished => 'শেষ';

  @override
  String get statusStopped => 'থামানো হয়েছে';

  @override
  String get statusPaused => 'বিরতিতে';

  @override
  String get statusFailed => 'ব্যর্থ';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total খেলা';
  }

  @override
  String seedValue(int seed) {
    return 'সিড $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'খেলা $number · রাউন্ড $round';
  }

  @override
  String get startPosition => 'প্রারম্ভিক অবস্থান';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'চাল $number: $san ($ms ms)';
  }

  @override
  String get standings => 'তালিকা';

  @override
  String get pointsShort => 'পয়েন্ট';

  @override
  String get winDrawLossShort => 'জ-ড্র-হা';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis গৃহীত';
  }

  @override
  String get finishedGames => 'শেষ হওয়া খেলা';

  @override
  String get stop => 'থামান';

  @override
  String get pauseTournament => 'বিরতি';

  @override
  String get resumeTournament => 'আবার শুরু';

  @override
  String get savePgn => 'PGN সংরক্ষণ';

  @override
  String get startTournament => 'শুরু করুন';

  @override
  String get skipOnboarding => 'এড়িয়ে যান';

  @override
  String get onboardingTabOverview => 'সারসংক্ষেপ';

  @override
  String get onboardingTabPieces => 'ঘুঁটি';

  @override
  String get onboardingSectionsLabel => 'অংশ';

  @override
  String get onboardingOverviewHighlightsTitle => 'কী আশা করবেন';

  @override
  String get onboardingPieceKnightLeaps => 'ঘোড়ার লাফ';

  @override
  String get rulesAtAGlance => 'এক নজরে নিয়ম';

  @override
  String get learnAkhara => 'Akhara পরিচিতি';

  @override
  String get guideFeaturePieces => '১৭টি ঘুঁটি';

  @override
  String get guideFeatureEngines => 'UCI ইঞ্জিন';

  @override
  String get guideFeatureLive => 'লাইভ তালিকা';

  @override
  String get guideOverviewTitle =>
      'একটি আখড়া, যেখানে দাবা ইঞ্জিনগুলো নিজেদের মধ্যে খেলে।';

  @override
  String get guideOverviewBody =>
      'Akhara ১৭টি ঘুঁটির ভিত্তিতে UCI ইঞ্জিনগুলোর মধ্যে ম্যাচ ও টুর্নামেন্ট চালায়; নিজে খেলে না। রেফারি প্রতিটি চাল যাচাই করে, আর আপনি খেলাগুলো লাইভ দেখেন এবং PGN হিসেবে রাখেন।';

  @override
  String get guideHighlightOne =>
      'ইঞ্জিন অংশে একবার একটি ইঞ্জিন যোগ করুন: Akhara তার UCI অপশন পড়ে এবং আপনার সেটিংস মনে রাখে।';

  @override
  String get guideHighlightTwo =>
      'টুর্নামেন্টে রাউন্ড রবিন বা গন্টলেট সাজিয়ে শুরু করুন চাপুন।';

  @override
  String get guideHighlightThree =>
      'লাইভ খেলায় প্রতিটি খেলা দেখুন: বোর্ড, ঘড়ি, Elo সহ তালিকা, আর সংরক্ষণের জন্য PGN।';

  @override
  String get guidePiecesTitle => 'তিনটি সহজ অংশ থেকে সতেরোটি ঘুঁটি।';

  @override
  String get guidePiecesBody =>
      'সোজা দিকে ঘুঁটি একেবারে চলে না, এক ঘর (W) বা যত দূর খুশি (R) চলে; কোনাকুনি একেবারে না, এক ঘর (F) বা যত দূর খুশি (B); আর ঘোড়ার মতো লাফায় (N) বা লাফায় না। ৩ × ৩ × ২ − ১ = ১৭: রাজা, মন্ত্রী, নৌকা, হাতি ও ঘোড়া, আর আরও বারোটি।';

  @override
  String get guidePieceOrthStep => 'সোজা দিকে এক ঘর (W)';

  @override
  String get guidePieceOrthSlide => 'সোজা দিকে যত দূর খুশি (R)';

  @override
  String get guidePieceDiagStep => 'কোনাকুনি এক ঘর (F)';

  @override
  String get guidePieceDiagSlide => 'কোনাকুনি যত দূর খুশি (B)';

  @override
  String get guidePieceKnight => 'ঘোড়ার মতো লাফায় (N)';

  @override
  String get guidePieceRoyal => 'রাজকীয়: কখনো কিস্তিতে রেখে দেওয়া যায় না';

  @override
  String guidePieceLetter(String letter) {
    return 'FEN অক্ষর $letter';
  }

  @override
  String get guideStepsAndSlides => 'এক ঘর ও লম্বা চাল';

  @override
  String get guideRuleOne =>
      'বাকি সব দাবার নিয়ম: কিস্তি, মাত, অচলাবস্থা ও পুনরাবৃত্তি যেমন হয়।';

  @override
  String get guideRuleTwo =>
      'যে পক্ষ প্রচলিত সৈন্যদল দিয়ে শুরু করে না, সে ভ্যারিয়েন্ট নিয়মে খেলে: ক্যাসলিং নেই, বোড়েরা A, C ও M-এও পরিণত হতে পারে, আর প্রতিটি বোড়ে যেকোনো সারি থেকে একবার দুই ঘর এগোতে পারে।';

  @override
  String get guideRuleThree =>
      'বোড়েরা কখনো নয়টি নতুন ঘুঁটিতে পরিণত হয় না; সেগুলো বোর্ডে থাকলে পঞ্চাশ চাল ও অপর্যাপ্ত ঘুঁটির নিয়ম খাটে না।';

  @override
  String get guideEnginesTitle =>
      'ইঞ্জিন একবার যোগ করুন, প্রতিটি টুর্নামেন্টে ব্যবহার করুন।';

  @override
  String get guideEnginesBody =>
      'ইঞ্জিন হলো এমন প্রোগ্রাম যা UCI-তে কথা বলে। Akhara এটিকে আলাদা প্রসেসে চালায়, এর অপশন পড়ে, আপনার বদলানোগুলো পাঠায় এবং ব্যর্থ হলে এটিকে বদলে দেয়।';

  @override
  String get guideEnginesStepsTitle => 'ইঞ্জিন যোগ করা';

  @override
  String get guideEnginesStepOne =>
      'ইঞ্জিন যোগ করুন চাপুন এবং নাম ও কমান্ড লিখুন: প্রোগ্রাম ও তার আর্গুমেন্ট, আর দরকার হলে একটি কাজের ফোল্ডার।';

  @override
  String get guideEnginesStepTwo =>
      'ইঞ্জিন থেকে অপশন পড়ুন চাপুন: এর UCI অপশন নিচে আসে, আর আপনার বদলানোগুলো * দিয়ে চিহ্নিত হয়।';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish একটি ভ্যারিয়েন্ট ফাইল থেকে ১৭টি ঘুঁটি শেখে: VariantPath-এ akhara17.ini আর UCI_Variant-এ akhara17 দিন, তারপর আবার অপশন পড়ুন।';

  @override
  String get guideEnginesStepFour =>
      'ইঞ্জিনের নিজস্ব সময় নিয়ন্ত্রণ থাকতে পারে, প্রতি খেলায় নতুন করে শুরু হতে পারে, বা NNUE বন্ধ রেখে নিজের নামে খেলতে পারে।';

  @override
  String get guideTournamentTitle => 'দুই ধাপে টুর্নামেন্ট।';

  @override
  String get guideTournamentBody =>
      'প্রথমে ফরম্যাট ও খেলোয়াড় ইঞ্জিন, তারপর খেলার সেটিংস। সব প্রস্তুত হলেই শুরু করুন সোনালি হয়।';

  @override
  String get guideTournamentEnginesTitle => 'ফরম্যাট ও ইঞ্জিন';

  @override
  String get guideTournamentEnginesOne =>
      'রাউন্ড রবিন: প্রতিটি ইঞ্জিন অন্য সবার সাথে খেলে। গন্টলেট: প্রথম ইঞ্জিন বাকিদের প্রত্যেকের সাথে খেলে।';

  @override
  String get guideTournamentEnginesTwo =>
      'কোনো ইঞ্জিন যোগ বা বাদ দিতে সেটিতে ট্যাপ করুন। গিয়ার তালিকার পাশে এর সেটিংস খোলে; কপি বোতাম অন্য সেটিংস দিয়ে, যেমন NNUE ছাড়া, দ্বিতীয়টি যোগ করে।';

  @override
  String get guideTournamentGamesOne => 'রাউন্ড, আর একসাথে কতগুলো খেলা চলবে।';

  @override
  String get guideTournamentGamesTwo =>
      'সময় নিয়ন্ত্রণ সেকেন্ড + বৃদ্ধি হিসেবে, যেমন 10+0.1।';

  @override
  String get guideTournamentGamesThree =>
      'ওপেনিং FEN বা EPD ফাইল থেকে, ক্রমানুসারে বা সিড দিয়ে এলোমেলো করে; খালি থাকলে প্রচলিত শুরু।';

  @override
  String get guideTournamentGamesFour =>
      'বিচার স্পষ্ট খেলাগুলো আগেই শেষ করে: কয়েক চাল ধরে মূল্যায়ন মিললে ড্র বা হার মানা।';

  @override
  String get guideTournamentGamesFive =>
      'দুটি ইঞ্জিনের SPRT পরীক্ষা সিদ্ধান্তে পৌঁছালেই ম্যাচ থামায়।';

  @override
  String get guideLiveTitle => 'প্রতিটি খেলা চলার সময়েই দেখুন।';

  @override
  String get guideLiveBody =>
      'লাইভ খেলা চলমান টুর্নামেন্ট দেখায়: বেছে নেওয়া খেলার বোর্ড, দুটি ঘড়ি, চালগুলো, আর বদলাতে থাকা তালিকা।';

  @override
  String get guideLiveResultsTitle => 'তালিকা ও ফলাফল';

  @override
  String get guideLiveResultsOne =>
      'তালিকায় পয়েন্ট, জয়-ড্র-হার ও ত্রুটিসহ Elo থাকে; SPRT-তে একটি দণ্ড দেখায় পরীক্ষা কতদূর এগিয়েছে।';

  @override
  String get guideLiveResultsTwo =>
      'শেষ হওয়া খেলাগুলো একটি টেবিলে জমা হয়; বোর্ডে আবার দেখতে একটিতে ট্যাপ করুন।';

  @override
  String get guideLiveResultsThree =>
      'বিরতি টুর্নামেন্ট থামিয়ে রাখে, থামান শেষ করে; PGN সংরক্ষণ শেষ হওয়া খেলাগুলো রাখে।';

  @override
  String get guideLiveKeysTitle => 'কীবোর্ড';

  @override
  String get guideLiveKeysOne =>
      '← ও → দিয়ে চালগুলো এগোন-পিছোন; Home ও End শুরুতে ও শেষ চালে নিয়ে যায়।';

  @override
  String get guideLiveKeysTwo =>
      'স্পেস বোর্ডকে বর্তমান চালে থামায়, বা আবার খেলার সাথে চলে।';
}
