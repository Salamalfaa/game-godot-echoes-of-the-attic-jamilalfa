# Echoes of the Attic — Gema di Loteng

Petualangan puzzle naratif 2D tentang Maya, ingatan keluarga, dan perjalanan dari rumah masa kecil ke kota pesisir dan hutan.

## Kampanye

Semua **21 episode dalam tiga season dapat dimainkan**. Pilih **SEASON & EPISODE** untuk membuka episode langsung, atau ikuti cerita berurutan sampai akhir Season 3. Memori menyimpan progress, puzzle, percakapan, dan pilihan pemain.

- **Season 1 — Rumah yang Mengingat:** foyer, lorong Shadow, loteng, arsip, kebun hujan, galeri foto, serambi fajar.
- **Season 2 — Kota Tanpa Gaung:** stasiun kabut, pasar, rumah penjaga, menara air, kantor pos, terowongan pasang, mercusuar.
- **Season 3 — Peta Cahaya:** perpustakaan malam, desa salju, kebun jam, jurang hutan, ruang kartografer, persimpangan, ruang fajar.

Semua 21 episode memakai ruang 2D top-down dengan landmark, pencahayaan, dan palet yang mengikuti lokasi serta season. Arsip menampilkan ilustrasi khusus setiap episode. Kontrol, puzzle, tokoh gema, dan progres kampanye tersedia di seluruh season. Baca [STORYBOARD_SEASON_01_03.md](STORYBOARD_SEASON_01_03.md) untuk alur dan arahan visual.

Di **Pengaturan**, atur volume, audio permainan, narasi cerita, serta mode tenang. Game menggunakan tampilan 2D di seluruh layar dan episode. Pilihan audio tersimpan otomatis. Semua kartu cerita dan pilihan akhir memiliki narasi WAV Bahasa Indonesia yang dibuat lokal dengan Piper. Baca `audio/narration/VOICE_NOTICE.txt` sebelum mendistribusikan audio; model sumber membatasi penggunaan komersial.

## Kontrol

- **PC / laptop / Mac:** **WASD / panah** bergerak; **E / klik kiri** bicara, memeriksa, mengambil, atau membuka; **F / klik kanan** menyalakan atau memadamkan lentera.
- **Q / R:** putar lentera; **H:** bersembunyi; tahan **Space** saat diam untuk menarik napas; **Esc:** jeda; **M:** audio.
- **1–3:** puzzle nada; **1–7:** menyusun ingatan saat diminta.
- **Android / iPhone / iPad:** joystick kiri untuk bergerak, tombol sentuh untuk aksi. Tombol angka dan putar lentera muncul ketika teka-teki memerlukannya.

## Menjalankan di Perangkat

- **Windows:** jalankan `build/Windows/Echoes_of_the_Attic.exe`. Untuk membangun ulang sebagai satu file, pasang template ekspor Windows Godot 4.7.2 lalu jalankan `powershell -ExecutionPolicy Bypass -File tools\export_windows_single_file.ps1`. Script ini mengekspor game GDScript tanpa addon editor C#; data game tertanam di dalam `.exe`. Untuk menjalankan project dari editor, buka `project.godot` dengan Godot 4.7.2 .NET lalu tekan **F5** / klik **Run**.
- **Mac:** jalankan aplikasi game macOS jika sudah tersedia. Jika memakai project, buka `project.godot` di Godot; kontrolnya sama seperti PC.
- **Android:** pasang APK Android, buka game, pilih **Mulai Perjalanan**, lalu pilih memori kosong untuk memulai.
- **iPhone / iPad:** gunakan build iOS yang sudah disiapkan untuk perangkat tersebut. Kontrol sentuh sama seperti Android.
- Project ini memiliki preset export Android. Build macOS dan iOS perlu disiapkan tersendiri sebelum dapat dipasang di perangkat Apple.

## Project

- Gunakan Godot 4.7.2 .NET saat membuka editor karena addon Godot-MCP ditulis dalam C#. Game menggunakan GDScript dan dapat dijalankan sebagai runtime standar.
- Build kode addon dengan `dotnet build Echoes_of_the_Attic.csproj`.
- Lihat [DESIGN_NOTES.md](DESIGN_NOTES.md) dan [GAME_DESIGN_REFERENCE.md](GAME_DESIGN_REFERENCE.md).
- Pemeriksaan katalog, kampanye, label status episode, hover cursor, simpan/muat, pemetaan semua 73 WAV narasi, kontrol sentuh multi-jari, dan penutupan tersedia di skrip smoke test pada folder `tools`.
- Untuk membangun ulang suara, jalankan `Godot_v4.7.2-stable_win64_console.exe --headless --path . --script tools/export_story_narration.gd`, pasang dependensi dengan `python -m pip install -r tools/requirements-narration.txt`, lalu jalankan `python tools/generate_story_narration.py --manifest .godot/story_narration_manifest.json --model <path-ke-id_ID-news_tts-medium.onnx>`. Suara dan lisensinya dicatat pada `audio/narration/VOICE_NOTICE.txt`.
- Untuk pengujian APK di AVD, pilih grafis Hardware/host. Mode SwiftShader pada emulator ini menampilkan layar hitam akibat error shader GLES; APK tampil normal ketika AVD memakai host GPU.

## Tim

- **M. Jamil Salam Alfaris (2495114041)** — developer inti dan pembuat project.
- **M. ENDRIENDSA IRFAN ALFARA (2495114024)** — anggota tim pengembang kedua.
