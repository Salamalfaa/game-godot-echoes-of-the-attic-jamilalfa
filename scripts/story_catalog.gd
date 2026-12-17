extends RefCounted

const SEASONS := [
	{
		"number": 1, "title": "RUMAH YANG MENGINGAT", "subtitle": "Maya, Raka, dan malam badai",
		"status": "PLAYABLE", "palette": ["#283047", "#a97d58", "#d5b988"],
		"episodes": [
			{"number": 1, "title": "Nada yang Tertinggal", "level_name": "THE FOYER", "environment": "house_foyer", "objective": "Ulangi melodi, temukan halaman pertama, dan bicara dengan Ibu.", "summary": "Maya kembali ke rumah masa kecil untuk mencari asal gema kotak musik Raka.", "playable": true},
			{"number": 2, "title": "Lorong yang Mengulang", "level_name": "THE MEMORY CORRIDOR", "environment": "memory_corridor", "objective": "Cari enam halaman, bicara dengan para gema, dan selaraskan cahaya.", "summary": "Setiap pintu mengulang sudut pandang berbeda tentang pencarian Raka.", "playable": true},
			{"number": 3, "title": "Nama di Balik Bayangan", "level_name": "THE ATTIC", "environment": "attic", "objective": "Temui Raka dan susun tujuh ingatan.", "summary": "Maya menghadapi kenangan paling berat tanpa melawan bayangan dengan kekerasan.", "playable": true},
			{"number": 4, "title": "Ruang yang Tak Ada", "level_name": "ARSIP BAWAH RUMAH", "environment": "family_archive", "objective": "Temukan tiga bukti lentera dan pulihkan urutan catatan pinjaman.", "summary": "Arsip tersembunyi menunjukkan Bu Sari meminjamkan lentera kepada keluarga malam itu.", "playable": true,
				"clues": ["Catatan pinjaman", "Serpih kaca", "Tanda jelaga"], "npc_name": "Gema Bu Sari", "npc_tint": "#a9c6bd", "npc_lines": ["Ruang ini kami buat untuk menyimpan barang yang tak sanggup dibuang.", "Lenteranya kupinjamkan kepada Ibumu sebelum mereka mulai mencari.", "Kamu tak perlu menyusun malam itu seorang diri. Tanyakan pada ingatan yang lain."], "mechanic": "sequence", "pattern": [2,1,3], "puzzle_hint": "Susun tiga tanda dari catatan pinjaman: cap, kaca, lalu jelaga.", "intro": "Di belakang rak loteng, Maya menemukan pintu menuju ruang arsip yang tidak ada di denah rumah.", "outro": "Catatan itu mengingatkan Maya bahwa ada banyak tangan yang membantu keluarganya malam itu."},
			{"number": 5, "title": "Jejak di Bawah Hujan", "level_name": "KEBUN BELAKANG", "environment": "rain_garden", "objective": "Temukan tiga jejak dan ikuti rute pencarian keluarga.", "summary": "Di halaman basah, Maya mengingat bahwa keluarganya dan Bu Sari mencari Raka bersama-sama.", "playable": true,
				"clues": ["Jejak sepatu Ayah", "Pita merah Raka", "Payung Bu Sari"], "npc_name": "Gema Ayah", "npc_tint": "#a9b8a9", "npc_lines": ["Aku mulai dari gerbang, Ibumu menyisir serambi, dan Bu Sari memeriksa kebun.", "Kami terus memanggil namanya sampai suara kami habis.", "Hujan membuat jejaknya kabur; itu bukan berarti kita berhenti mencari."], "mechanic": "route", "pattern": [1,3,2], "puzzle_hint": "Ikuti cahaya jejak dalam urutan: gerbang, kebun, serambi.", "intro": "Hujan tipis kembali turun saat Maya membuka pintu ke kebun belakang.", "outro": "Untuk pertama kalinya, ingatan itu memuat semua orang yang ikut mencari Raka."},
			{"number": 6, "title": "Nama yang Tak Pernah Hilang", "level_name": "RUANG FOTO", "environment": "photo_gallery", "objective": "Kumpulkan tiga foto dan susun kenangan dari tawa menuju badai.", "summary": "Foto-foto lama mengembalikan tawa Raka, bukan hanya malam kehilangannya.", "playable": true,
				"clues": ["Foto ulang tahun", "Foto petak umpet", "Foto serambi"], "npc_name": "Gema Ibu", "npc_tint": "#bdad98", "npc_lines": ["Kita tidak harus melihat foto terakhirnya saja.", "Raka juga pernah tertawa sampai lupa menutup kotak musik.", "Kasih sayangmu kepadanya tetap ada, meski kamu mulai memaafkan dirimu."], "mechanic": "sequence", "pattern": [1,3,2], "puzzle_hint": "Susun foto sesuai petunjuk di balik bingkai: ulang tahun, serambi, petak umpet.", "intro": "Debu di ruang foto menyembunyikan potret yang selama ini tak sanggup Maya lihat.", "outro": "Maya memilih mengingat hidup Raka seluas dirinya, bukan hanya satu malam."},
			{"number": 7, "title": "Pagi Setelah Badai", "level_name": "SERAMBI", "environment": "porch_dawn", "objective": "Temukan tiga kenang-kenangan lalu pilih apa yang Maya bawa pulang.", "summary": "Maya meninggalkan rumah dengan kasih sayang untuk Raka, bukan hukuman untuk dirinya.", "playable": true,
				"clues": ["Kotak musik", "Foto keluarga", "Lentera pencarian"], "npc_name": "Gema Raka", "npc_tint": "#dfbb83", "npc_lines": ["Kak, suara hujan bukan satu-satunya suara yang kita punya.", "Aku masih ingat lagu dan cerita lucu kita.", "Bawalah kenanganku. Kakak juga boleh melanjutkan hidup."], "mechanic": "choice", "pattern": [1,2,3], "puzzle_hint": "Pilih satu kenang-kenangan yang mewakili hidup, bukan hanya malam badai.", "choice_outcomes": ["Maya membawa pulang kotak musik. Melodi itu mengingatkannya pada tawa Raka, bukan hanya malam badai.", "Maya memilih foto keluarga agar kenangan mereka mencakup tahun-tahun bahagia.", "Maya membawa lentera yang pernah menuntun semua orang mencari. Ia mengingat pertolongan mereka dan melangkah ke pagi."], "intro": "Fajar menyentuh serambi. Maya berhenti di ambang pintu untuk memilih apa arti pulang.", "outro": "Maya membawa pulang melodi Raka dan mengizinkan dirinya melangkah ke pagi."}
		]
	},
	{
		"number": 2, "title": "KOTA TANPA GAUNG", "subtitle": "Sebuah kota pesisir belajar mendengarkan",
		"status": "PLAYABLE", "palette": ["#263b4a", "#4e8c92", "#e8b56c"],
		"episodes": [
			{"number": 1, "title": "Stasiun Terakhir", "level_name": "STASIUN KABUT", "environment": "fog_station", "objective": "Temukan tiga potongan sinyal dan sambungkan radio stasiun.", "summary": "Maya tiba di kota pesisir yang jamnya berhenti setelah banjir besar.", "playable": true,
				"clues": ["Tiket malam", "Frekuensi pendek", "Jam stasiun"], "npc_name": "Nara", "npc_tint": "#89c5c4", "npc_lines": ["Kereta terakhir berhenti di sini saat air naik. Sejak itu, orang-orang jarang saling menyapa.", "Radio ini masih menyimpan panggilan dari rumah-rumah di pesisir.", "Aku Nara. Aku ingin menyalakan suar lagi, tapi pertama-tama kita perlu saling mendengar."], "mechanic": "sequence", "pattern": [2,1,3], "puzzle_hint": "Masukkan sinyal radio sesuai jeda pendek, panjang, lalu pendek.", "intro": "Sebuah atlas tipis menuntun Maya ke stasiun pesisir yang jamnya berhenti pada malam banjir.", "outro": "Sinyal yang tersambung membawa kabar bahwa warga masih menunggu tempat untuk berkumpul."},
			{"number": 2, "title": "Pasar yang Sunyi", "level_name": "PASAR TUA", "environment": "old_market", "objective": "Cari tiga benda bersuara dan kembalikan irama pasar.", "summary": "Seorang pedagang tua menjaga cerita yang tak pernah sempat ia sampaikan kepada warga.", "playable": true,
				"clues": ["Lonceng kios", "Mangkuk keramik", "Buku utang"], "npc_name": "Pak Seno", "npc_tint": "#d8b178", "npc_lines": ["Pasar ini dulu paling ramai setiap pagi.", "Aku berhenti memanggil orang setelah kios-kios ini kebanjiran.", "Satu bunyi kecil bisa mengundang orang pulang, asalkan kita memberi ruang untuk mereka menjawab."], "mechanic": "sequence", "pattern": [3,1,2], "puzzle_hint": "Bangunkan pasar dengan urutan lonceng, mangkuk, lalu buku ketuk.", "intro": "Dari stasiun, Maya mengikuti bunyi lonceng yang tersangkut di antara kios-kios pasar tua.", "outro": "Pak Seno membuka kiosnya lagi. Beberapa warga mendekat, masing-masing dengan ceritanya sendiri."},
			{"number": 3, "title": "Rumah Penjaga Mercusuar", "level_name": "RUMAH PENJAGA", "environment": "keeper_house", "objective": "Kumpulkan tiga catatan dan pahami pesan ayah Nara.", "summary": "Nara meminta bantuan Maya membaca catatan ayahnya tanpa mengarang jawaban yang belum ada.", "playable": true,
				"clues": ["Peta pantai", "Catatan pasang", "Rekaman suara"], "npc_name": "Nara", "npc_tint": "#89c5c4", "npc_lines": ["Ayah meninggalkan catatan sebelum pergi memeriksa jalur pesisir.", "Kami belum menerima kabar darinya. Aku takut, tapi tak mau menebak akhir ceritanya.", "Temani aku membaca apa yang benar-benar ia tulis."], "mechanic": "choice", "pattern": [1,2,3], "puzzle_hint": "Pilih catatan yang ingin Nara telusuri lebih dulu: peta, pasang, atau rekaman.", "choice_outcomes": ["Nara memulai dari peta pantai. Jalur pemeriksaan ayahnya kini bisa ditunjukkan kepada warga.", "Nara membaca catatan pasang dan menyusun rute aman untuk mencari kabar tanpa menebak hasilnya.", "Nara memutar rekaman suara ayahnya. Suaranya nyata; keberadaannya masih belum diketahui."], "intro": "Di rumah penjaga, Nara menunjukkan tiga catatan ayahnya yang selamat dari air.", "outro": "Nara memilih mencari kabar dengan bantuan warga, bukan menanggung ketidakpastian sendirian."},
			{"number": 4, "title": "Tangga ke Awan", "level_name": "MENARA AIR", "environment": "water_tower", "objective": "Temukan pantulan penanda dan ikuti tangga cahaya ke puncak.", "summary": "Pantulan dari menara air menandai tempat-tempat aman yang tak terlihat dari jalan.", "playable": true,
				"clues": ["Kaca bundar", "Tanda kapur", "Cermin menara"], "npc_name": "Penjaga Menara", "npc_tint": "#9acac2", "npc_lines": ["Air pernah menutup tangga pertama.", "Cahaya di cermin menunjukkan jalan yang tetap kering.", "Kita bisa membuka jalur ini agar warga saling menemukan."], "mechanic": "align", "pattern": [1], "puzzle_hint": "Berdiri di lingkaran kapur, nyalakan lentera dan arahkan ke cermin di atas.", "intro": "Maya dan Nara menaiki menara air, tempat pantulan menghubungkan atap-atap kota.", "outro": "Jalur aman yang terlihat dari puncak memberi warga cara baru untuk saling menolong."},
			{"number": 5, "title": "Surat yang Tak Terkirim", "level_name": "KANTOR POS", "environment": "post_office", "objective": "Temukan tiga surat dan antarkan ke kotak alamat yang tepat.", "summary": "Surat-surat lama membantu warga memulai percakapan tanpa memaksa siapa pun untuk menjawab.", "playable": true,
				"clues": ["Surat untuk Seno", "Kartu untuk Nara", "Surat tanpa nama"], "npc_name": "Bu Ratri", "npc_tint": "#d6b58c", "npc_lines": ["Surat yang tak terkirim bukan janji bahwa penerimanya harus menjawab.", "Kita bisa mengantarkannya dan membiarkan keputusan berikutnya ada pada mereka.", "Tulisan ini milik warga yang kehilangan rumah, bukan kehilangan suara."], "mechanic": "delivery", "pattern": [1], "puzzle_hint": "Antarkan semua surat ke baki pengiriman di kantor pos.", "intro": "Kotak surat kantor pos masih penuh dengan pesan yang tertahan sejak banjir.", "outro": "Setiap surat sampai pada tujuannya. Balasan adalah pilihan penerimanya."},
			{"number": 6, "title": "Laut di Dalam Kota", "level_name": "TEROWONGAN PASANG", "environment": "tidal_tunnel", "objective": "Baca tiga tanda pasang dan buka jalur saat air surut.", "summary": "Terowongan memperlihatkan bagaimana warga kehilangan jalur aman saat pasang datang.", "playable": true,
				"clues": ["Garis lumut", "Pelampung", "Lonceng air"], "npc_name": "Nara", "npc_tint": "#89c5c4", "npc_lines": ["Air menyimpan irama yang bisa kita pelajari.", "Ayah menandai tinggi air agar orang tak terjebak.", "Saat jalur aman terbuka, kita akan menyeberang bersama."], "mechanic": "timing", "pattern": [1], "puzzle_hint": "Tekan 1 saat gelombang cahaya berada di dalam dua tanda.", "intro": "Di bawah jalan utama, Maya melihat tanda-tanda pasang yang ditinggalkan penjaga kota.", "outro": "Mereka menemukan rute aman dan catatan lama yang mengarah ke suar mercusuar."},
			{"number": 7, "title": "Suara Pertama", "level_name": "MERCUSUAR", "environment": "lighthouse", "objective": "Satukan kesaksian warga dan nyalakan suar pesisir.", "summary": "Maya dan Nara mengembalikan sinyal kota tanpa menghapus kesedihan warganya.", "playable": true,
				"clues": ["Frekuensi stasiun", "Nada lonceng pasar", "Catatan pasang"], "npc_name": "Nara", "npc_tint": "#89c5c4", "npc_lines": ["Stasiun, pasar, dan terowongan sekarang terhubung.", "Kita tak harus sepakat tentang semua yang terjadi untuk saling menjaga.", "Aku akan terus mengirim sinyal. Kalau Ayah mendengar, ia tahu kota ini masih di sini."], "mechanic": "sequence", "pattern": [2,3,1], "puzzle_hint": "Masukkan tiga sinyal yang kamu kumpulkan: stasiun, pasar, lalu pasang.", "intro": "Warga berkumpul di mercusuar, masing-masing membawa satu bunyi dari tempat mereka.", "outro": "Suar menyala. Kota masih berduka, tetapi tak lagi harus diam sendirian."}
		]
	},
	{
		"number": 3, "title": "PETA CAHAYA", "subtitle": "Perjalanan menuju asal gema",
		"status": "PLAYABLE", "palette": ["#27304f", "#7897ad", "#e5c17d"],
		"episodes": [
			{"number": 1, "title": "Peta yang Berubah", "level_name": "PERPUSTAKAAN TENGAH MALAM", "environment": "midnight_library", "objective": "Temukan tiga halaman atlas dan hubungkan jalur yang berubah.", "summary": "Sebuah atlas membawa Maya ke tempat-tempat yang belum pernah ia kunjungi.", "playable": true,
				"clues": ["Peta rumah", "Peta pesisir", "Peta tanpa nama"], "npc_name": "Laras, Pustakawan", "npc_tint": "#b5a8d8", "npc_lines": ["Atlas ini tidak meramalkan masa depan.", "Ia menggambar ulang jalan ketika seseorang memilih untuk melangkah.", "Setiap tempat yang kamu kunjungi meninggalkan cahaya kecil di halaman ini."], "mechanic": "sequence", "pattern": [1,2,3], "puzzle_hint": "Hubungkan peta rumah, pesisir, lalu jalur yang belum bernama.", "intro": "Di perpustakaan yang hanya terbuka tengah malam, sebuah atlas menggambar jalur baru setiap kali Maya berkedip.", "outro": "Atlas membawa Maya ke utara—bukan karena takdir, melainkan karena sebuah surat meminta bantuan."},
			{"number": 2, "title": "Desa di Balik Salju", "level_name": "DESA UTARA", "environment": "snow_village", "objective": "Ikuti tiga lentera jejak dan temukan penginapan sebelum badai.", "summary": "Maya bertemu penjaga penginapan yang menjaga kenangan para pengelana tanpa menahannya.", "playable": true,
				"clues": ["Jejak kereta", "Lentera biru", "Syal pengelana"], "npc_name": "Inez, Penjaga Penginapan", "npc_tint": "#b8d6e7", "npc_lines": ["Orang-orang meninggalkan jejak yang berbeda di salju.", "Aku menyimpan cerita mereka, bukan barang-barang mereka.", "Kita bisa menyalakan lentera agar siapa pun yang tersesat menemukan jalan pulang."], "mechanic": "route", "pattern": [3,1,2], "puzzle_hint": "Ikuti penanda: lentera biru, jejak kereta, lalu syal merah.", "intro": "Badai salju menutup jalan desa. Maya melihat satu lentera menyala di antara pepohonan cemara.", "outro": "Inez menyalakan penunjuk jalan untuk para pengelana yang belum tiba."},
			{"number": 3, "title": "Kebun Jam", "level_name": "KEBUN MEKANIK", "environment": "clock_garden", "objective": "Temukan tiga roda gigi dan selaraskan irama musim.", "summary": "Penemu muda Elio terjebak dalam hari yang sama karena takut menyelesaikan ciptaannya.", "playable": true,
				"clues": ["Roda musim semi", "Pegas musim panas", "Jarum musim gugur"], "npc_name": "Elio", "npc_tint": "#e4bd79", "npc_lines": ["Aku mengulang pagi ini karena takut mesin itu membuat kesalahan.", "Sekarang aku tahu diam di tempat juga merupakan pilihan.", "Aku ingin mencoba sekali lagi, kali ini dengan seseorang yang bisa kuajak bicara."], "mechanic": "timing", "pattern": [1], "puzzle_hint": "Tekan 1 saat roda gigi emas bertemu garis penanda.", "intro": "Di kebun mekanik, jam-jam tanaman berputar pada pagi yang sama.", "outro": "Elio membiarkan musim bergerak lagi dan memilih menyelesaikan mesinnya bersama orang lain."},
			{"number": 4, "title": "Jembatan Nama", "level_name": "JURANG GEMA", "environment": "forest_ravine", "objective": "Temukan nama para saksi dan susun pijakan menuju jembatan.", "summary": "Cerita warga hutan membentuk jalur, tanpa satu pun kisah dianggap paling benar.", "playable": true,
				"clues": ["Nama penjaga jembatan", "Nama penenun", "Nama pengelana"], "npc_name": "Aru, Penjaga Jalur", "npc_tint": "#9db995", "npc_lines": ["Jembatan ini runtuh ketika banjir merobohkan tebing.", "Tiap warga mengingat bagian yang berbeda.", "Jika nama mereka disatukan, jalan ini cukup kuat untuk dilewati."], "mechanic": "route", "pattern": [2,1,3], "puzzle_hint": "Lintasi pijakan dengan urutan: penenun, penjaga, lalu pengelana.", "intro": "Atlas membawa Maya ke jurang berhutan tempat jembatan lama putus di tengah kabut.", "outro": "Jembatan terbentuk dari banyak kesaksian. Maya menyeberang tanpa menghapus perbedaan mereka."},
			{"number": 5, "title": "Penjaga Peta", "level_name": "RUANG KARTOGRAFER", "environment": "cartographer_room", "objective": "Temukan tiga catatan dan nyalakan meja pembaca atlas.", "summary": "Maya memahami bahwa peta dapat menemani perjalanan, bukan menentukan arah orang lain.", "playable": true,
				"clues": ["Kompas retak", "Surat Elio", "Sketsa Nara"], "npc_name": "Mara, Kartografer", "npc_tint": "#d2bd91", "npc_lines": ["Aku menggambar banyak jalan, tapi tak berhak memilihkan satu untuk siapa pun.", "Peta yang baik menunjukkan kemungkinan dan juga batasnya.", "Kamu boleh membantu. Kamu tak perlu menjalani langkah orang lain."], "mechanic": "align", "pattern": [1], "puzzle_hint": "Arahkan lentera ke kompas di meja peta sampai garis-garisnya bertemu.", "intro": "Di ruang kartografer, Maya menemukan peta semua tempat yang telah ia kunjungi.", "outro": "Maya menyadari tugasnya bukan menyelesaikan setiap cerita, melainkan hadir saat diminta."},
			{"number": 6, "title": "Semua Jalan Bertemu", "level_name": "PERSIMPANGAN CAHAYA", "environment": "light_crossroads", "objective": "Kumpulkan tiga penanda dan pilih jalur yang ingin diambil.", "summary": "Kenangan dari rumah dan kota pesisir membantu Maya memahami pilihannya sendiri.", "playable": true,
				"clues": ["Nada kotak musik", "Sinyal mercusuar", "Peta Elio"], "npc_name": "Nara", "npc_tint": "#89c5c4", "npc_lines": ["Aku tak tahu jalanmu yang mana, Maya.", "Aku hanya bisa mengingatkan bahwa kamu pernah menemukan jalan sebelumnya.", "Apa pun pilihanmu, kamu masih boleh berubah pikiran."], "mechanic": "choice", "pattern": [1,2,3], "puzzle_hint": "Pilih cahaya yang ingin Maya ikuti lebih dulu: rumah, pesisir, atau jalur baru.", "choice_outcomes": ["Maya memilih cahaya rumah, membawa pulang kenangan tanpa berhenti menjelajah.", "Maya memilih cahaya pesisir dan berjanji mengunjungi Nara lagi bila diminta.", "Maya memilih jalur baru. Peta menyimpan pilihan itu sebagai awal, bukan ikatan."], "intro": "Tiga jalan terbuka di persimpangan. Masing-masing membawa gema dari orang yang pernah Maya temui.", "outro": "Maya memilih melangkah tanpa menuntut dirinya mengetahui seluruh jawaban."},
			{"number": 7, "title": "Rumah di Dalam Cahaya", "level_name": "RUANG FAJAR", "environment": "dawn_chamber", "objective": "Kumpulkan tiga halaman terakhir dan tutup atlas dengan pilihanmu.", "summary": "Maya menutup atlas dan memilih membawa cerita, bukan rasa takut.", "playable": true,
				"clues": ["Halaman rumah", "Halaman pesisir", "Halaman jalan pulang"], "npc_name": "Gema Raka", "npc_tint": "#dfbb83", "npc_lines": ["Kak, rumah bukan hanya tempat yang kamu tinggalkan.", "Kamu membawa orang-orang yang pernah menyayangimu.", "Kalau nanti rindu, kamu boleh membuka halaman ini lagi."], "mechanic": "sequence", "pattern": [1,3,2], "puzzle_hint": "Letakkan halaman: rumah yang mengingat, kota yang mendengar, lalu jalan yang kamu pilih.", "intro": "Di ruang fajar, Maya melihat rumah, kota, hutan, dan semua jalannya bertemu.", "outro": "Maya menutup atlas. Ia pulang dengan cerita yang tetap hidup dan ruang untuk masa depan."}
		]
	}
]

