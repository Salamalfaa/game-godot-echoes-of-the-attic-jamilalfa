# Catatan desain dan implementasi

## Status kampanye

Project memiliki tiga season dengan tujuh episode tiap season. Semua **21 episode playable**, dapat dipilih dari menu **Season & Episode**, dimainkan berurutan, dan disimpan sebagai memori. Data cerita, NPC, petunjuk, mekanik, palet, serta teks pembuka/penutup berada di `scripts/story_catalog.gd`.

- **Season 1 — Rumah yang Mengingat:** foyer, lorong ingatan, loteng, arsip bawah rumah, kebun hujan, ruang foto, dan serambi fajar.
- **Season 2 — Kota Tanpa Gaung:** stasiun berkabut, pasar, rumah penjaga, menara air, kantor pos, terowongan pasang, dan mercusuar.
- **Season 3 — Peta Cahaya:** perpustakaan malam, desa salju, kebun jam, jurang hutan, ruang kartografer, persimpangan, dan ruang fajar.

Alur per episode dan arahan sketsa ada di [STORYBOARD_SEASON_01_03.md](STORYBOARD_SEASON_01_03.md); ringkasan mekanik ada di [GAME_DESIGN_REFERENCE.md](GAME_DESIGN_REFERENCE.md).

## Sistem permainan

| Elemen | Implementasi |
|---|---|
| Campaign | 21 level global, indeks season/episode, urutan otomatis, penutup season, dan akses episode langsung. |
| Ruang visual | Lingkungan 2D top-down dengan landmark ilustratif, penanda puzzle, cuaca, dan palet khas untuk seluruh 21 episode. |
| Maya | Gerak berakselerasi, sway langkah, kedipan, napas, dan lentera berayun. |
| NPC gema | Tokoh per episode memiliki warna, posisi, dialog, fokus interaksi, animasi bicara, dan progres percakapan tersimpan. |
| Season 1 | Stealth Shadow, tujuh halaman diari, melodi, penyelarasan cahaya, dan urutan ingatan tetap tersedia. |
| Episode 4–21 | Tiga petunjuk per episode; puzzle urutan, rute, arah cahaya, pengantaran, timing, atau pilihan. Pilihan mengubah narasi penutup. |
| Cerita | Kartu pembuka/penutup terhubung ke data episode dan lokasi; subtitle, skip, dan TTS mengikuti perangkat. |
| Progress | Memori mendukung level 1–21, puzzle, pilihan, koleksi, NPC, status season, dan percakapan. |
| Input | Keyboard, mouse, joystick virtual, dan tombol sentuh untuk aksi serta puzzle angka. |
| Audio | Musik, ambience adaptif, dan efek WAV project. |

## Kontrol

- **WASD / panah:** bergerak; **E** atau klik: periksa, bicara, ambil petunjuk, atau gunakan pintu.
- **F:** nyalakan/padamkan lentera; **Q / R:** putar cahaya lentera; **H:** sembunyi; **Space:** napas; **M:** audio; **Esc:** jeda.
- **1–3:** pola, pilihan, atau timing menurut episode; **1–7:** urutan ingatan Episode 3.
- Arsip: **A/D** memilih season, **W/S** memilih episode, **Enter** membuka memori. Mouse dapat dipakai untuk memilih baris dan menjalankan episode.
- Android: gunakan joystick dan tombol angka pada layar.

## Pemeriksaan proyek

`tools/story_catalog_smoke_test.gd` memeriksa jumlah, status, pemetaan, serta data episode. `tools/campaign_smoke_test.gd` memeriksa pembuka, pengambilan bukti, penyelesaian puzzle, pintu keluar, dan transisi Episode 4–21.

Kredit tim tercantum di README. Pengukuran sentuhan dan performa Android masih perlu dikonfirmasi pada perangkat fisik.
