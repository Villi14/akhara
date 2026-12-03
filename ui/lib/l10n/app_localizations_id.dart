// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get boardSection => 'Papan';

  @override
  String get cancel => 'Batal';

  @override
  String get classic => 'Klasik';

  @override
  String get contrast => 'Kontras';

  @override
  String get cream => 'Krem';

  @override
  String get docs => 'Dokumen';

  @override
  String get emerald => 'Zamrud';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystemDefault => 'Bahasa sistem';

  @override
  String get lavender => 'Lavender';

  @override
  String get mahogany => 'Mahoni';

  @override
  String get mainMenuGames => 'Permainan';

  @override
  String get midnight => 'Tengah malam';

  @override
  String get mint => 'Mint';

  @override
  String get mist => 'Kabut';

  @override
  String get moveHistoryTitle => 'Riwayat Langkah';

  @override
  String get moveListEmpty => 'Langkah akan muncul di sini';

  @override
  String get ocean => 'Samudra';

  @override
  String get options => 'Opsi';

  @override
  String get paper => 'Kertas';

  @override
  String get quickSelect => 'Pilih Cepat';

  @override
  String get reset => 'Atur Ulang';

  @override
  String get resetAllSettings => 'Atur ulang semua pengaturan';

  @override
  String get resetSettingsMessage =>
      'Yakin ingin mengembalikan semua pengaturan ke bawaannya?';

  @override
  String get resetSettingsTitle => 'Atur Ulang Pengaturan?';

  @override
  String get rosewood => 'Sonokeling';

  @override
  String get settings => 'Pengaturan';

  @override
  String get sky => 'Langit';

  @override
  String get slate => 'Batu tulis';

  @override
  String get uiSection => 'Antarmuka';

  @override
  String get walnut => 'Kenari';

  @override
  String get wood => 'Ek';

  @override
  String get engines => 'Mesin';

  @override
  String get engine => 'Mesin';

  @override
  String get tournament => 'Turnamen';

  @override
  String get liveGames => 'Permainan langsung';

  @override
  String get addEngine => 'Tambah mesin';

  @override
  String get noEnginesYet =>
      'Belum ada mesin: tambahkan dengan «Tambah mesin».';

  @override
  String get selectEngineHint => 'Pilih mesin di kiri untuk mengeditnya.';

  @override
  String get noCommand => 'tanpa perintah';

  @override
  String get engineName => 'Nama';

  @override
  String get engineCommand => 'Perintah (program dan argumen)';

  @override
  String get engineDirectory => 'Folder kerja';

  @override
  String get engineOwnTimeControl => 'Kontrol waktu sendiri';

  @override
  String get engineOwnTimeControlHint =>
      'Detik + tambahan; kosong = milik turnamen';

  @override
  String get engineRestart => 'Proses baru tiap permainan';

  @override
  String get engineRestartSubtitle =>
      'Jalankan ulang mesin untuk tiap permainan';

  @override
  String get nnue => 'NNUE';

  @override
  String get nnueOnSubtitle => 'Aktif';

  @override
  String nnueOffSubtitle(String name) {
    return 'Nonaktif: bermain sebagai «$name»';
  }

  @override
  String get readOptions => 'Baca opsi dari mesin';

  @override
  String get readOptionsAgain => 'Baca opsi lagi';

  @override
  String get readingOptions => 'Membaca opsi…';

  @override
  String get uciOptions => 'Opsi UCI';

  @override
  String get uciOptionsHint =>
      'Opsi yang diubah (*) dikirim ke mesin. Setelah mengubah VariantPath, baca opsi lagi.';

  @override
  String get remove => 'Hapus';

  @override
  String get removeEngineTitle => 'Hapus mesin?';

  @override
  String removeEngineMessage(String name) {
    return '$name akan dihapus dari daftar dan dari turnamen.';
  }

  @override
  String get choose => 'Pilih…';

  @override
  String get akharaBinary => 'Program akhara';

  @override
  String get akharaBinaryAutomatic => 'Kosong = dicari otomatis';

  @override
  String akharaUsing(String path) {
    return 'Memakai $path';
  }

  @override
  String get akharaNotFound => 'Tidak ditemukan: pilih program akhara';

  @override
  String get playingEngines => 'Mesin menurut urutan main';

  @override
  String get playingEnginesHint =>
      'Ketuk mesin untuk menambah atau mengeluarkannya. Roda gigi membuka pengaturannya; tombol salin menambah satu lagi untuk diatur berbeda.';

  @override
  String get noEnginesForTournament => 'Belum ada mesin: tambahkan di Mesin.';

  @override
  String ownTimeControlValue(String tc) {
    return 'Kontrol waktu sendiri $tc';
  }

  @override
  String get format => 'Format';

  @override
  String get roundRobin => 'Setengah kompetisi';

  @override
  String get gauntlet => 'Gauntlet';

  @override
  String get roundRobinHint => 'Setiap mesin melawan setiap mesin lain.';

  @override
  String get gauntletHint =>
      'Mesin pertama melawan setiap mesin lain; mesin lain tidak saling bertanding.';

  @override
  String get next => 'Berikutnya';

  @override
  String get gameSettings => 'Pengaturan permainan';

  @override
  String get games => 'Permainan';

  @override
  String get engineSettingsHint =>
      'Ketuk roda gigi pada mesin untuk mengaturnya di sini: kekuatan, NNUE, opsi lain.';

  @override
  String get rounds => 'Babak';

  @override
  String get gamesAtOnce => 'Permainan sekaligus';

  @override
  String get event => 'Acara';

  @override
  String get time => 'Waktu';

  @override
  String get timeControl => 'Kontrol waktu';

  @override
  String get timeControlHint => 'Detik + tambahan, mis. 10+0.1';

  @override
  String get timeMargin => 'Kelonggaran (md)';

  @override
  String get openings => 'Pembukaan';

  @override
  String get openingsFile => 'Berkas FEN / EPD';

  @override
  String get openingsFileHint => 'Kosong = posisi awal ortodoks';

  @override
  String get randomOrder => 'Urutan acak';

  @override
  String get randomOrderSubtitle => 'Acak pembukaan sekali, menurut seed';

  @override
  String get seed => 'Seed';

  @override
  String get seedHint => 'Kosong = acak';

  @override
  String get adjudication => 'Adjudikasi';

  @override
  String get adjudicationHint => '0 = nonaktif. Nilai dalam seperseratus pion.';

  @override
  String get drawFromMove => 'Remis mulai langkah';

  @override
  String get drawMoves => 'Remis: langkah';

  @override
  String get drawScore => 'Remis: |nilai|';

  @override
  String get resignMoves => 'Menyerah: langkah';

  @override
  String get resignScore => 'Menyerah: nilai';

  @override
  String get maxMoves => 'Langkah maksimum';

  @override
  String get sprt => 'SPRT';

  @override
  String get sprtSubtitle => 'Dua mesin; babak adalah batas atas';

  @override
  String get pgnFile => 'Tambahkan permainan ke';

  @override
  String get pgnFileHint =>
      'Kosong = tidak ada; Permainan langsung juga bisa menyimpannya';

  @override
  String get tournamentRunning => 'Turnamen sedang berjalan.';

  @override
  String get problemNoAkhara =>
      'Program akhara tidak ditemukan: atur jalurnya di Pengaturan.';

  @override
  String get problemTooFewEngines => 'Pilih minimal dua mesin.';

  @override
  String get problemSameName => 'Dua mesin terpilih bernama sama.';

  @override
  String get problemSprtNeedsTwo => 'SPRT butuh tepat dua mesin.';

  @override
  String get noTournamentYet => 'Belum ada turnamen: siapkan di Turnamen.';

  @override
  String get statusRunning => 'Berjalan';

  @override
  String get statusStarting => 'Memulai';

  @override
  String get statusFinished => 'Selesai';

  @override
  String get statusStopped => 'Dihentikan';

  @override
  String get statusPaused => 'Dijeda';

  @override
  String get statusFailed => 'Gagal';

  @override
  String gamesProgress(int done, String total) {
    return '$done / $total permainan';
  }

  @override
  String seedValue(int seed) {
    return 'Seed $seed';
  }

  @override
  String gameAndRound(int number, String round) {
    return 'Permainan $number · babak $round';
  }

  @override
  String get startPosition => 'Posisi awal';

  @override
  String moveInfo(int number, String san, int ms) {
    return 'Langkah $number: $san ($ms md)';
  }

  @override
  String get standings => 'Klasemen';

  @override
  String get pointsShort => 'Poin';

  @override
  String get winDrawLossShort => 'M-S-K';

  @override
  String sprtAccepted(String hypothesis) {
    return '$hypothesis diterima';
  }

  @override
  String get finishedGames => 'Permainan selesai';

  @override
  String get stop => 'Hentikan';

  @override
  String get pauseTournament => 'Jeda';

  @override
  String get resumeTournament => 'Lanjutkan';

  @override
  String get savePgn => 'Simpan PGN';

  @override
  String get startTournament => 'Mulai';
}