const EPISODES: Array = SEASONS[0]["episodes"]

static func season_index_for_level(level: int) -> int:
	return clampi(floori(float(clampi(level, 1, 21) - 1) / 7.0), 0, SEASONS.size() - 1)

static func episode_number_for_level(level: int) -> int:
	return posmod(clampi(level, 1, 21) - 1, 7) + 1

static func global_level(season_index: int, episode_index: int) -> int:
	return clampi(season_index, 0, SEASONS.size() - 1) * 7 + clampi(episode_index, 0, 6) + 1

const SHADOW_PATROL_POINTS := {
	2: [Vector2(1080, 250), Vector2(960, 520), Vector2(270, 500), Vector2(420, 210)],
	3: [Vector2(1020, 200), Vector2(920, 520), Vector2(280, 500), Vector2(640, 180)]
}

const ECHOES := [
	{"id":"mother_foyer", "level":1, "name":"Gema Ibu", "position":Vector2(300,355), "tint":Color("#a9b8a9"), "height":1.0, "requires_diary":0, "lines":["Maya, dengarkan dulu. Kotak musik itu hadiah ulang tahun Raka.", "Ia mengulang melodi itu setiap kali takut sendirian. Empat nada kecil membuatnya merasa aman.", "Halaman diari di dekat peti mungkin mengingatkanmu mengapa pintu loteng pernah dikunci."]},
	{"id":"neighbor_foyer", "level":1, "name":"Gema Bu Sari", "position":Vector2(470,235), "tint":Color("#a7b9b2"), "height":0.96, "requires_diary":1, "lines":["Aku tinggal di seberang. Malam itu, ibumu mengetuk pintuku untuk ikut mencari Raka.", "Kami memanggil namanya sampai pagi. Maya, kamu tidak sendirian malam itu.", "Aku masih menyimpan lentera yang kami pakai menyusuri halaman belakang."]},
	{"id":"raka_corridor", "level":2, "name":"Gema Raka", "position":Vector2(620,225), "tint":Color("#d2a777"), "height":0.78, "requires_diary":2, "lines":["Kak, aku dulu suka bersembunyi di balik pintu-pintu ini.", "Kalau aku tertawa, Kakak selalu pura-pura tidak tahu tempatku.", "Suara di lorong ini bukan panggilan untuk mengejarku. Coba dengarkan sebelum menyalakan lentera."]},
	{"id":"father_corridor", "level":2, "name":"Gema Ayah", "position":Vector2(250,505), "tint":Color("#9caaa0"), "height":1.12, "requires_diary":4, "lines":["Kami menyisir setiap ruangan malam itu. Tak seorang pun berhenti mencari Raka.", "Cahaya lentera menyatukan bentuk-bentuk yang terpisah. Seperti ingatan, semuanya baru jelas jika dilihat bersama."]},
	{"id":"raka_attic", "level":3, "name":"Raka", "position":Vector2(890,235), "tint":Color("#e3b77d"), "height":0.82, "requires_diary":7, "lines":["Kak Maya, aku masih ingat kita tertawa di sini.", "Kakak tidak bisa tahu apa yang akan terjadi malam itu. Kakak sudah berusaha mencariku.", "Simpan melodi itu. Kakak boleh pulang sekarang."]},
	{"id":"maya_child_attic", "level":3, "name":"Maya Kecil", "position":Vector2(350,260), "tint":Color("#8bb4a6"), "height":0.84, "requires_diary":7, "lines":["Aku takut kalau berhenti menyalahkan diri sendiri, berarti aku melupakan Raka.", "Mengingatnya dengan kasih sayang tidak menghapus apa pun. Aku hanya tak perlu menghukum diriku lagi."]}
]

