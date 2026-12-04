// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get boardSection => 'Tahta';

  @override
  String get cancel => 'İptal';

  @override
  String get classic => 'Klasik';

  @override
  String get contrast => 'Kontrast';

  @override
  String get cream => 'Krem';

  @override
  String get docs => 'Rehber';

  @override
  String get emerald => 'Zümrüt';

  @override
  String get language => 'Dil';

  @override
  String get languageSystemDefault => 'Sistem varsayılanı';

  @override
  String get lavender => 'Lavanta';

  @override
  String get mahogany => 'Maun';

  @override
  String get mainMenuGames => 'Oyunlar';

  @override
  String get midnight => 'Gece yarısı';

  @override
  String get mint => 'Nane';

  @override
  String get mist => 'Sis';

  @override
  String get moveHistoryTitle => 'Hamle Geçmişi';

  @override
  String get moveListEmpty => 'Hamleler burada görünecek';

  @override
  String get ocean => 'Okyanus';

  @override
  String get options => 'Seçenekler';

  @override
  String get paper => 'Kâğıt';

  @override
  String get quickSelect => 'Hızlı Seçim';

  @override
  String get reset => 'Sıfırla';

  @override
  String get resetAllSettings => 'Tüm ayarları sıfırla';

  @override
  String get resetSettingsMessage =>
      'Tüm ayarları varsayılan değerlerine sıfırlamak istediğinden emin misin?';

  @override
  String get resetSettingsTitle => 'Ayarlar Sıfırlansın mı?';

  @override
  String get rosewood => 'Gül ağacı';

  @override
  String get settings => 'Ayarlar';

  @override
  String get sky => 'Gökyüzü';

  @override
  String get slate => 'Arduvaz';

  @override
  String get uiSection => 'Arayüz';

  @override
  String get walnut => 'Ceviz';

  @override
  String get wood => 'Meşe';

  @override
  String get engines => 'Motorlar';

  @override
  String get engine => 'Motor';

  @override
  String get tournament => 'Turnuva';

  @override
  String get liveGames => 'Canlı oyunlar';

  @override
  String get addEngine => 'Motor ekle';

  @override
  String get noEnginesYet =>
      'Henüz motor yok: «Motor ekle» ile bir tane ekleyin.';

  @override
  String get selectEngineHint => 'Düzenlemek için soldan bir motor seçin.';

  @override
  String get noCommand => 'komut yok';

  @override
  String get engineName => 'Ad';

  @override
  String get engineCommand => 'Komut (program ve argümanlar)';

  @override
  String get engineDirectory => 'Çalışma klasörü';

  @override
  String get engineOwnTimeControl => 'Kendi süre kontrolü';

  @override
  String get engineOwnTimeControlHint => 'Saniye + artış; boş = turnuvanınki';

  @override
  String get engineRestart => 'Her oyunda yeni süreç';

  @override
  String get engineRestartSubtitle => 'Motoru her oyun için yeniden başlat';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'Açık';

  @override
  String nnueOffSubtitle(String name) {
    return 'Kapalı: «$name» olarak oynar';
  }

  @override
  String get readOptions => 'Seçenekleri motordan oku';

  @override
  String get readOptionsAgain => 'Seçenekleri yeniden oku';

  @override
  String get readingOptions => 'Seçenekler okunuyor…';

  @override
  String get uciOptions => 'UCI seçenekleri';

  @override
  String get uciOptionsHint =>
      'Değiştirilen seçenekler (*) motora gönderilir. VariantPath değiştikten sonra seçenekleri yeniden okuyun.';

  @override
  String get remove => 'Kaldır';

  @override
  String get removeEngineTitle => 'Motor kaldırılsın mı?';

  @override
  String removeEngineMessage(String name) {
    return '$name listeden ve turnuvadan kaldırılacak.';
  }

  @override
  String get choose => 'Seç…';

  @override
  String get akharaBinary => 'akhara programı';

  @override
  String get akharaBinaryAutomatic => 'Boş = otomatik bulunur';

  @override
  String akharaUsing(String path) {
    return 'Kullanılan: $path';
  }

  @override
  String get akharaNotFound => 'Bulunamadı: akhara programını seçin';

  @override
  String get playingEngines => 'Oyun sırasına göre motorlar';

  @override
  String get playingEnginesHint =>
      'Eklemek ya da çıkarmak için bir motora dokunun. Dişli ayarlarını açar; kopyala düğmesi farklı ayarlanacak ikinci bir tane ekler.';

  @override
  String get noEnginesForTournament =>
      'Henüz motor yok: Motorlar bölümünden ekleyin.';

  @override
  String ownTimeControlValue(String tc) {
    return 'Kendi süre kontrolü $tc';
  }

  @override
  String get format => 'Biçim';

  @override
  String get roundRobin => 'Herkes herkese';

  @override
  String get gauntlet => 'Gauntlet';

  @override
  String get roundRobinHint => 'Her motor diğer her motorla oynar.';

  @override
  String get gauntletHint =>
      'İlk motor diğerlerinin her biriyle oynar; diğerleri kendi aralarında oynamaz.';

  @override
  String get next => 'İleri';

  @override
  String get gameSettings => 'Oyun ayarları';

  @override
  String get games => 'Oyunlar';

  @override
  String get engineSettingsHint =>
      'Bir motoru burada ayarlamak için dişlisine dokunun: güç, NNUE, diğer seçenekler.';

  @override
  String get rounds => 'Turlar';

  @override
  String get gamesAtOnce => 'Aynı anda oyun';

  @override
  String get event => 'Etkinlik';

  @override
  String get time => 'Süre';

  @override
  String get timeControl => 'Süre kontrolü';

  @override
  String get timeControlHint => 'Saniye + artış, ör. 10+0.1';

  @override
  String get timeMargin => 'Pay (ms)';

  @override
  String get openings => 'Açılışlar';

  @override
  String get openingsFile => 'FEN / EPD dosyası';

  @override
  String get openingsFileHint => 'Boş = olağan başlangıç konumu';

  @override
  String get randomOrder => 'Rastgele sıra';

  @override
  String get randomOrderSubtitle => 'Açılışları tohuma göre bir kez karıştır';

  @override
  String get seed => 'Tohum';

  @override
  String get seedHint => 'Boş = rastgele';

  @override
  String get adjudication => 'Hakem kararı';

  @override
  String get adjudicationHint =>
      '0 = kapalı. Değerlendirmeler piyonun yüzde biri cinsinden.';

  @override
  String get drawFromMove => 'Şu hamleden beraberlik';

  @override
  String get drawMoves => 'Beraberlik: hamle';

  @override
  String get drawScore => 'Beraberlik: |değer|';

  @override
  String get resignMoves => 'Terk: hamle';

  @override
  String get resignScore => 'Terk: değer';

  @override
  String get maxMoves => 'En çok hamle';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'İki motor; turlar üst sınırdır';

  @override
  String get pgnFile => 'Oyunları şuraya ekle';

  @override
  String get pgnFileHint => 'Boş = hiçbiri; Canlı oyunlar da kaydedebilir';

  @override
  String get tournamentRunning => 'Bir turnuva sürüyor.';

  @override
  String get problemNoAkhara =>
      'akhara programı bulunamadı: yolunu Ayarlar’da belirtin.';

  @override
  String get problemTooFewEngines => 'En az iki motor seçin.';

  @override
  String get problemSameName => 'Seçilen iki motorun adı aynı.';

  @override
  String get problemSprtNeedsTwo => 'SPRT tam olarak iki motor ister.';

  @override
  String get noTournamentYet => 'Henüz turnuva yok: Turnuva bölümünde kurun.';

  @override
  String get statusRunning => 'Sürüyor';

  @override
  String get statusStarting => 'Başlıyor';

  @override
  String get statusFinished => 'Bitti';

  @override
  String get statusStopped => 'Durduruldu';

  @override
  String get statusPaused => 'Duraklatıldı';

  @override
  String get statusFailed => 'Başarısız';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total oyun';
  }

  @override
  String seedValue(int seed) {
    return 'Tohum $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Oyun $number · tur $round';
  }

  @override
  String get startPosition => 'Başlangıç konumu';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Hamle $number: $san ($ms ms)';
  }

  @override
  String get standings => 'Puan durumu';

  @override
  String get pointsShort => 'Puan';

  @override
  String get winDrawLossShort => 'G-B-M';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis kabul edildi';
  }

  @override
  String get finishedGames => 'Biten oyunlar';

  @override
  String get stop => 'Durdur';

  @override
  String get pauseTournament => 'Duraklat';

  @override
  String get resumeTournament => 'Devam et';

  @override
  String get savePgn => 'PGN kaydet';

  @override
  String get startTournament => 'Başlat';

  @override
  String get skipOnboarding => 'Geç';

  @override
  String get onboardingTabOverview => 'Genel Bakış';

  @override
  String get onboardingTabPieces => 'Taşlar';

  @override
  String get onboardingSectionsLabel => 'Bölümler';

  @override
  String get onboardingOverviewHighlightsTitle => 'Seni neler bekliyor';

  @override
  String get onboardingPieceKnightLeaps => 'At sıçrayışları';

  @override
  String get rulesAtAGlance => 'Kısaca Kurallar';

  @override
  String get learnAkhara => 'Akhara\'yı tanıyın';

  @override
  String get guideFeaturePieces => '17 taş';

  @override
  String get guideFeatureEngines => 'UCI motorları';

  @override
  String get guideFeatureLive => 'Canlı puan durumu';

  @override
  String get guideOverviewTitle =>
      'Satranç motorlarının birbirleriyle oynadığı bir arena.';

  @override
  String get guideOverviewBody =>
      'Akhara, 17 taşlık temel üzerinde UCI motorları arasında maçlar ve turnuvalar düzenler; kendisi oynamaz. Hakem her hamleyi denetler; siz oyunları canlı izler ve PGN olarak saklarsınız.';

  @override
  String get guideHighlightOne =>
      'Bir motoru Motorlar bölümüne bir kez ekleyin: Akhara UCI seçeneklerini okur ve ayarlarınızı saklar.';

  @override
  String get guideHighlightTwo =>
      'Turnuva bölümünde herkes herkese ya da gauntlet kurun ve Başlat’a basın.';

  @override
  String get guideHighlightThree =>
      'Her oyunu Canlı oyunlar bölümünde izleyin: tahta, saatler, Elo’lu puan durumu ve kaydedilecek PGN.';

  @override
  String get guidePiecesTitle => 'Üç basit parçadan on yedi taş.';

  @override
  String get guidePiecesBody =>
      'Bir taş düz yönde hiç gitmez, bir kare (W) ya da istediği kadar (R) gider; çaprazda hiç, bir kare (F) ya da istediği kadar (B); ve at gibi sıçrar (N) ya da sıçramaz. 3 × 3 × 2 − 1 = 17: şah, vezir, kale, fil ve at ile on iki taş daha.';

  @override
  String get guidePieceOrthStep => 'Düz yönde bir kare (W)';

  @override
  String get guidePieceOrthSlide => 'Düz yönde istediği kadar (R)';

  @override
  String get guidePieceDiagStep => 'Çaprazda bir kare (F)';

  @override
  String get guidePieceDiagSlide => 'Çaprazda istediği kadar (B)';

  @override
  String get guidePieceKnight => 'At gibi sıçrar (N)';

  @override
  String get guidePieceRoyal => 'Kraliyet taşı: asla şahta bırakılamaz';

  @override
  String guidePieceLetter(String letter) {
    return 'FEN harfi $letter';
  }

  @override
  String get guideStepsAndSlides => 'Adımlar ve kaymalar';

  @override
  String get guideRuleOne =>
      'Bunun dışında satranç kuralları geçerlidir: şah, mat, pat ve tekrar her zamanki gibi.';

  @override
  String get guideRuleTwo =>
      'Ortodoks orduyla başlamayan taraf varyant kurallarıyla oynar: rok yok, piyonlar A, C ve M’ye de terfi eder ve her piyon herhangi bir yataydan bir kez iki kare ilerleyebilir.';

  @override
  String get guideRuleThree =>
      'Piyonlar dokuz yeni taşa asla terfi etmez; bunlar tahtadayken elli hamle ve yetersiz materyal kuralları geçerli değildir.';

  @override
  String get guideEnginesTitle =>
      'Motoru bir kez ekleyin, her turnuvada kullanın.';

  @override
  String get guideEnginesBody =>
      'Motor, UCI konuşan bir programdır. Akhara onu ayrı bir süreç olarak başlatır, sunduğu seçenekleri okur, değiştirdiklerinizi gönderir ve çökerse yenisiyle değiştirir.';

  @override
  String get guideEnginesStepsTitle => 'Motor ekleme';

  @override
  String get guideEnginesStepOne =>
      'Motor ekle’ye basın ve adı ile komutu girin: çalıştırılabilir dosya ve argümanları, gerekiyorsa bir çalışma klasörü.';

  @override
  String get guideEnginesStepTwo =>
      'Seçenekleri motordan oku’ya basın: UCI seçenekleri aşağıda görünür, değiştirdikleriniz * ile işaretlenir.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish 17 taşı bir varyant dosyasından öğrenir: VariantPath’i akhara17.ini, UCI_Variant’ı akhara17 yapın ve seçenekleri yeniden okuyun.';

  @override
  String get guideEnginesStepFour =>
      'Bir motorun kendi süre kontrolü olabilir, her oyunda yeniden başlatılabilir ya da NNUE kapalı olarak kendi adıyla oynayabilir.';

  @override
  String get guideTournamentTitle => 'İki adımda bir turnuva.';

  @override
  String get guideTournamentBody =>
      'Önce format ve oynayacak motorlar, sonra oyun ayarları. Her şey hazır olunca Başlat altın rengine döner.';

  @override
  String get guideTournamentEnginesTitle => 'Format ve motorlar';

  @override
  String get guideTournamentEnginesOne =>
      'Herkes herkese: her motor diğer her motorla oynar. Gauntlet: ilk motor diğerlerinin her biriyle oynar.';

  @override
  String get guideTournamentEnginesTwo =>
      'Bir motoru eklemek ya da çıkarmak için ona dokunun. Dişli, ayarlarını listenin yanında açar; kopya düğmesi başka ayarlarla, örneğin NNUE olmadan, ikinci bir kopya ekler.';

  @override
  String get guideTournamentGamesOne =>
      'Tur sayısı ve aynı anda kaç oyun oynanacağı.';

  @override
  String get guideTournamentGamesTwo =>
      'Saniye + artış olarak süre kontrolü, örn. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Açılışlar bir FEN ya da EPD dosyasından, sırayla ya da tohuma göre karıştırılarak; boş = ortodoks başlangıç.';

  @override
  String get guideTournamentGamesFour =>
      'Hakem kararı belli olan oyunları erken bitirir: değerlendirmeler birkaç hamle boyunca uyuşunca beraberlik ya da terk.';

  @override
  String get guideTournamentGamesFive =>
      'İki motorlu SPRT, test karar verir vermez maçı durdurur.';

  @override
  String get guideLiveTitle => 'Her oyunu oynanırken izleyin.';

  @override
  String get guideLiveBody =>
      'Canlı oyunlar süren turnuvayı gösterir: seçtiğiniz oyunun tahtası, iki saat, hamleler ve değiştikçe puan durumu.';

  @override
  String get guideLiveResultsTitle => 'Puan durumu ve sonuçlar';

  @override
  String get guideLiveResultsOne =>
      'Puan durumu puanları, galibiyet-beraberlik-mağlubiyeti ve hata payıyla Elo’yu verir; SPRT’de bir çubuk testin ne kadar ilerlediğini gösterir.';

  @override
  String get guideLiveResultsTwo =>
      'Biten oyunlar bir tabloda toplanır; tahtada yeniden izlemek için birine dokunun.';

  @override
  String get guideLiveResultsThree =>
      'Duraklat turnuvayı bekletir, Durdur bitirir; PGN kaydet biten oyunları saklar.';

  @override
  String get guideLiveKeysTitle => 'Klavye';

  @override
  String get guideLiveKeysOne =>
      '← ve → hamleler arasında gezinir; Home ve End başa ve son hamleye atlar.';

  @override
  String get guideLiveKeysTwo =>
      'Boşluk tahtayı geçerli hamlede durdurur ya da oyunu yeniden takip eder.';
}
