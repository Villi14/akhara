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
}