static func episode_for_level(level: int) -> Dictionary:
	var season_index := season_index_for_level(level)
	var episode_index := episode_number_for_level(level) - 1
	var episode: Dictionary = SEASONS[season_index]["episodes"][episode_index].duplicate(true)
	episode["season_number"] = season_index + 1
	episode["season_title"] = str(SEASONS[season_index]["title"])
	episode["season_index"] = season_index
	episode["episode_index"] = episode_index
	return episode

static func season_at(index: int) -> Dictionary:
	return SEASONS[clampi(index, 0, SEASONS.size() - 1)]

static func episodes_for_season(index: int) -> Array:
	return season_at(index).get("episodes", [])

static func echoes_for_campaign_level(level: int, diary_count: int) -> Array:
	if level <= 3:
		return echoes_for_level(level, diary_count)
	var episode := episode_for_level(level)
	var lines: Array = episode.get("npc_lines", [])
	if lines.is_empty():
		return []
	return [{
		"id": "campaign_%02d" % level,
		"level": level,
		"name": str(episode.get("npc_name", "Gema")),
		"position": Vector2(875, 200),
		"tint": Color(str(episode.get("npc_tint", "#b5c8bf"))),
		"height": 1.0,
		"requires_diary": 0,
		"lines": lines
	}]

static func echoes_for_level(level: int, diary_count: int) -> Array:
	var visible_echoes: Array = []
	for echo in ECHOES:
		if int(echo["level"]) == level and diary_count >= int(echo["requires_diary"]):
			visible_echoes.append(echo)
	return visible_echoes
