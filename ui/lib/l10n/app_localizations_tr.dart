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
  String get piecesSection => 'Taşlar';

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
  String get engineOwnTimeControlHint =>
      'Saniye + artış; boş = turnuvanınki · nodes=100000';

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
  String get gameVariant => 'Oyun';

  @override
  String get akharaGame => 'Akhara: 17 taş';

  @override
  String get variantHint =>
      'Başka bir oyunu Fairy-Stockfish kuralları yönetir; UCI motorları UCI_Variant (ve VariantPath), xboard motorları “variant NAME” alır';

  @override
  String get variantFile => 'Varyant dosyası';

  @override
  String get variantFileHint => 'Bir variants.ini; oyunları listeye eklenir';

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
  String get sprtGain => 'Kazanç';

  @override
  String get sprtNoRegression => 'Gerileme yok';

  @override
  String get sprtGainHint =>
      'Birinci motor ikinciden güçlü mü? Güç katması beklenen bir değişiklik için.';

  @override
  String get sprtNoRegressionHint =>
      'Birinci motor ikinciden zayıf değil mi? Bir düzeltme veya sadeleştirme için.';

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
  String get problemMixedProtocols =>
      'Tüm motorlar aynı protokolü konuşmalı: hepsini UCI ya da hepsini xboard yapın.';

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
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Canlı puan durumu';

  @override
  String get guideOverviewTitle =>
      'Satranç motorlarının birbirleriyle oynadığı bir arena.';

  @override
  String get guideOverviewBody =>
      'Akhara, 17 taşlık temel üzerinde ya da herhangi bir Fairy-Stockfish varyantında UCI veya xboard motorları arasında maçlar ve turnuvalar düzenler; kendisi oynamaz. Hakem her hamleyi denetler — içine Fairy-Stockfish yerleşiktir ve her varyantı kendi kurallarıyla yönetir —; siz oyunları canlı izler ve PGN olarak saklarsınız.';

  @override
  String get guideHighlightOne =>
      'Bir motoru Motorlar bölümüne bir kez ekleyin, UCI veya xboard: Akhara seçeneklerini okur ve ayarlarınızı saklar.';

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
      'Motor, UCI ya da xboard konuşan bir programdır. Akhara onu ayrı bir süreç olarak başlatır, sunduğu seçenekleri okur, değiştirdiklerinizi gönderir ve çökerse yenisiyle değiştirir.';

  @override
  String get guideEnginesStepsTitle => 'Motor ekleme';

  @override
  String get guideEnginesStepOne =>
      'Motor ekle’ye basın ve motorun program dosyasını seçin: Akhara protokolünü (UCI veya xboard), adını ve seçeneklerini kendisi bulur. Argüman gerekiyorsa komuta ekleyin.';

  @override
  String get guideEnginesStepTwo =>
      'Seçenekler (UCI option, xboard feature option) aşağıda görünür, değiştirdikleriniz * ile işaretlenir. Seçenekleri yeniden oku motora baştan sorar.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish 17 taşı bir varyant dosyasından öğrenir: VariantPath’i akhara17.ini, UCI_Variant’ı akhara17sides yapın ve seçenekleri yeniden okuyun. xboard ile: VariantPath aynı şekilde, Varyant ise akhara17sides.';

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
  String get guideTournamentGamesGame =>
      'Oyun: 17 taşlık temel ya da yerleşik veya bir variants.ini’den herhangi bir Fairy-Stockfish varyantı. Onu Fairy-Stockfish kuralları yönetir ve motorlara oyun bildirilir: UCI_Variant ve VariantPath ya da xboard’da variant.';

  @override
  String get guideTournamentGamesOne =>
      'Tur sayısı ve aynı anda kaç oyun oynanacağı.';

  @override
  String get guideTournamentGamesTwo =>
      'Saniye + artış olarak süre kontrolü, örn. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Açılışlar: yerleşik olanlar, 17 taşın dizilişleri ya da bir FEN veya EPD dosyası; sırayla ya da tohuma göre karıştırılarak.';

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

  @override
  String get engineProtocol => 'Protokol';

  @override
  String get engineVariant => 'Varyant';

  @override
  String get engineVariantHint =>
      'xboard: her oyundan önce “variant NAME” olarak gönderilir';

  @override
  String get onboardingTabProtocols => 'Protokoller';

  @override
  String get guideProtocolsTitle => 'Akhara ile bir motor arasındaki komutlar.';

  @override
  String get guideProtocolsBody =>
      'Her motor, Protokol ayarına göre UCI ya da xboard (CECP) konuşur; hamleler iki yönde de koordinatla yazılır (e2e4, e7e8q, e1g1). İki protokolün tüm komutları: dolu nokta Akhara\'nın kullandığını, boş nokta kullanmadığını gösterir.';

  @override
  String get guideTermsTab => 'Terimler';

  @override
  String get guideTermsTitle => 'Motor maçlarının sözcükleri, sade bir dille.';

  @override
  String get guideTermsBody =>
      'Ayarların, puan durumunun ve test çubuğunun anlamı ile oyunu bitiren satranç kuralları.';

  @override
  String get termSprt =>
      'Ardışık olasılık oranı testi: iki motorun, sabit sayıda oyundan sonra değil, sonuç belli olur olmaz duran maçı.';

  @override
  String get termHypotheses =>
      'Testin aralarında seçim yaptığı iki yanıt. H0: birinci motor ikinciden yalnızca elo0 kadar güçlü; H1: elo1 kadar.';

  @override
  String get termBounds =>
      'Birinci motor için Elo cinsinden sınırlar. [0, 5] yeni sürümün güçlenip güçlenmediğini, [-5, 0] daha zayıf olup olmadığını sorar. Sınırlar yaklaştıkça daha çok oyun gerekir.';

  @override
  String get termErrors =>
      'Yanlış karar için kabul edilen olasılıklar: alpha, H0 doğruyken H1’i kabul etmek; beta, H1 doğruyken H0’ı kabul etmek. 0.05, %5 demektir.';

  @override
  String get termLlr =>
      'Log-olabilirlik oranı: oyunların H0’a karşı H1’i ne kadar desteklediği. Üst sınırda H1, alt sınırda H0 kabul edilir; alpha ve beta 0.05 iken bunlar ±2.94’tür. Canlı oyunlar’daki çubuk bunu gösterir.';

  @override
  String get termRounds =>
      'SPRT’de maçın en uzun süresi. Bir sınıra ulaşılmadan biterlerse testin kararı yoktur.';

  @override
  String get termElo =>
      'Sonuçtan hesaplanan güç farkı: 0 eşit %50, +100 yaklaşık %64, +200 yaklaşık %76. Puan durumunda, motorun bu turnuvadaki rakiplerine göre.';

  @override
  String get termMargin =>
      'Elo’nun %95 güvenle hata payı. Elo’nun kendisinden büyük olduğu sürece sonuç kimin daha güçlü olduğunu henüz göstermez.';

  @override
  String get termWdl =>
      'Galibiyet, beraberlik ve mağlubiyet. Galibiyet 1 puan, beraberlik ½.';

  @override
  String get termLos =>
      'Üstünlük olasılığı: galibiyet ve mağlubiyetlerine göre motorun rakiplerinden güçlü olma ihtimali. akhara komut satırı bunu yazdırır.';

  @override
  String get termTimeControl =>
      'Her motorun süresi. 10+0.1, oyun için 10 saniye ve her hamle için 0.1 saniye daha demektir.';

  @override
  String get termTimeMargin =>
      'Bir motorun süreden kaybetmeden önce süresini ne kadar aşabileceği.';

  @override
  String get termOpenings =>
      'Oyunların farklı olması için başladıkları konumlar. Her biri renkler değiştirilerek iki kez oynanır, böylece hiçbir motor bundan kazanç sağlamaz.';

  @override
  String get termAdjudication =>
      'Oyunun, motorların kendi değerlendirmelerine göre erken bitirilmesi: ikisi de eşitlik görürse beraberlik, konumunu kayıp gören için mağlubiyet.';

  @override
  String get termCp =>
      'Santipiyon, piyonun yüzde biri: 150’lik değerlendirme bir buçuk piyonluk üstünlüktür.';

  @override
  String get termNnue =>
      'Motorun konumları işlemcide değerlendirdiği küçük bir sinir ağı. Onsuz motor, varsa elle yazılmış değerlendirmesini kullanır.';

  @override
  String get termDepthName => 'Derinlik';

  @override
  String get termDepth =>
      'Motorun kaç yarım hamle ilerisini hesapladığı. Yarım hamle, bir tarafın hamlesidir.';

  @override
  String get termFen =>
      'Tek satır metinle bir konum: taşlar, sıranın kimde olduğu, rok hakları. EPD aynısının notlar eklenmiş hâlidir ve açılış listelerinde kullanılır.';

  @override
  String get termPgn =>
      'Oyunlar için metin biçimi: oyuncular, sonuç ve hamleler. Her satranç programı okur.';

  @override
  String get termsChessTitle => 'Satranç kuralları';

  @override
  String get termStalemateName => 'Pat';

  @override
  String get termStalemate =>
      'Sırası gelen tarafın yasal hamlesi yoktur ve şah altında değildir: beraberlik.';

  @override
  String get termRepetitionName => 'Üç kez tekrar';

  @override
  String get termRepetition => 'Aynı konum üçüncü kez oluşur: beraberlik.';

  @override
  String get termFiftyName => 'Elli hamle kuralı';

  @override
  String get termFifty =>
      'Her iki tarafın taş almadan ve piyon oynamadan elli hamle yapması: beraberlik.';

  @override
  String get termMaterialName => 'Yetersiz materyal';

  @override
  String get termMaterial =>
      'Hiçbir tarafın mat edecek taşı kalmamıştır, örneğin şaha karşı şah: beraberlik.';

  @override
  String get termPromotionName => 'Terfi';

  @override
  String get termPromotion => 'Son yataya ulaşan piyon başka bir taşa dönüşür.';

  @override
  String get termCastlingName => 'Rok';

  @override
  String get termCastling =>
      'Şah ve kale, ikisi de oynamamışsa, aralarında taş yoksa ve şah tehdit altındaki kareden geçmiyorsa birlikte hareket eder.';

  @override
  String get termEnPassantName => 'Geçerken alma';

  @override
  String get termEnPassant =>
      'Az önce iki kare ilerleyen piyon, bir kare ilerlemiş gibi alınabilir, ama yalnızca hemen sonraki hamlede.';

  @override
  String get protoUciToEngine => 'UCI: motora';

  @override
  String get protoUciFromEngine => 'UCI: motordan';

  @override
  String get protoXboardToEngine => 'xboard: motora';

  @override
  String get protoXboardFromEngine => 'xboard: motordan';

  @override
  String get protoXboardFeatures => 'xboard: features (özellikler)';

  @override
  String get protoUci1 => 'UCI\'ye geç; motor id, option ve uciok ile yanıtlar';

  @override
  String get protoUci2 => 'motordan ek bilgi';

  @override
  String get protoUci3 => 'motor hazır olana dek bekle (readyok)';

  @override
  String get protoUci4 =>
      'bir seçeneği ayarla; Akhara değiştirdiklerinizi gönderir';

  @override
  String get protoUci5 => 'kopya korumalı motoru kaydet';

  @override
  String get protoUci6 => 'sıradaki konum yeni bir oyundan';

  @override
  String get protoUci7 => 'konum; Akhara fen ve baştan tüm hamleleri gönderir';

  @override
  String get protoUci8 => 'iki saat ve artışlarla milisaniye olarak ara';

  @override
  String get protoUci9 => 'sonraki zaman kontrolüne kadar hamle';

  @override
  String get protoUci10 => 'bir derinliğe, düğüm sayısına ya da mata kadar ara';

  @override
  String get protoUci11 => 'tam olarak bu süre ara';

  @override
  String get protoUci12 => 'stop gelene dek ara';

  @override
  String get protoUci13 => 'yalnızca bu hamleleri ara';

  @override
  String get protoUci14 => 'rakibin süresinde düşün';

  @override
  String get protoUci15 => 'aramayı şimdi durdur';

  @override
  String get protoUci16 => 'rakip beklenen hamleyi oynadı';

  @override
  String get protoUci17 => 'çık; Akhara süreci yarım saniye sonra durdurur';

  @override
  String get protoUci18 => 'motorun adı ve yazarı';

  @override
  String get protoUci19 => 'el sıkışmanın sonu';

  @override
  String get protoUci20 => 'isready yanıtı';

  @override
  String get protoUci21 =>
      'bir seçenek: check, spin, combo, string ya da button';

  @override
  String get protoUci22 => 'hamle; hakem denetler';

  @override
  String get protoUci23 => 'beklenen yanıt; yok sayılır';

  @override
  String get protoUci24 =>
      'değerlendirme; hakem kararı için hamleden önceki son sayılır';

  @override
  String get protoUci25 =>
      'değerlendirmeyi sınır olarak işaretler; işaret yok sayılır';

  @override
  String get protoUci26 => 'arama derinliği';

  @override
  String get protoUci27 => 'süre, düğüm ve hız';

  @override
  String get protoUci28 => 'ana varyant(lar)';

  @override
  String get protoUci29 => 'şu an aranan hamle';

  @override
  String get protoUci30 => 'hash kullanımı, tablo isabetleri, CPU yükü';

  @override
  String get protoUci31 => 'serbest metin';

  @override
  String get protoUci32 => 'çürütmeler ve aranan hatlar';

  @override
  String get protoUci33 => 'koruma ve kayıt durumu';

  @override
  String get protoXb1 => 'xboard kipine geç';

  @override
  String get protoXb2 =>
      'protokol sürümü; Akhara 2 gönderir ve features için 2 sn bekler; yoksa sürüm 1';

  @override
  String get protoXb3 => 'bir feature\'a yanıt; Akhara hepsini kabul eder';

  @override
  String get protoXb4 => 'başlangıç konumundan yeni oyun';

  @override
  String get protoXb5 => 'bu varyantı oyna';

  @override
  String get protoXb6 =>
      'verilen hamleleri yap, düşünme; Akhara sürüm 2 motoru burada tutar';

  @override
  String get protoXb7 => 'sıra kimdeyse onun için düşün ve oyna';

  @override
  String get protoXb8 => 'diğer tarafı oyna ve bekle';

  @override
  String get protoXb9 => 'protokol 1: sırayı ve motorun tarafını ayarla';

  @override
  String get protoXb10 => 'zaman kontrolü; Akhara level 0 MIN:SS INC gönderir';

  @override
  String get protoXb11 => 'hamle başına sabit saniye / sabit derinlik';

  @override
  String get protoXb12 => 'zamanı düğümle say';

  @override
  String get protoXb13 => 'kendi ve rakibin saati salise olarak';

  @override
  String get protoXb14 => 'rakibin hamlesi; san=1 ise SAN';

  @override
  String get protoXb15 => 'hemen oyna';

  @override
  String get protoXb16 => 'pong N\'yi bekle';

  @override
  String get protoXb17 => 'rakip beraberlik önerir';

  @override
  String get protoXb18 => 'oyun bitti';

  @override
  String get protoXb19 =>
      'konumu ayarla; başlangıç ortodoks değilse Akhara gönderir';

  @override
  String get protoXb20 => 'protokol 1: konumu taş taş kur';

  @override
  String get protoXb21 => 'ipucu / kitap hamleleri';

  @override
  String get protoXb22 => 'bir / iki hamle geri al';

  @override
  String get protoXb23 =>
      'rakip süresinde düşünme açık / kapalı; Akhara easy gönderir';

  @override
  String get protoXb24 => 'düşünme çıktısı açık / kapalı; Akhara post gönderir';

  @override
  String get protoXb25 => 'analiz kipi ve ondan çıkış';

  @override
  String get protoXb26 => 'rakip ve satranç sunucusu hakkında';

  @override
  String get protoXb27 => 'duraklat ve sürdür';

  @override
  String get protoXb28 => 'bellek, iş parçacıkları, oyunsonu tabloları';

  @override
  String get protoXb29 =>
      'bir seçeneği ayarla; Akhara değişenleri gönderir, onay kutusu 1 ya da 0';

  @override
  String get protoXb30 => 'analiz ve tahta vurgulama ekleri';

  @override
  String get protoXb31 => 'çık';

  @override
  String get protoXb32 => 'motorun özellikleri; aşağıya bakın';

  @override
  String get protoXb33 => 'hamle: koordinat, O-O ya da SAN; Akhara çevirir';

  @override
  String get protoXb34 =>
      'düşünme çıktısı: santipiyon değerlendirme, 100000+N N\'de mat';

  @override
  String get protoXb35 => 'ping yanıtı';

  @override
  String get protoXb36 => 'motor terk eder ve kaybeder';

  @override
  String get protoXb37 =>
      'sonuç iddiası; hamle yerine gelirse yanlış iddia olarak kaybeder';

  @override
  String get protoXb38 => 'beraberlik önerir; yok sayılır';

  @override
  String get protoXb39 =>
      'motor hakemin kabul ettiği hamleyi reddeder; kaybeder';

  @override
  String get protoXb40 => 'motorun bilmediği bir komut; yok sayılır';

  @override
  String get protoXb41 => 'hint yanıtı';

  @override
  String get protoXb42 => 'kullanıcıya mesajlar ve sorular';

  @override
  String get protoXb43 => 'satranç sunucusunda mesajlar';

  @override
  String get protoXb44 => 'GUI için tahta vurguları ve varyant kurulumu';

  @override
  String get protoXb45 => '1: motor ping\'i yanıtlar';

  @override
  String get protoXb46 => '1: edit yerine setboard';

  @override
  String get protoXb47 => '1: hamleler usermove MOVE olarak gelir';

  @override
  String get protoXb48 => '1: hamleler iki yönde SAN';

  @override
  String get protoXb49 => 'motorun adı';

  @override
  String get protoXb50 => 'bir seçenek, ör. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: her oyun için yeni süreç';

  @override
  String get protoXb52 => '0: daha uzun bekle, 1: features tamam';

  @override
  String get protoXb53 => '0: time ve otim yok; Akhara yine de gönderir';

  @override
  String get protoXb54 => 'motorun bu komutlardan hangilerini bildiği';

  @override
  String get protoXb55 => 'white/black, ics ve name isteyip istemediği';

  @override
  String get protoXb56 => 'motorun beklediği sinyaller';

  @override
  String get protoXb57 => 'motorun oynadığı varyantlar';

  @override
  String get protoXb58 => 'motorun bu ayarlardan hangilerini aldığı';

  @override
  String get protoXb59 => 'motorun bu ekleri bilip bilmediği';

  @override
  String get evalWhiteBetter => 'Beyaz daha iyi';

  @override
  String get evalBlackBetter => 'Siyah daha iyi';

  @override
  String get evalLevel => 'Eşit';

  @override
  String evalDepth(int depth) {
    return 'derinlik $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds sn';
  }

  @override
  String get about => 'Hakkında';

  @override
  String get aboutLicenseTitle => 'Lisans';

  @override
  String get aboutLicenseBody =>
      'Akhara, GNU General Public License sürüm 3 altında özgür bir yazılımdır. Onu kullanabilir, inceleyebilir, paylaşabilir ve değiştirebilirsiniz; kopyalar ve değiştirilmiş sürümler aynı lisans altında kalır. Hiçbir garanti verilmez.';

  @override
  String get thirdPartyLicenses => 'Üçüncü taraf lisansları';

  @override
  String get contributors => 'Katkıda bulunanlar';

  @override
  String get contributorAuthor => 'yazar';

  @override
  String get contributorNotation =>
      'oynamamış piyonlar ve terfiler için FEN gösterimi';

  @override
  String get contributorFairyStockfish => 'Fairy-Stockfish, hakemin içinde';

  @override
  String get contributorConsultant => 'danışman';

  @override
  String get reportProblem => 'Sorun bildir';

  @override
  String reportProblemBody(String address) {
    return '$address adresine yazın: ne yaptığınızı, ne olduğunu ve ne beklediğinizi. Bir oyunda olduysa onun PGN’sini de gönderin: “PGN ile yaz” son turnuvanın oyunlarını e-postaya ekler ya da “PGN kaydet” ile kaydedilen dosyayı ekleyin.';
  }

  @override
  String get writeLetter => 'E-posta yaz';

  @override
  String get writeLetterWithPgn => 'PGN ile yaz';

  @override
  String get mailBodyTemplate => 'Ne yaptım:\n\nNe oldu:\n\nNe bekliyordum:\n';

  @override
  String get mailPgnInClipboard =>
      'PGN e-posta için çok uzun: panoda, “PGN:” satırının altına yapıştırın.';

  @override
  String mailNoClient(String address) {
    return 'Hiçbir e-posta uygulaması açılmadı: $address adresi panoda.';
  }

  @override
  String get endCheckmate => 'Şah mat';

  @override
  String endResignAdjudicated(String engine) {
    return 'Hakem kararı: $engine kayıp bir konum bildirdi';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine kural dışı bir hamle yaptı: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine süresini aştı';
  }

  @override
  String endFailure(String engine) {
    return '$engine çalışmayı durdurdu';
  }

  @override
  String endResigned(String engine) {
    return '$engine terk etti';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine kuralların vermediği bir sonuç öne sürdü: $claim';
  }

  @override
  String get endVariantRule => 'Oyunun kendi kuralı';

  @override
  String get causeFirstMove =>
      'Daha ilk hamlesinde hata verdi: büyük olasılıkla bu oyunu veya bu başlangıç konumunu bilmiyor.';

  @override
  String get causeIllegal =>
      'Genellikle bu oyuna uymayan bir ayar ya da motordaki bir hatadır.';

  @override
  String get causeTime =>
      'Yalnızca birkaç milisaniye gecikiyorsa süre payını artırın.';

  @override
  String get causeFailure => 'Motorun komutunu ve dosyalarını denetleyin.';

  @override
  String get causeFalseClaim =>
      'Motor bu oyunun kurallarını Akhara\'dan farklı uyguluyor.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine, oynadığı oyunlar arasında $game oyununu saymıyor.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine $game için değil $value için ayarlı: ayarlarındaki varyantı denetleyin.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine Chess960 rokunu bilmiyor (UCI_Chess960 seçeneği yok).';
  }

  @override
  String warnFailures(String ending) {
    return 'Üst üste ikinci hata: $ending.';
  }

  @override
  String get warnHeld => 'Turnuva sürsün mü, durdurulsun mu?';

  @override
  String get tryIt => 'Dene';

  @override
  String get mode => 'Mod';

  @override
  String get modeQuick => 'Hızlı maç';

  @override
  String get modeExact => 'Kesin karşılaştırma';

  @override
  String get modeNewVersion => 'Yeni sürüm';

  @override
  String get modeQuickHint =>
      'Her motor çifti için sırayla dört oyun: kimin daha iyi oynadığını görün.';

  @override
  String get modeExactHint =>
      'Her çift için 200 oyun: güç farkı yaklaşık ±40 Elo doğrulukla.';

  @override
  String get modeNewVersionHint =>
      'İki motor, önce yeni sürüm: yanıt belli olunca maç kendiliğinden durur.';

  @override
  String get modeOwnHint =>
      'Kendi ayarlarınız. Bir mod turların, hakem kararının ve SPRT\'nin yerini alır.';

  @override
  String get advanced => 'Gelişmiş';

  @override
  String get advancedHint => 'Hakem kararı, SPRT, süre payı, PGN dosyası';

  @override
  String get openingsBuiltIn => 'Yerleşik açılışlar';

  @override
  String get openingsPieces17 => '17 taşın dizilişleri';

  @override
  String get openingsHint =>
      'Her açılış renkler değiştirilerek iki kez oynanır. Açılış yoksa motorlar çoğu kez aynı oyunu yineler.';

  @override
  String get openingsNone =>
      'Bu oyunun yerleşik açılışı yok. Dosya olmadan motorlar çoğu kez aynı oyunu yineler.';

  @override
  String get problemEngineTimeControl =>
      'Bir motorun kendi süre kontrolü yanlış: saniye + artış yazın, noktayla, ör. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Süre kontrolü: saniye + artış yazın, noktayla, ör. 10+0.1.';

  @override
  String get problemSeed =>
      'Tohum: en çok 19 basamaklı bir tam sayı ya da boş.';

  @override
  String get problemOpeningsFile =>
      'Açılışlar: var olan bir dosya ya da başka açılışlar seçin.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0, elo1’den küçük; alpha ve beta 0 ile 0.5 arasında olmalı.';

  @override
  String estimate(String games, String time) {
    return 'Oyunlar: $games · yaklaşık $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Oyunlar: en çok $games · en fazla yaklaşık $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n sn';
  }

  @override
  String durationMinutes(String n) {
    return '$n dk';
  }

  @override
  String durationHours(String n) {
    return '$n sa';
  }

  @override
  String durationDays(String n) {
    return '$n gün';
  }

  @override
  String get history => 'Geçmiş';

  @override
  String get historyEmpty =>
      'Henüz turnuva yok. Her turnuva, biten ilk oyundan itibaren burada saklanır.';

  @override
  String get historyError => 'Turnuva kaydedilemedi';

  @override
  String get removeTournamentTitle => 'Turnuva silinsin mi?';

  @override
  String removeTournamentMessage(String date) {
    return '$date tarihli turnuva ve oyunları silinecek.';
  }

  @override
  String get statusInterrupted => 'Yarıda kaldı';

  @override
  String get guideLiveResultsFour =>
      'Ana menüdeki Geçmiş, her turnuvayı puan durumu, ayarları ve oyunlarıyla saklar; uygulama kapansa bile.';

  @override
  String get limitClock => 'Saat';

  @override
  String get limitNodes => 'Hamle başına düğüm';

  @override
  String get limitNodesHint =>
      'Saat yok: her motor hamle başına bu kadar konum arar, bu yüzden sonuçlar bilgisayarın yüküne bağlı değildir. Yalnızca UCI motorları.';

  @override
  String nodesValue(String nodes) {
    return 'Hamle başına $nodes düğüm';
  }

  @override
  String estimateGames(String games) {
    return 'Oyunlar: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Oyunlar: en çok $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Hamle başına düğüm UCI motorları ister: xboard’da böyle bir sınır yok. Saat seçin.';

  @override
  String warnPgnUnwritten(String file) {
    return '$file yazılamıyor: disk dolu mu? Oyunlar saklanıyor ve mümkün olur olmaz yazılacak.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file eksik: son oyunlar yazılamadı. PGN’yi aşağıdaki düğmeyle ya da Geçmiş’ten kaydedin.';
  }
}
