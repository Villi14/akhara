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
  String get piecesSection => 'Buah';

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
      'Detik + tambahan; kosong = milik turnamen · nodes=100000';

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
  String get gameVariant => 'Permainan';

  @override
  String get akharaGame => 'Akhara: 17 bidak';

  @override
  String get variantHint =>
      'Permainan lain diwasiti aturan Fairy-Stockfish; mesin UCI menerima UCI_Variant (dan VariantPath), mesin xboard “variant NAME”';

  @override
  String get variantFile => 'Berkas varian';

  @override
  String get variantFileHint =>
      'Sebuah variants.ini; permainannya masuk ke daftar';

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
  String get sprtGain => 'Peningkatan';

  @override
  String get sprtNoRegression => 'Tanpa kemunduran';

  @override
  String get sprtGainHint =>
      'Apakah mesin pertama lebih kuat dari yang kedua? Untuk perubahan yang diharapkan menambah kekuatan.';

  @override
  String get sprtNoRegressionHint =>
      'Apakah mesin pertama tidak lebih lemah dari yang kedua? Untuk perbaikan atau penyederhanaan.';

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
  String get problemMixedProtocols =>
      'Semua mesin harus memakai protokol yang sama: atur semuanya ke UCI atau semuanya ke xboard.';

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

  @override
  String get skipOnboarding => 'Lewati';

  @override
  String get onboardingTabOverview => 'Ringkasan';

  @override
  String get onboardingTabPieces => 'Buah';

  @override
  String get onboardingSectionsLabel => 'Bagian';

  @override
  String get onboardingOverviewHighlightsTitle => 'Yang bisa kamu harapkan';

  @override
  String get onboardingPieceKnightLeaps => 'Lompatan kuda';

  @override
  String get rulesAtAGlance => 'Aturan Sekilas';

  @override
  String get learnAkhara => 'Mengenal Akhara';

  @override
  String get guideFeaturePieces => '17 bidak';

  @override
  String get guideFeatureEngines => 'UCI · xboard';

  @override
  String get guideFeatureLive => 'Klasemen langsung';

  @override
  String get guideOverviewTitle =>
      'Arena tempat mesin catur saling bertanding.';

  @override
  String get guideOverviewBody =>
      'Akhara menjalankan pertandingan dan turnamen antar mesin UCI atau xboard, dengan 17 bidak dasar atau varian Fairy-Stockfish mana pun; Akhara sendiri tidak bermain. Wasit memeriksa setiap langkah — Fairy-Stockfish tertanam di dalamnya dan mewasiti setiap varian dengan aturannya sendiri — dan Anda menonton permainan secara langsung serta menyimpannya sebagai PGN.';

  @override
  String get guideHighlightOne =>
      'Tambahkan mesin sekali di Mesin, UCI atau xboard: Akhara membaca opsinya dan menyimpan pengaturan Anda.';

  @override
  String get guideHighlightTwo =>
      'Siapkan setengah kompetisi atau gauntlet di Turnamen, lalu tekan Mulai.';

  @override
  String get guideHighlightThree =>
      'Ikuti setiap permainan di Permainan langsung: papan, jam, klasemen dengan Elo, dan PGN untuk disimpan.';

  @override
  String get guidePiecesTitle =>
      'Tujuh belas bidak dari tiga bagian sederhana.';

  @override
  String get guidePiecesBody =>
      'Secara ortogonal bidak tidak bergerak, maju satu petak (W), atau sejauh apa pun (R); secara diagonal tidak, satu petak (F), atau sejauh apa pun (B); dan melompat seperti kuda (N) atau tidak. 3 × 3 × 2 − 1 = 17: raja, menteri, benteng, gajah, dan kuda, serta dua belas lainnya.';

  @override
  String get guidePieceOrthStep => 'Satu petak secara ortogonal (W)';

  @override
  String get guidePieceOrthSlide => 'Sejauh apa pun secara ortogonal (R)';

  @override
  String get guidePieceDiagStep => 'Satu petak secara diagonal (F)';

  @override
  String get guidePieceDiagSlide => 'Sejauh apa pun secara diagonal (B)';

  @override
  String get guidePieceKnight => 'Melompat seperti kuda (N)';

  @override
  String get guidePieceRoyal => 'Kerajaan: tidak boleh dibiarkan dalam skak';

  @override
  String guidePieceLetter(String letter) {
    return 'Huruf FEN $letter';
  }

  @override
  String get guideStepsAndSlides => 'Langkah dan luncuran';

  @override
  String get guideRuleOne =>
      'Selebihnya aturan catur: skak, skakmat, remis karena tidak bisa melangkah, dan pengulangan berlaku seperti biasa.';

  @override
  String get guideRuleTwo =>
      'Pihak yang tidak memulai dengan pasukan ortodoks bermain dengan aturan varian: tanpa rokade, pion juga bisa promosi menjadi A, C, dan M, dan setiap pion boleh maju dua petak sekali dari baris mana pun.';

  @override
  String get guideRuleThree =>
      'Pion tidak pernah promosi menjadi sembilan bidak baru; selama bidak itu ada di papan, aturan lima puluh langkah dan materi tidak cukup tidak berlaku.';

  @override
  String get guideEnginesTitle =>
      'Tambahkan mesin sekali, pakai di setiap turnamen.';

  @override
  String get guideEnginesBody =>
      'Mesin adalah program yang berbicara UCI atau xboard. Akhara menjalankannya sebagai proses terpisah, membaca opsi yang ditawarkannya, mengirim yang Anda ubah, dan menggantinya jika gagal.';

  @override
  String get guideEnginesStepsTitle => 'Menambahkan mesin';

  @override
  String get guideEnginesStepOne =>
      'Tekan Tambah mesin lalu pilih berkas program mesin: Akhara mencari sendiri protokolnya (UCI atau xboard), nama, dan opsinya. Bila perlu argumen, tambahkan ke perintahnya.';

  @override
  String get guideEnginesStepTwo =>
      'Opsinya (UCI option, xboard feature option) muncul di bawah, dan yang Anda ubah ditandai dengan *. Baca opsi lagi menanyai mesin sekali lagi.';

  @override
  String get guideEnginesStepThree =>
      'Fairy-Stockfish mempelajari 17 bidak dari berkas varian: atur VariantPath ke akhara17.ini dan UCI_Variant ke akhara17sides, lalu baca opsinya lagi. Lewat xboard: VariantPath sama, dan Varian ke akhara17sides.';

  @override
  String get guideEnginesStepFour =>
      'Mesin bisa punya kontrol waktu sendiri, dijalankan ulang setiap permainan, atau bermain dengan NNUE mati di bawah namanya sendiri.';

  @override
  String get guideTournamentTitle => 'Turnamen dalam dua langkah.';

  @override
  String get guideTournamentBody =>
      'Pertama format dan mesin yang bermain, lalu pengaturan permainan. Mulai berubah emas begitu semuanya siap.';

  @override
  String get guideTournamentEnginesTitle => 'Format dan mesin';

  @override
  String get guideTournamentEnginesOne =>
      'Setengah kompetisi: setiap mesin melawan semua mesin lain. Gauntlet: mesin pertama melawan masing-masing mesin lain.';

  @override
  String get guideTournamentEnginesTwo =>
      'Ketuk mesin untuk memasukkan atau mengeluarkannya. Ikon roda gigi membuka pengaturannya di samping daftar; tombol salin menambahkan salinan kedua dengan pengaturan lain, misalnya tanpa NNUE.';

  @override
  String get guideTournamentGamesGame =>
      'Permainan: 17 bidak dasar atau varian Fairy-Stockfish mana pun, bawaan atau dari variants.ini. Aturan Fairy-Stockfish mewasitinya, dan mesin diberi tahu permainannya: UCI_Variant dan VariantPath, atau variant di xboard.';

  @override
  String get guideTournamentGamesOne =>
      'Jumlah ronde dan berapa permainan berjalan bersamaan.';

  @override
  String get guideTournamentGamesTwo =>
      'Kontrol waktu dalam detik + tambahan, mis. 10+0.1.';

  @override
  String get guideTournamentGamesThree =>
      'Pembukaan: bawaan, susunan 17 buah, atau berkas FEN atau EPD, berurutan atau diacak menurut seed.';

  @override
  String get guideTournamentGamesFour =>
      'Ajudikasi mengakhiri permainan yang sudah jelas lebih awal: remis atau menyerah setelah skor sepakat selama beberapa langkah.';

  @override
  String get guideTournamentGamesFive =>
      'SPRT dengan dua mesin menghentikan pertandingan segera setelah uji memutuskan.';

  @override
  String get guideLiveTitle => 'Tonton setiap permainan saat dimainkan.';

  @override
  String get guideLiveBody =>
      'Permainan langsung menampilkan turnamen yang berjalan: papan permainan yang Anda pilih, kedua jam, langkah-langkah, dan klasemen saat berubah.';

  @override
  String get guideLiveResultsTitle => 'Klasemen dan hasil';

  @override
  String get guideLiveResultsOne =>
      'Klasemen memuat poin, menang-remis-kalah, dan Elo beserta galatnya; dengan SPRT, sebuah bilah menunjukkan sejauh mana uji berjalan.';

  @override
  String get guideLiveResultsTwo =>
      'Permainan yang selesai terkumpul dalam tabel; ketuk salah satu untuk memutarnya ulang di papan.';

  @override
  String get guideLiveResultsThree =>
      'Jeda menahan turnamen dan Hentikan mengakhirinya; Simpan PGN menyimpan permainan yang selesai.';

  @override
  String get guideLiveKeysTitle => 'Papan ketik';

  @override
  String get guideLiveKeysOne =>
      '← dan → menelusuri langkah; Home dan End melompat ke awal dan ke langkah terakhir.';

  @override
  String get guideLiveKeysTwo =>
      'Spasi menghentikan papan di langkah saat ini, atau mengikuti permainan lagi.';

  @override
  String get engineProtocol => 'Protokol';

  @override
  String get engineVariant => 'Varian';

  @override
  String get engineVariantHint =>
      'xboard: dikirim sebagai “variant NAME” sebelum setiap partai';

  @override
  String get onboardingTabProtocols => 'Protokol';

  @override
  String get guideProtocolsTitle => 'Perintah antara Akhara dan mesin.';

  @override
  String get guideProtocolsBody =>
      'Setiap mesin berbicara UCI atau xboard (CECP), sesuai Protokol-nya; langkah ke dua arah ditulis dalam koordinat (e2e4, e7e8q, e1g1). Semua perintah kedua protokol: titik penuh menandai yang dipakai Akhara, titik kosong yang tidak.';

  @override
  String get guideTermsTab => 'Istilah';

  @override
  String get guideTermsTitle =>
      'Kata-kata dalam pertandingan mesin, dengan bahasa sederhana.';

  @override
  String get guideTermsBody =>
      'Arti pengaturan, klasemen, dan bilah uji, serta aturan catur yang mengakhiri permainan.';

  @override
  String get termSprt =>
      'Uji rasio peluang berurutan: pertandingan dua mesin yang berhenti begitu hasilnya jelas, bukan setelah jumlah permainan tertentu.';

  @override
  String get termHypotheses =>
      'Dua jawaban yang dipilih oleh uji. H0: mesin pertama lebih kuat dari yang kedua hanya sebesar elo0; H1: sebesar elo1.';

  @override
  String get termBounds =>
      'Batas dalam Elo untuk mesin pertama. [0, 5] menanyakan apakah versi baru lebih kuat; [-5, 0], apakah tidak lebih lemah. Makin dekat batasnya, makin banyak permainan yang diperlukan.';

  @override
  String get termErrors =>
      'Peluang putusan salah yang diterima: alpha, menerima H1 padahal H0 benar; beta, menerima H0 padahal H1 benar. 0.05 berarti 5%.';

  @override
  String get termLlr =>
      'Log rasio kemungkinan: seberapa kuat permainan mendukung H1 terhadap H0. Di batas atas H1 diterima, di batas bawah H0; dengan alpha dan beta 0.05 nilainya ±2.94. Bilah di Permainan langsung menunjukkannya.';

  @override
  String get termRounds =>
      'Pada SPRT, batas terlama pertandingan. Jika habis sebelum suatu batas tercapai, uji tidak memberi putusan.';

  @override
  String get termElo =>
      'Selisih kekuatan yang dihitung dari skor: 0 berarti imbang 50%, +100 sekitar 64%, +200 sekitar 76%. Di klasemen, terhadap lawan-lawan mesin dalam turnamen ini.';

  @override
  String get termMargin =>
      'Galat Elo dengan kepercayaan 95%. Selama lebih besar dari Elo itu sendiri, hasilnya belum menunjukkan siapa yang lebih kuat.';

  @override
  String get termWdl =>
      'Menang, remis, dan kalah. Menang bernilai 1 poin, remis ½.';

  @override
  String get termLos =>
      'Peluang keunggulan: kemungkinan mesin lebih kuat dari lawannya, menurut kemenangan dan kekalahannya. Baris perintah akhara menampilkannya.';

  @override
  String get termTimeControl =>
      'Waktu tiap mesin. 10+0.1 berarti 10 detik untuk permainan dan tambahan 0.1 tiap langkah.';

  @override
  String get termTimeMargin =>
      'Seberapa jauh mesin boleh melewati waktunya sebelum kalah karena waktu.';

  @override
  String get termOpenings =>
      'Posisi awal permainan, agar permainan berbeda-beda. Masing-masing dimainkan dua kali dengan warna ditukar, jadi tidak ada mesin yang diuntungkan.';

  @override
  String get termAdjudication =>
      'Mengakhiri permainan lebih awal menurut penilaian mesin sendiri: remis bila keduanya melihat posisi seimbang, kalah bagi yang menilai posisinya kalah.';

  @override
  String get termCp =>
      'Centipawn, seperseratus pion: nilai 150 berarti keunggulan satu setengah pion.';

  @override
  String get termNnue =>
      'Jaringan saraf kecil yang dipakai mesin untuk menilai posisi di prosesor. Tanpanya, mesin memakai penilaian yang ditulis tangan, jika punya.';

  @override
  String get termDepthName => 'Kedalaman';

  @override
  String get termDepth =>
      'Berapa setengah langkah ke depan yang dihitung mesin. Setengah langkah adalah langkah satu pihak.';

  @override
  String get termFen =>
      'Posisi dalam satu baris teks: bidak, giliran, hak rokade. EPD sama dengan tambahan catatan, dipakai untuk daftar pembukaan.';

  @override
  String get termPgn =>
      'Format teks untuk permainan: pemain, hasil, dan langkah. Semua program catur membacanya.';

  @override
  String get termsChessTitle => 'Aturan catur';

  @override
  String get termStalemateName => 'Buntu (stalemate)';

  @override
  String get termStalemate =>
      'Pihak yang mendapat giliran tidak punya langkah sah dan tidak sedang diskak: remis.';

  @override
  String get termRepetitionName => 'Pengulangan tiga kali';

  @override
  String get termRepetition =>
      'Posisi yang sama muncul untuk ketiga kalinya: remis.';

  @override
  String get termFiftyName => 'Aturan lima puluh langkah';

  @override
  String get termFifty =>
      'Lima puluh langkah tiap pihak tanpa memakan bidak dan tanpa langkah pion: remis.';

  @override
  String get termMaterialName => 'Materi tidak cukup';

  @override
  String get termMaterial =>
      'Tidak ada pihak yang punya cukup bidak untuk skakmat, misalnya raja lawan raja: remis.';

  @override
  String get termPromotionName => 'Promosi';

  @override
  String get termPromotion =>
      'Pion yang mencapai baris terakhir berubah menjadi bidak lain.';

  @override
  String get termCastlingName => 'Rokade';

  @override
  String get termCastling =>
      'Raja dan benteng bergerak bersama, jika keduanya belum bergerak, tidak ada bidak di antaranya, dan raja tidak melewati petak yang diserang.';

  @override
  String get termEnPassantName => 'En passant';

  @override
  String get termEnPassant =>
      'Pion yang baru saja maju dua petak dapat dimakan seolah-olah maju satu petak, hanya pada langkah berikutnya.';

  @override
  String get protoUciToEngine => 'UCI: ke mesin';

  @override
  String get protoUciFromEngine => 'UCI: dari mesin';

  @override
  String get protoXboardToEngine => 'xboard: ke mesin';

  @override
  String get protoXboardFromEngine => 'xboard: dari mesin';

  @override
  String get protoXboardFeatures => 'xboard: features (fitur)';

  @override
  String get protoUci1 => 'beralih ke UCI; mesin menjawab id, option dan uciok';

  @override
  String get protoUci2 => 'informasi tambahan dari mesin';

  @override
  String get protoUci3 => 'tunggu sampai mesin siap (readyok)';

  @override
  String get protoUci4 => 'mengatur opsi; Akhara mengirim yang Anda ubah';

  @override
  String get protoUci5 => 'mendaftarkan mesin berproteksi';

  @override
  String get protoUci6 => 'posisi berikutnya dari partai baru';

  @override
  String get protoUci7 =>
      'posisi; Akhara mengirim fen dan semua langkah dari awal';

  @override
  String get protoUci8 =>
      'mencari dengan kedua jam dan tambahan dalam milidetik';

  @override
  String get protoUci9 => 'langkah hingga kontrol waktu berikutnya';

  @override
  String get protoUci10 => 'mencari hingga kedalaman, jumlah node, atau mat';

  @override
  String get protoUci11 => 'mencari tepat selama ini';

  @override
  String get protoUci12 => 'mencari sampai stop';

  @override
  String get protoUci13 => 'hanya mencari langkah ini';

  @override
  String get protoUci14 => 'berpikir di waktu lawan';

  @override
  String get protoUci15 => 'hentikan pencarian sekarang';

  @override
  String get protoUci16 => 'lawan memainkan langkah yang diharapkan';

  @override
  String get protoUci17 =>
      'keluar; Akhara menghentikan proses setengah detik kemudian';

  @override
  String get protoUci18 => 'nama dan pembuat mesin';

  @override
  String get protoUci19 => 'akhir jabat tangan';

  @override
  String get protoUci20 => 'jawaban untuk isready';

  @override
  String get protoUci21 =>
      'sebuah opsi: check, spin, combo, string, atau button';

  @override
  String get protoUci22 => 'langkahnya; wasit memeriksanya';

  @override
  String get protoUci23 => 'balasan yang diharapkan; diabaikan';

  @override
  String get protoUci24 =>
      'nilai; yang terakhir sebelum langkah dihitung untuk adjudikasi';

  @override
  String get protoUci25 => 'menandai nilai sebagai batas; tanda diabaikan';

  @override
  String get protoUci26 => 'kedalaman pencarian';

  @override
  String get protoUci27 => 'waktu, node, dan kecepatan';

  @override
  String get protoUci28 => 'variasi utama';

  @override
  String get protoUci29 => 'langkah yang sedang dicari';

  @override
  String get protoUci30 => 'pemakaian hash, hit tablebase, beban CPU';

  @override
  String get protoUci31 => 'teks bebas';

  @override
  String get protoUci32 => 'sanggahan dan jalur yang sedang dicari';

  @override
  String get protoUci33 => 'status proteksi dan pendaftaran';

  @override
  String get protoXb1 => 'beralih ke mode xboard';

  @override
  String get protoXb2 =>
      'versi protokol; Akhara mengirim 2 dan menunggu features 2 dtk; tanpa itu: versi 1';

  @override
  String get protoXb3 => 'jawaban atas feature; Akhara menerima semuanya';

  @override
  String get protoXb4 => 'partai baru dari posisi awal';

  @override
  String get protoXb5 => 'mainkan varian ini';

  @override
  String get protoXb6 =>
      'jalankan langkah yang diberikan, jangan berpikir; Akhara menahan mesin versi 2 di sini';

  @override
  String get protoXb7 => 'berpikir dan melangkah untuk pihak yang giliran';

  @override
  String get protoXb8 => 'mainkan pihak lain dan tunggu';

  @override
  String get protoXb9 => 'protokol 1: atur giliran dan pihak mesin';

  @override
  String get protoXb10 => 'kontrol waktu; Akhara mengirim level 0 MIN:SS INC';

  @override
  String get protoXb11 => 'detik tetap per langkah / kedalaman tetap';

  @override
  String get protoXb12 => 'hitung waktu dalam node';

  @override
  String get protoXb13 => 'jam sendiri dan lawan dalam perseratus detik';

  @override
  String get protoXb14 => 'langkah lawan; SAN setelah san=1';

  @override
  String get protoXb15 => 'melangkah sekarang';

  @override
  String get protoXb16 => 'tunggu pong N';

  @override
  String get protoXb17 => 'lawan menawarkan remis';

  @override
  String get protoXb18 => 'partai selesai';

  @override
  String get protoXb19 =>
      'mengatur posisi; Akhara mengirimnya bila awal tidak ortodoks';

  @override
  String get protoXb20 => 'protokol 1: menyusun posisi bidak demi bidak';

  @override
  String get protoXb21 => 'petunjuk / langkah buku';

  @override
  String get protoXb22 => 'membatalkan satu / dua langkah';

  @override
  String get protoXb23 =>
      'berpikir di waktu lawan aktif / nonaktif; Akhara mengirim easy';

  @override
  String get protoXb24 =>
      'keluaran berpikir aktif / nonaktif; Akhara mengirim post';

  @override
  String get protoXb25 => 'mode analisis dan keluar darinya';

  @override
  String get protoXb26 => 'tentang lawan dan server catur';

  @override
  String get protoXb27 => 'jeda dan lanjutkan';

  @override
  String get protoXb28 => 'memori, thread, tabel akhir permainan';

  @override
  String get protoXb29 =>
      'mengatur opsi; Akhara mengirim yang diubah, kotak centang 1 atau 0';

  @override
  String get protoXb30 => 'tambahan analisis dan sorotan papan';

  @override
  String get protoXb31 => 'keluar';

  @override
  String get protoXb32 => 'fitur mesin; lihat di bawah';

  @override
  String get protoXb33 =>
      'langkah: koordinat, O-O, atau SAN; Akhara menerjemahkannya';

  @override
  String get protoXb34 =>
      'keluaran berpikir: nilai dalam centipawn, 100000+N mat dalam N';

  @override
  String get protoXb35 => 'jawaban untuk ping';

  @override
  String get protoXb36 => 'mesin menyerah dan kalah';

  @override
  String get protoXb37 =>
      'klaim hasil; bila menggantikan langkah, kalah sebagai klaim palsu';

  @override
  String get protoXb38 => 'menawarkan remis; diabaikan';

  @override
  String get protoXb39 => 'mesin menolak langkah yang diterima wasit; kalah';

  @override
  String get protoXb40 => 'perintah yang tidak dikenal mesin; diabaikan';

  @override
  String get protoXb41 => 'jawaban untuk hint';

  @override
  String get protoXb42 => 'pesan dan pertanyaan untuk pengguna';

  @override
  String get protoXb43 => 'pesan di server catur';

  @override
  String get protoXb44 => 'sorotan papan dan penyiapan varian untuk GUI';

  @override
  String get protoXb45 => '1: mesin menjawab ping';

  @override
  String get protoXb46 => '1: setboard sebagai ganti edit';

  @override
  String get protoXb47 => '1: langkah datang sebagai usermove MOVE';

  @override
  String get protoXb48 => '1: langkah dalam SAN dua arah';

  @override
  String get protoXb49 => 'nama mesin';

  @override
  String get protoXb50 => 'satu opsi, mis. Hash -spin 16 1 1024';

  @override
  String get protoXb51 => '0: proses baru untuk setiap partai';

  @override
  String get protoXb52 => '0: tunggu lebih lama, 1: features lengkap';

  @override
  String get protoXb53 => '0: tanpa time dan otim; Akhara tetap mengirimnya';

  @override
  String get protoXb54 => 'perintah mana yang dikenal mesin';

  @override
  String get protoXb55 => 'apakah ia ingin white/black, ics, dan name';

  @override
  String get protoXb56 => 'sinyal yang diharapkan mesin';

  @override
  String get protoXb57 => 'varian yang dimainkan mesin';

  @override
  String get protoXb58 => 'pengaturan mana yang diterima mesin';

  @override
  String get protoXb59 => 'apakah mesin mengenal tambahan ini';

  @override
  String get evalWhiteBetter => 'Putih lebih baik';

  @override
  String get evalBlackBetter => 'Hitam lebih baik';

  @override
  String get evalLevel => 'Seimbang';

  @override
  String evalDepth(int depth) {
    return 'kedalaman $depth';
  }

  @override
  String evalSeconds(String seconds) {
    return '$seconds dtk';
  }

  @override
  String get about => 'Tentang';

  @override
  String get aboutLicenseTitle => 'Lisensi';

  @override
  String get aboutLicenseBody =>
      'Akhara adalah perangkat lunak bebas di bawah GNU General Public License versi 3. Anda boleh menggunakan, mempelajari, membagikan, dan mengubahnya; salinan dan versi yang diubah tetap di bawah lisensi yang sama. Tanpa jaminan apa pun.';

  @override
  String get thirdPartyLicenses => 'Lisensi pihak ketiga';

  @override
  String get contributors => 'Kontributor';

  @override
  String get contributorAuthor => 'penulis';

  @override
  String get contributorNotation =>
      'notasi FEN untuk pion yang belum bergerak dan promosi';

  @override
  String get contributorFairyStockfish => 'Fairy-Stockfish, tertanam di wasit';

  @override
  String get contributorConsultant => 'konsultan';

  @override
  String get reportProblem => 'Laporkan masalah';

  @override
  String reportProblemBody(String address) {
    return 'Tulis ke $address: apa yang Anda lakukan, apa yang terjadi, dan apa yang Anda harapkan. Jika terjadi dalam sebuah permainan, kirim juga PGN-nya: “Tulis dengan PGN” memasukkan permainan turnamen terakhir ke surel, atau lampirkan berkas yang disimpan dengan “Simpan PGN”.';
  }

  @override
  String get writeLetter => 'Tulis surel';

  @override
  String get writeLetterWithPgn => 'Tulis dengan PGN';

  @override
  String get mailBodyTemplate =>
      'Yang saya lakukan:\n\nYang terjadi:\n\nYang saya harapkan:\n';

  @override
  String get mailPgnInClipboard =>
      'PGN terlalu panjang untuk surel: ada di papan klip, tempelkan di bawah “PGN:”.';

  @override
  String mailNoClient(String address) {
    return 'Tidak ada aplikasi surel yang terbuka: alamat $address ada di papan klip.';
  }

  @override
  String get endCheckmate => 'Sekakmat';

  @override
  String endResignAdjudicated(String engine) {
    return 'Adjudikasi: $engine melaporkan posisi kalah';
  }

  @override
  String endIllegalMove(String engine, String move) {
    return '$engine membuat langkah ilegal: $move';
  }

  @override
  String endTime(String engine) {
    return '$engine kehabisan waktu';
  }

  @override
  String endFailure(String engine) {
    return '$engine berhenti bekerja';
  }

  @override
  String endResigned(String engine) {
    return '$engine menyerah';
  }

  @override
  String endFalseClaim(String engine, String claim) {
    return '$engine mengklaim hasil yang tidak diberikan aturan: $claim';
  }

  @override
  String get endVariantRule => 'Aturan khusus permainan ini';

  @override
  String get causeFirstMove =>
      'Gagal pada langkah pertamanya: mungkin mesin tidak mengenal permainan ini atau posisi awal ini.';

  @override
  String get causeIllegal =>
      'Biasanya karena pengaturan yang tidak cocok dengan permainan ini, atau bug pada mesin.';

  @override
  String get causeTime =>
      'Jika terlambat hanya beberapa milidetik, tambah kelonggaran waktu.';

  @override
  String get causeFailure => 'Periksa perintah mesin dan berkas-berkasnya.';

  @override
  String get causeFalseClaim =>
      'Mesin menghitung aturan permainan ini secara berbeda dari Akhara.';

  @override
  String warnNoVariant(String engine, String game) {
    return '$engine tidak mencantumkan $game di antara permainan yang dimainkannya.';
  }

  @override
  String warnOtherVariant(String engine, String value, String game) {
    return '$engine diatur untuk $value, bukan $game: periksa varian di pengaturannya.';
  }

  @override
  String warnNoChess960(String engine) {
    return '$engine tidak mengenal rokade Chess960 (tidak ada opsi UCI_Chess960).';
  }

  @override
  String warnFailures(String ending) {
    return 'Kegagalan kedua berturut-turut: $ending.';
  }

  @override
  String get warnHeld => 'Lanjutkan turnamen atau hentikan?';

  @override
  String get tryIt => 'Coba';

  @override
  String get mode => 'Mode';

  @override
  String get modeQuick => 'Pertandingan cepat';

  @override
  String get modeExact => 'Perbandingan teliti';

  @override
  String get modeNewVersion => 'Versi baru';

  @override
  String get modeQuickHint =>
      'Empat permainan untuk tiap pasangan mesin, satu per satu: lihat siapa yang bermain lebih baik.';

  @override
  String get modeExactHint =>
      '200 permainan untuk tiap pasangan: selisih kekuatan dengan ketelitian sekitar ±40 Elo.';

  @override
  String get modeNewVersionHint =>
      'Dua mesin, versi baru di urutan pertama: pertandingan berhenti sendiri begitu jawabannya jelas.';

  @override
  String get modeOwnHint =>
      'Pengaturan Anda sendiri. Mode akan mengganti babak, adjudikasi, dan SPRT.';

  @override
  String get advanced => 'Lanjutan';

  @override
  String get advancedHint => 'Adjudikasi, SPRT, kelonggaran waktu, berkas PGN';

  @override
  String get openingsBuiltIn => 'Pembukaan bawaan';

  @override
  String get openingsPieces17 => 'Susunan 17 buah';

  @override
  String get openingsHint =>
      'Tiap pembukaan dimainkan dua kali dengan warna ditukar. Tanpa pembukaan, mesin sering mengulang permainan yang sama.';

  @override
  String get openingsNone =>
      'Permainan ini tidak punya pembukaan bawaan. Tanpa berkas, mesin sering mengulang permainan yang sama.';

  @override
  String get problemEngineTimeControl =>
      'Kontrol waktu sendiri sebuah mesin salah: tulis detik + tambahan, dengan titik, mis. 10+0.1.';

  @override
  String get problemTimeControl =>
      'Kontrol waktu: tulis detik + tambahan, dengan titik, mis. 10+0.1.';

  @override
  String get problemSeed =>
      'Seed: bilangan bulat hingga 19 angka, atau kosong.';

  @override
  String get problemOpeningsFile =>
      'Pembukaan: pilih berkas yang ada, atau pembukaan lain.';

  @override
  String get problemSprtBounds =>
      'SPRT: elo0 harus lebih kecil dari elo1, alpha dan beta di antara 0 dan 0.5.';

  @override
  String estimate(String games, String time) {
    return 'Permainan: $games · sekitar $time';
  }

  @override
  String estimateUpTo(String games, String time) {
    return 'Permainan: hingga $games · paling lama sekitar $time';
  }

  @override
  String durationSeconds(String n) {
    return '$n dtk';
  }

  @override
  String durationMinutes(String n) {
    return '$n mnt';
  }

  @override
  String durationHours(String n) {
    return '$n jam';
  }

  @override
  String durationDays(String n) {
    return '$n hari';
  }

  @override
  String get history => 'Riwayat';

  @override
  String get historyEmpty =>
      'Belum ada turnamen. Setiap turnamen disimpan di sini sejak permainan pertamanya selesai.';

  @override
  String get historyError => 'Turnamen tidak dapat disimpan';

  @override
  String get removeTournamentTitle => 'Hapus turnamen?';

  @override
  String removeTournamentMessage(String date) {
    return 'Turnamen tanggal $date dan permainannya akan dihapus.';
  }

  @override
  String get statusInterrupted => 'Terputus';

  @override
  String get guideLiveResultsFour =>
      'Riwayat di menu utama menyimpan setiap turnamen beserta klasemen, pengaturan, dan permainannya, juga setelah aplikasi ditutup.';

  @override
  String get limitClock => 'Jam';

  @override
  String get limitNodes => 'Node per langkah';

  @override
  String get limitNodesHint =>
      'Tanpa jam: tiap mesin menelusuri posisi sebanyak ini untuk setiap langkah, jadi hasilnya tidak bergantung pada beban komputer. Hanya mesin UCI.';

  @override
  String nodesValue(String nodes) {
    return '$nodes node per langkah';
  }

  @override
  String estimateGames(String games) {
    return 'Permainan: $games';
  }

  @override
  String estimateGamesUpTo(String games) {
    return 'Permainan: hingga $games';
  }

  @override
  String get problemNodesNeedUci =>
      'Node per langkah memerlukan mesin UCI: xboard tidak punya batas itu. Pilih jam.';

  @override
  String warnPgnUnwritten(String file) {
    return 'Tidak dapat menulis $file: apakah disk penuh? Permainan disimpan dan akan ditulis begitu bisa.';
  }

  @override
  String warnPgnIncomplete(String file) {
    return '$file tidak lengkap: permainan terakhir tidak dapat ditulis. Simpan PGN dengan tombol di bawah atau dari Riwayat.';
  }
}
