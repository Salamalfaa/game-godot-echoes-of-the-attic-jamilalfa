extends Node2D

# Echoes of the Attic — playable vertical-slice prototype
# All visuals are drawn procedurally so the project opens without external assets.

const SCREEN := Vector2(1280, 720)
const PLAYER_SPEED := 205.0
const SAVE_SLOT_COUNT := 3
const SAVE_DIRECTORY := "user://saves"
const SAVE_PREVIEW_SIZE := Vector2i(480, 270)
const TOUCH_PAUSE_CENTER := Vector2(1215, 120)
const TOUCH_JOYSTICK_CENTER := Vector2(145, 565)
const TOUCH_JOYSTICK_TRAVEL := 38.0
const TOUCH_ACTION_CENTERS := {
	"breath": Vector2(975, 540),
	"lantern": Vector2(1075, 540),
	"hide": Vector2(1175, 540),
	"turn_left": Vector2(975, 640),
	"turn_right": Vector2(1075, 640),
	"interact": Vector2(1175, 640)
}
const STORY_CHARACTER_ENTRY_SECONDS := 0.72
const STORY_CHARACTER_EXIT_SECONDS := 0.62
const STORY_POST_NARRATION_PAUSE := 0.55
const STORY_VOICE_START_TIMEOUT := 6.0
const STORY_VOICE_PITCH := 1.08
const STORY_VOICE_RATE := 0.94
const STORY_VOICE_FALLBACK_CHARS_PER_SECOND := 15.0
const STORY_VOICE_MIN_CHARS_PER_SECOND := 7.0
const STORY_VOICE_MAX_CHARS_PER_SECOND := 28.0
const STORY_SFX_DUCK_DB := -8.0
const TITLE_BACKDROP: Texture2D = preload("res://assets/ui/title_hall.svg")
const MAYA_TEXTURE: Texture2D = preload("res://assets/characters/maya.svg")
const CREATOR_TEAM_TEXTURE: Texture2D = preload("res://assets/credits/creator_team.jpeg")
const STORY_CATALOG = preload("res://scripts/story_catalog.gd")
const CAMPAIGN_CLUE_POSITIONS := [Vector2(275, 248), Vector2(640, 520), Vector2(1035, 252)]
const CAMPAIGN_ROUTE_POSITIONS := [Vector2(440, 335), Vector2(640, 245), Vector2(840, 335)]
const CAMPAIGN_PUZZLE_ANCHOR := Vector2(640, 360)
const CAMPAIGN_EXIT := Vector2(1130, 560)
const TOTAL_CAMPAIGN_EPISODES := 21
const DIARY_TEXT := [
	"Raka tertawa saat kotak musik itu mulai berputar. Ibu bilang, hadiah itu akan selalu mengingatkan kami pada hari ulang tahunnya.",
	"Raka paling suka bermain petak umpet. Ia selalu bersembunyi di loteng, tepat di balik peti kayu tua.",
	"Sore itu, Ibu memintaku menemani Raka. Kami masih anak-anak. Waktu itu, aku mengira menjaga seseorang semudah tetap berada di sisinya.",
	"Aku hanya berpaling sebentar. Namun setelah Raka menghilang, aku terus menyalahkan diri sendiri, seolah semuanya terjadi karena aku lengah.",
	"Malam itu badai datang. Kamar Raka kosong. Hujan begitu deras hingga nyaris menelan suara panggilan kami.",
	"Kami mencari Raka ke seluruh penjuru rumah. Pintu loteng terkunci, tapi kami terus memanggil namanya.",
	"Kini aku mengerti, hilangnya Raka bukan salahku. Aku boleh mengenangnya tanpa terus menghukum diri sendiri."
]
const DIARY_DETAILS := [
	"Raka memutar kuncinya berkali-kali. Seolah melodi kecil itu bisa membuat hari bahagia kami bertahan lebih lama.",
	"Aku selalu pura-pura tak tahu di mana ia bersembunyi. Dari loteng, tawanya terdengar begitu dekat.",
	"Aku mengangguk yakin. Saat itu, kupikir menjaga Raka cukup dengan terus berada di dekatnya.",
	"Aku hanya menoleh sesaat. Itu tak menjadikanku penyebab Raka menghilang. Namun, rasa bersalah membuat detik itu terasa berlangsung selamanya.",
	"Kami menyusuri lorong sambil memanggil namanya. Dari jendela, hanya suara hujan yang menjawab.",
	"Kami mencarinya bersama sampai pagi. Tak seorang pun berhenti berusaha. Saat itu, kami belum tahu apa yang akan kami temukan.",
	"Aku akan menyimpan kenangannya dengan penuh kasih. Mencintai Raka tak seharusnya membuatku terus menyalahkan diri sendiri."
]
const STORY_SEQUENCES := {
	"opening": [
		{"chapter": "SEASON 01 • EPISODE 01 / NADA YANG TERTINGGAL", "title": "Rumah yang mengingat", "body": "Malam itu, hujan membawaku kembali ke rumah masa kecil. Bertahun-tahun aku menghindari jalan ini. Namun, selalu ada suara yang menungguku di ujung lorong.", "visual": "rain", "duration": 7.0},
		{"chapter": "SEBELUM SEMUANYA BERUBAH", "title": "Melodi untuk Raka", "body": "Dulu, kotak musik itu adalah hadiah ulang tahun kesukaan Raka. Empat nada sederhana menjadi rahasia kecil antara kami berdua.", "visual": "music", "duration": 7.0},
		{"chapter": "INGATAN YANG TERTINGGAL", "title": "Malam ketika ia menghilang", "body": "Pada malam badai itu, kamar Raka ditemukan kosong. Aku masih ingat pintu loteng yang terkunci. Selama bertahun-tahun, aku percaya seharusnya aku bisa mencegahnya menghilang.", "visual": "shadow", "duration": 7.0},
		{"chapter": "PERJALANAN DIMULAI", "title": "Dengarkan rumah itu", "body": "Kini, gema dari rumah ini memanggilku kembali. Aku datang untuk mencari kebenaran, dan belajar mengenang Raka tanpa terus menyalahkan diri sendiri.", "visual": "threshold", "duration": 7.0}
	],
	"chapter_two": [
		{"chapter": "SEASON 01 • EPISODE 02 / LORONG YANG MENGULANG", "title": "Lorong yang memanjang", "body": "Di balik pintu loteng, rumah ini berubah menjadi lorong panjang. Setiap langkah membuka kembali kenangan yang lama kukubur.", "visual": "corridor", "duration": 7.0},
		{"chapter": "SUARA DI BALIK BAYANGAN", "title": "Jangan berjalan sendirian", "body": "Di antara pintu-pintu itu, sesuatu terus bergerak mengikuti langkahku. Cahaya bisa menarik perhatiannya, tapi kegelapan pun menyimpan petunjuk. Aku harus mendengarkan sebelum memilih jalan.", "visual": "shadow", "duration": 7.0}
	],
	"chapter_three": [
		{"chapter": "SEASON 01 • EPISODE 03 / NAMA DI BALIK BAYANGAN", "title": "Pusat semua gema", "body": "Tujuh halaman diari menuntunku sampai ke loteng. Di tempat inilah kenangan, ketakutan, dan suara yang selama ini salah kupahami akhirnya bertemu.", "visual": "attic", "duration": 7.0},
		{"chapter": "SATU INGATAN DALAM SATU WAKTU", "title": "Berani melihat kembali", "body": "Bayangan itu tumbuh dari hal-hal yang belum kupahami. Aku tak perlu melawannya. Aku hanya perlu mendengarkan kisahnya sampai selesai.", "visual": "diary", "duration": 7.0}
	],
	"finale": [
		{"chapter": "KENANGAN TERAKHIR", "title": "Bukan salahmu seorang", "body": "Akhirnya, aku bisa melihat malam itu dengan jelas. Kami semua mencari Raka. Kejadian malam itu bukan salahku, dan aku tak seharusnya memikul rasa bersalah ini sendirian.", "visual": "memory", "duration": 7.0},
		{"chapter": "UNTUK RAKA", "title": "Simpan tawanya", "body": "Kotak musik itu kembali memainkan melodi kecilnya. Kali ini, nada-nadanya tak membawaku pada pintu yang terkunci. Melodi itu mengingatkanku pada tawa Raka, tawa yang ingin terus kujaga.", "visual": "music", "duration": 7.0},
		{"chapter": "SEASON 01 • EPISODE 04 / RUANG YANG TAK ADA", "title": "Suara dari bawah rumah", "body": "Di balik gema loteng, sebuah pintu kecil membuka ingatan yang luput dari pencarianku. Di sana tersimpan lentera yang dipinjamkan Bu Sari malam itu.", "visual": "corridor", "duration": 7.0},
		{"chapter": "SEASON 01 • EPISODE 05 / JEJAK DI BAWAH HUJAN", "title": "Kami mencari bersama", "body": "Ibu, Ayah, Bu Sari, dan aku menyusuri halaman sampai pagi. Aku bukan satu-satunya yang mencari Raka, dan bukan satu-satunya yang berharap ia pulang.", "visual": "rain", "duration": 7.0},
		{"chapter": "SEASON 01 • EPISODE 06 / NAMA YANG TAK PERNAH HILANG", "title": "Mengingat bukan menghukum", "body": "Foto-foto lama mengembalikan tawa Raka, bukan hanya malam kehilangannya. Mengurangi rasa bersalah tidak mengurangi kasih sayangku kepadanya.", "visual": "memory", "duration": 7.0},
		{"chapter": "SEASON 01 • EPISODE 07 / PAGI SETELAH BADAI", "title": "Cahaya yang dibawa pulang", "body": "Pagi datang di serambi rumah. Aku melangkah pergi membawa kenangan dan melodi Raka. Rumah ini akan selalu menjadi bagian kisahku, tetapi aku juga boleh melanjutkan hidup.", "visual": "threshold", "duration": 7.0}
	]
}
const MUSIC_PATTERN := [1, 3, 2, 1]
const DIARY_ORDER := [1, 2, 3, 4, 5, 6, 7]
const LEVEL2_DIARY_POSITIONS := [Vector2(280,260), Vector2(510,500), Vector2(760,245), Vector2(1080,500), Vector2(620,350), Vector2(1110,180)]
const SETTINGS_ROW_Y := [250.0, 301.0, 352.0, 403.0, 454.0, 505.0]
const ABOUT_TABS := ["CERITA", "CARA BERMAIN", "TIM & KREDIT"]
const DIARY_SUMMARIES := [
	"Ulang tahun Raka dan asal-usul kotak musik.",
	"Raka senang bermain petak umpet di loteng.",
	"Maya diminta menjaga adiknya sore itu.",
	"Maya sempat lengah; rasa bersalah menetap.",
	"Malam badai, kamar Raka ditemukan kosong.",
	"Keluarga mencari; pintu loteng terkunci.",
	"Maya belajar mengenang Raka tanpa menyalahkan diri."
]

var level := 1
var player := Vector2(245, 390)
var player_velocity := Vector2.ZERO
var player_dir := Vector2.RIGHT
var walk_cycle := 0.0
var lantern_on := true
var lantern_angle := 0.0
var is_hidden := false
var shadow_pos := Vector2(1030, 350)
var shadow_state := "PATROL"
var shadow_alert := 0.0
var shadow_speed := 105.0
var shadow_velocity := Vector2.ZERO
var shadow_patrol_index := 0
var last_seen_pos := Vector2(1030, 350)
var search_timer := 0.0
var diary_found: Array[int] = []
var music_input: Array[int] = []
var attic_input: Array[int] = []
var music_solved := false
var shadow_puzzle_solved := false
var level3_complete := false
var message := "Rumah ini masih mengingatmu, Maya."
var message_timer := 5.0
var note_hint := false
var time := 0.0
var footsteps := 0.0
var touch_origin := Vector2.ZERO
var touch_vector := Vector2.ZERO
var touch_active := false
var touch_move_index := -1
var interact_flash := 0.0
var ending := false
var menu := true
var is_android := false
var ambience_phase := 0.0
var moving := false
var intro_timer := 0.0
var audio_enabled := true
var narration_enabled := true
var master_volume := 0.78
var master_volume_visual := 0.78
var volume_dragging := false
var volume_drag_touch_index := -1
var volume_drag_mouse := false
var gentle_mode := true
var breathing := false
var breath_was_active := false
var touch_breath_active := false
var touch_breath_indices: Array[int] = []
var touch_number_index := 0
var touch_number_touch_index := -1
var transition_fade := 0.0
var collect_flash := 0.0
var audio_streams: Dictionary = {}
var music_tracks: Dictionary = {}
var ambience_player: AudioStreamPlayer
var tension_player: AudioStreamPlayer
var music_player: AudioStreamPlayer
var music_crossfade_player: AudioStreamPlayer
var sfx_players: Array[AudioStreamPlayer] = []
var sfx_cursor := 0
var active_music_name := ""
var pending_music_name := ""
var music_transition_active := false
var music_transition_elapsed := 0.0
var music_transition_from_db := -80.0
var music_transition_target_db := -18.0
var stop_music_after_fade := false
const MUSIC_CROSSFADE_SECONDS := 1.35
const MUSIC_STOP_FADE_RATE := 14.0
var touch_ui := false
var last_shadow_state := "PATROL"
var ui_state := "boot"
var loading_target := "menu"
var loading_timer := 0.0
var boot_timer := 3.0
var loading_progress := 0.0
var menu_choice := 0
var settings_choice := 0
var settings_return_state := "menu"
var about_return_state := "settings"
var about_tab := 0
var about_tab_visual := 0.0
var music_target_db := -80.0
var ui_state_age := 0.0
var observed_ui_state := ""
var menu_choice_visual := 0.0
var settings_choice_visual := 0.0
var pointer_hover_control := ""
var pointer_hover_index := -1
var story_sequence := ""
var story_cards: Array = []
var story_index := 0
var story_elapsed := 0.0
var story_voice_id := ""
var story_voice_utterance_id := 0
var story_voice_active := false
var story_voice_uses_asset := false
var story_voice_started := false
var story_voice_done := true
var story_voice_speaking := false
var story_voice_boundary_seen := false
var story_voice_visible_chars := 0
var story_voice_reveal_position := 0.0
var story_voice_reveal_target := 0.0
var story_voice_reveal_rate := STORY_VOICE_FALLBACK_CHARS_PER_SECOND
var story_voice_started_at := 0.0
var story_voice_last_boundary_char := -1
var story_voice_last_boundary_elapsed := 0.0
var story_voice_start_timeout := 0.0
var story_voice_idle_elapsed := 0.0
var story_voice_watchdog := 0.0
var story_voice_finished_at := 0.0
var story_exit_started := false
var story_exit_elapsed := 0.0
var story_exit_skips_sequence := false
var story_return_state := "game"
var story_followup := ""
var story_diary_index := -1
var active_save_slot := 0
var selected_save_slot := 0
var user_data_directory_override := ""
var pending_delete_slot := 0
var delete_confirmation_choice := 1
var quit_confirmation_choice := 1
var quit_return_state := "menu"
var quit_return_menu := true
var save_slots: Array[Dictionary] = []
var save_previews: Array = []
var autosave_timer := 0.0
var active_play_seconds := 0.0
var understanding_score := 0
var season_completed := false
var season_browser_index := 0
var episode_browser_index := 0
var season_browser_return_state := "menu"
var save_slots_return_state := "menu"
var season_swipe_origin := Vector2.ZERO
var season_swipe_active := false
var chapter_select_launch := false
var selected_start_level := 1
var campaign_clues: Array[int] = []
var campaign_input: Array[int] = []
var campaign_route_index := 0
var campaign_puzzle_solved := false
var campaign_choice := 0
var pending_episode_level := 0
var completed_seasons: Array[int] = []
var completed_episode_levels: Array[int] = []
var slot_notice := ""
var restoring_save := false
var close_in_progress := false
var npc_focus_id := ""
var npc_focus_blend := 0.0
var npc_talking_id := ""
var npc_talk_timer := 0.0
var npc_conversations: Dictionary = {}
var story_audio_player: AudioStreamPlayer

func _ready() -> void:
	if not Engine.is_editor_hint():
		get_tree().auto_accept_quit = false
	get_window().title = "Echoes of the Attic — Gema di Loteng"
	is_android = OS.has_feature("android") or OS.get_name() == "Android"
	touch_ui = OS.has_feature("mobile") or is_android or OS.get_name() == "iOS"
	_load_preferences()
	master_volume_visual = master_volume
	_setup_audio()
	_setup_story_voice()
	ui_state = "boot"
	menu = true
	boot_timer = 3.2
	_play_track("intro", -4.0)
	_play_sfx("boot")
	set_process(true)
	set_process_input(true)

func _setup_story_voice() -> void:
	DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_STARTED, Callable(self, "_on_story_voice_started"))
	DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_ENDED, Callable(self, "_on_story_voice_ended"))
	DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_CANCELED, Callable(self, "_on_story_voice_canceled"))
	DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_BOUNDARY, Callable(self, "_on_story_voice_boundary"))
	_resolve_story_voice()

func _resolve_story_voice() -> void:
	var voices := DisplayServer.tts_get_voices_for_language("id")
	if voices.is_empty():
		voices = DisplayServer.tts_get_voices_for_language("id-ID")
	if voices.is_empty():
		return
	story_voice_id = voices[0]
	for voice_info in DisplayServer.tts_get_voices():
		var voice_id := str(voice_info.get("id", ""))
		if voice_id not in voices:
			continue
		var voice_label := (voice_id + " " + str(voice_info.get("name", ""))).to_lower()
		if "female" in voice_label or "woman" in voice_label or "perempuan" in voice_label or "gadis" in voice_label or "sari" in voice_label:
			story_voice_id = voice_id
			return

func _start_story_card_voice() -> void:
	DisplayServer.tts_stop()
	if story_audio_player != null:
		story_audio_player.stop()
	story_voice_utterance_id += 1
	story_voice_active = false
	story_voice_uses_asset = false
	story_voice_started = false
	story_voice_done = true
	story_voice_speaking = false
	story_voice_boundary_seen = false
	story_voice_visible_chars = 0
	story_voice_reveal_position = 0.0
	story_voice_reveal_target = 0.0
	story_voice_reveal_rate = STORY_VOICE_FALLBACK_CHARS_PER_SECOND
	story_voice_started_at = 0.0
	story_voice_last_boundary_char = -1
	story_voice_last_boundary_elapsed = 0.0
	story_voice_start_timeout = 0.0
	story_voice_idle_elapsed = 0.0
	story_voice_watchdog = 0.0
	story_voice_finished_at = 0.0
	if not audio_enabled or not narration_enabled or story_cards.is_empty():
		return
	var body := str(story_cards[story_index].get("body", ""))
	if body.is_empty():
		return
	var audio_path := _story_voice_asset_path()
	if FileAccess.file_exists(audio_path):
		var narration_stream = load(audio_path)
		if narration_stream is not AudioStreamWAV:
			push_error("Aset narasi bukan WAV yang valid: %s" % audio_path)
			return
		if story_audio_player == null:
			push_error("AudioStreamPlayer narasi belum disiapkan.")
			return
		story_audio_player.stream = narration_stream
		story_audio_player.volume_db = -4.0 + linear_to_db(maxf(master_volume, 0.001))
		_duck_active_sfx_for_story()
		story_audio_player.play()
		story_voice_active = true
		story_voice_uses_asset = true
		story_voice_started = true
		story_voice_done = false
		story_voice_speaking = true
		story_voice_started_at = story_elapsed
		story_voice_watchdog = narration_stream.get_length() + 3.0
		story_voice_reveal_rate = clampf(float(body.length()) / maxf(narration_stream.get_length(), 0.1), STORY_VOICE_MIN_CHARS_PER_SECOND, STORY_VOICE_MAX_CHARS_PER_SECOND)
		return
	push_warning("Aset narasi tidak ditemukan: %s. Mencoba TTS perangkat." % audio_path)
	if story_voice_id.is_empty():
		_resolve_story_voice()
	if story_voice_id.is_empty():
		return
	story_voice_utterance_id += 1
	story_voice_active = true
	story_voice_done = false
	story_voice_watchdog = maxf(float(story_cards[story_index].get("duration", 7.0)) + 10.0, float(body.length()) / 8.0 + 5.0)
	_duck_active_sfx_for_story()
	DisplayServer.tts_speak(body, story_voice_id, clampi(roundi(master_volume * 100.0), 0, 100), STORY_VOICE_PITCH, STORY_VOICE_RATE, story_voice_utterance_id, true)

func _duck_active_sfx_for_story() -> void:
	for player_node in sfx_players:
		if player_node.playing:
			player_node.volume_db = maxf(-80.0, player_node.volume_db + STORY_SFX_DUCK_DB)

func _story_voice_asset_path() -> String:
	if story_cards.is_empty():
		return ""
	var asset_id := ""
	match story_sequence:
		"diary":
			asset_id = "diary_%02d" % story_diary_index
		"episode_intro":
			asset_id = "episode_%02d_intro" % level
		"episode_outro":
			asset_id = "episode_%02d_outro" % level
			var episode: Dictionary = STORY_CATALOG.episode_for_level(level)
			var outcomes: Array = episode.get("choice_outcomes", [])
			if str(episode.get("mechanic", "")) == "choice" and campaign_choice in range(1, 4) and outcomes.size() == 3:
				asset_id += "_choice_%d" % campaign_choice
		"campaign_finale":
			asset_id = "campaign_finale"
		_:
			if STORY_SEQUENCES.has(story_sequence):
				asset_id = "%s_%02d" % [story_sequence, story_index + 1]
	if asset_id.is_empty():
		return ""
	return "res://audio/narration/%s.wav" % asset_id

func _stop_story_voice() -> void:
	if story_voice_active:
		if story_voice_uses_asset:
			if story_audio_player != null:
				story_audio_player.stop()
		else:
			DisplayServer.tts_stop()
		story_voice_utterance_id += 1
	story_voice_active = false
	story_voice_uses_asset = false
	story_voice_done = true
	story_voice_speaking = false
	if not story_cards.is_empty():
		story_voice_visible_chars = str(story_cards[story_index].get("body", "")).length()
		story_voice_reveal_position = float(story_voice_visible_chars)
		story_voice_reveal_target = story_voice_reveal_position

func _on_story_voice_started(utterance_id: int) -> void:
	if utterance_id != story_voice_utterance_id or not story_voice_active:
		return
	_mark_story_voice_started()

func _mark_story_voice_started() -> void:
	if not story_voice_started:
		story_voice_started_at = story_elapsed
		story_voice_reveal_position = 0.0
		story_voice_reveal_target = 0.0
		story_voice_visible_chars = 0
	story_voice_started = true
	story_voice_speaking = true

func _on_story_voice_ended(utterance_id: int) -> void:
	if utterance_id != story_voice_utterance_id or not story_voice_active:
		return
	story_voice_active = false
	_mark_story_voice_started()
	story_voice_done = true
	story_voice_speaking = false
	story_voice_finished_at = story_elapsed
	if not story_cards.is_empty():
		story_voice_visible_chars = str(story_cards[story_index].get("body", "")).length()
		story_voice_reveal_position = float(story_voice_visible_chars)
		story_voice_reveal_target = story_voice_reveal_position

func _on_story_voice_canceled(utterance_id: int) -> void:
	if utterance_id != story_voice_utterance_id or not story_voice_active:
		return
	story_voice_active = false
	story_voice_done = true
	story_voice_speaking = false
	story_voice_finished_at = story_elapsed

func _on_story_voice_boundary(char_index: int, utterance_id: int) -> void:
	if utterance_id != story_voice_utterance_id or not story_voice_active or story_cards.is_empty():
		return
	var body := str(story_cards[story_index].get("body", ""))
	var body_length := body.length()
	var safe_char_index := clampi(char_index, 0, body_length)
	if story_voice_last_boundary_char >= 0:
		var boundary_char_delta := safe_char_index - story_voice_last_boundary_char
		var boundary_time_delta := story_elapsed - story_voice_last_boundary_elapsed
		if boundary_char_delta > 0 and boundary_time_delta > 0.04:
			var measured_rate := clampf(float(boundary_char_delta) / boundary_time_delta, STORY_VOICE_MIN_CHARS_PER_SECOND, STORY_VOICE_MAX_CHARS_PER_SECOND)
			story_voice_reveal_rate = lerpf(story_voice_reveal_rate, measured_rate, 0.35)
	var next_word_end := _story_word_end(body, safe_char_index)
	story_voice_reveal_position = maxf(story_voice_reveal_position, float(story_voice_visible_chars))
	story_voice_reveal_target = maxf(story_voice_reveal_position, float(next_word_end))
	story_voice_last_boundary_char = safe_char_index
	story_voice_last_boundary_elapsed = story_elapsed
	story_voice_boundary_seen = true

func _story_word_end(body: String, char_index: int) -> int:
	var body_length := body.length()
	if body_length == 0:
		return 0
	var index := clampi(char_index, 0, body_length - 1)
	while index < body_length and body.substr(index, 1) in [" ", "\n", "\r", "\t"]:
		index += 1
	while index < body_length and body.substr(index, 1) not in [" ", "\n", "\r", "\t"]:
		index += 1
	return index

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_PAUSED:
		_save_active_slot()
	elif what == NOTIFICATION_WM_CLOSE_REQUEST:
		_save_active_slot()
		_open_quit_confirmation()

func _finish_graceful_shutdown() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	await get_tree().create_timer(0.25).timeout
	get_tree().quit()

func _release_audio_players() -> void:
	DisplayServer.tts_stop()
	for child in get_children():
		if child is AudioStreamPlayer:
			var player_node := child as AudioStreamPlayer
			player_node.stop()
			player_node.stream = null
	story_audio_player = null
	audio_streams.clear()
	music_tracks.clear()
	sfx_players.clear()

func _calculate_understanding_score() -> int:
		var pace_score := 100.0 * exp(-active_play_seconds / 3600.0)
		var diary_score := float(diary_found.size()) / 7.0
		var conversations_started := 0
		for conversation_count in npc_conversations.values():
			if int(conversation_count) > 0:
				conversations_started += 1
		var conversation_score := float(conversations_started) / maxf(1.0, float(STORY_CATALOG.ECHOES.size()))
		return clampi(roundi(pace_score * 0.55 + diary_score * 30.0 + conversation_score * 15.0), 0, 100)

func _format_play_time(seconds: float) -> String:
		var total_minutes := maxi(0, int(seconds / 60.0))
		var total_hours := floori(float(total_minutes) / 60.0)
		return "%02d:%02d" % [total_hours, total_minutes % 60]

func _exit_tree() -> void:
	_save_active_slot()
	_release_audio_players()

func _load_preferences() -> void:
	var config := ConfigFile.new()
	if config.load(_settings_file_path()) == OK:
		master_volume = clampf(float(config.get_value("audio", "master_volume", 0.78)), 0.0, 1.0)
		audio_enabled = bool(config.get_value("audio", "enabled", true))
		narration_enabled = bool(config.get_value("audio", "narration_enabled", true))
		gentle_mode = bool(config.get_value("gameplay", "gentle_mode", true))

func _save_preferences() -> void:
	var config := ConfigFile.new()
	config.set_value("audio", "master_volume", master_volume)
	config.set_value("audio", "enabled", audio_enabled)
	config.set_value("audio", "narration_enabled", narration_enabled)
	config.set_value("gameplay", "gentle_mode", gentle_mode)
	config.save(_settings_file_path())

func _toggle_narration() -> void:
	narration_enabled = not narration_enabled
	if not narration_enabled:
		_stop_story_voice()
	_save_preferences()
	_play_sfx("ui_confirm")

func _settings_file_path() -> String:
	return "user://settings.cfg" if user_data_directory_override.is_empty() else user_data_directory_override.path_join("settings.cfg")

func _save_directory_path() -> String:
	return SAVE_DIRECTORY if user_data_directory_override.is_empty() else user_data_directory_override.path_join("saves")

func _loop_wav_to_end(stream: AudioStreamWAV) -> void:
	var sample_frames := int(round(stream.get_length() * float(stream.mix_rate)))
	stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	stream.loop_begin = 0
	stream.loop_end = maxi(1, sample_frames - 1)

func _setup_audio() -> void:
	audio_streams["ambience"] = load("res://audio/sfx/ambience_loop.wav")
	audio_streams["tension"] = load("res://audio/sfx/tension_loop.wav")
	audio_streams["step"] = load("res://audio/sfx/wooden_step.wav")
	audio_streams["click"] = load("res://audio/sfx/ui_click.wav")
	audio_streams["pickup"] = load("res://audio/sfx/diary_pickup.wav")
	audio_streams["whisper"] = load("res://audio/sfx/shadow_whisper.wav")
	audio_streams["door"] = load("res://audio/sfx/old_door.wav")
	audio_streams["boot"] = load("res://audio/sfx/boot_sting.wav")
	audio_streams["ui_move"] = load("res://audio/sfx/ui_move.wav")
	audio_streams["ui_confirm"] = load("res://audio/sfx/ui_confirm.wav")
	audio_streams["settings_open"] = load("res://audio/sfx/settings_open.wav")
	audio_streams["game_start"] = load("res://audio/sfx/game_start.wav")
	audio_streams["breath"] = load("res://audio/sfx/calm_breath.wav")
	audio_streams["lantern_glow"] = load("res://audio/sfx/lantern_glow.wav")
	audio_streams["memory_reveal"] = load("res://audio/sfx/memory_reveal.wav")
	for note in range(1, 8):
		audio_streams["note_%d" % note] = load("res://audio/sfx/music_box_%d.wav" % note)
	var ambience_track: AudioStreamWAV = audio_streams["ambience"]
	_loop_wav_to_end(ambience_track)
	var tension_track: AudioStreamWAV = audio_streams["tension"]
	_loop_wav_to_end(tension_track)
	var title_track: AudioStreamWAV = load("res://audio/music/title_theme.wav")
	_loop_wav_to_end(title_track)
	music_tracks["title"] = title_track
	var intro_track: AudioStreamWAV = load("res://audio/music/intro_theme.wav")
	_loop_wav_to_end(intro_track)
	music_tracks["intro"] = intro_track
	var loading_track: AudioStreamWAV = load("res://audio/music/loading_loop.wav")
	_loop_wav_to_end(loading_track)
	music_tracks["loading"] = loading_track
	ambience_player = AudioStreamPlayer.new()
	ambience_player.stream = audio_streams["ambience"]
	ambience_player.volume_db = -25.0
	add_child(ambience_player)
	ambience_player.play()
	tension_player = AudioStreamPlayer.new()
	tension_player.stream = audio_streams["tension"]
	tension_player.volume_db = -48.0
	add_child(tension_player)
	tension_player.play()
	music_player = AudioStreamPlayer.new()
	music_player.volume_db = -80.0
	add_child(music_player)
	music_crossfade_player = AudioStreamPlayer.new()
	music_crossfade_player.volume_db = -80.0
	add_child(music_crossfade_player)
	story_audio_player = AudioStreamPlayer.new()
	story_audio_player.name = "StoryNarrationPlayer"
	add_child(story_audio_player)
	for index in range(8):
		var player_node := AudioStreamPlayer.new()
		add_child(player_node)
		sfx_players.append(player_node)

func _update_audio(delta: float) -> void:
	if not is_instance_valid(ambience_player):
		return
	var master_db := linear_to_db(maxf(master_volume, 0.001))
	var ambient_target := -80.0
	var tension_target := -48.0
	if audio_enabled and ui_state in ["game", "story"]:
		ambient_target = -27.0 + master_db
		tension_target += master_db
		if ui_state == "game" and shadow_state in ["ALERT", "CHASE"]:
			tension_target = (-32.0 if shadow_state == "ALERT" else -25.0) + master_db
	ambience_player.volume_db = lerpf(ambience_player.volume_db, ambient_target, 0.06)
	tension_player.volume_db = lerpf(tension_player.volume_db, tension_target, 0.08)
	if story_audio_player != null:
		story_audio_player.volume_db = (-4.0 + master_db) if audio_enabled else -80.0
	_update_music(delta, master_db)
	if shadow_state == "CHASE" and last_shadow_state != "CHASE":
		_play_sfx("whisper")
	last_shadow_state = shadow_state

func _play_sfx(cue_name: String) -> void:
	if not audio_enabled or not audio_streams.has(cue_name) or sfx_players.is_empty():
		return
	var player_node: AudioStreamPlayer = sfx_players[sfx_cursor]
	sfx_cursor = (sfx_cursor + 1) % sfx_players.size()
	player_node.stream = audio_streams[cue_name]
	var master_db := linear_to_db(maxf(master_volume, 0.001))
	var cue_db := -7.0
	match cue_name:
		"ui_move": cue_db = -12.0
		"ui_confirm": cue_db = -9.0
		"settings_open": cue_db = -11.0
		"boot": cue_db = -5.0
		"step": cue_db = -14.0
		"click": cue_db = -11.0
		"pickup": cue_db = -8.0
		"door": cue_db = -10.0
		"whisper": cue_db = -12.0
		"breath": cue_db = -10.0
		"memory_reveal": cue_db = -7.5
		"lantern_glow": cue_db = -10.0
		_:
			if cue_name.begins_with("note_"):
				cue_db = -13.0
	if story_voice_active:
		cue_db += STORY_SFX_DUCK_DB
	player_node.volume_db = cue_db + master_db
	player_node.play()

func _stop_sfx(cue_name: String) -> void:
	if not audio_streams.has(cue_name):
		return
	var cue_stream: AudioStream = audio_streams[cue_name]
	for player_node in sfx_players:
		if player_node.playing and player_node.stream == cue_stream:
			player_node.stop()

func _play_track(track_name: String, target_db: float = -10.0) -> void:
	if not music_tracks.has(track_name):
		return
	if music_transition_active and track_name == pending_music_name:
		music_transition_target_db = target_db
		return
	if music_transition_active:
		_settle_music_transition()
	if track_name == active_music_name and music_player.playing:
		music_target_db = target_db
		stop_music_after_fade = false
		return
	stop_music_after_fade = false
	music_crossfade_player.stream = music_tracks[track_name]
	music_crossfade_player.volume_db = -80.0
	music_crossfade_player.play()
	pending_music_name = track_name
	music_transition_target_db = target_db
	var current_master_db := linear_to_db(maxf(master_volume, 0.001)) if audio_enabled else -80.0
	music_transition_from_db = music_player.volume_db - current_master_db if music_player.playing else -80.0
	music_transition_elapsed = 0.0
	music_transition_active = true

func _settle_music_transition() -> void:
	if not music_transition_active:
		return
	var progress := clampf(music_transition_elapsed / MUSIC_CROSSFADE_SECONDS, 0.0, 1.0)
	var effective_master_db := linear_to_db(maxf(master_volume, 0.001)) if audio_enabled else -80.0
	if progress >= 0.5:
		music_player.stop()
		var outgoing_player := music_player
		music_player = music_crossfade_player
		music_crossfade_player = outgoing_player
		var incoming_gain := sin(progress * PI * 0.5)
		music_player.volume_db = music_transition_target_db + effective_master_db + linear_to_db(maxf(incoming_gain, 0.0001))
		active_music_name = pending_music_name
		music_target_db = music_transition_target_db
	else:
		music_crossfade_player.stop()
		music_crossfade_player.stream = null
		var outgoing_gain := cos(progress * PI * 0.5)
		music_player.volume_db = music_transition_from_db + effective_master_db + linear_to_db(maxf(outgoing_gain, 0.0001))
	pending_music_name = ""
	music_transition_active = false

func _update_music(delta: float, master_db: float) -> void:
	var effective_master_db := master_db if audio_enabled else -80.0
	if music_transition_active:
		music_transition_elapsed = minf(music_transition_elapsed + delta, MUSIC_CROSSFADE_SECONDS)
		var progress := clampf(music_transition_elapsed / MUSIC_CROSSFADE_SECONDS, 0.0, 1.0)
		var outgoing_gain := cos(progress * PI * 0.5)
		var incoming_gain := sin(progress * PI * 0.5)
		music_player.volume_db = music_transition_from_db + effective_master_db + linear_to_db(maxf(outgoing_gain, 0.0001))
		music_crossfade_player.volume_db = music_transition_target_db + effective_master_db + linear_to_db(maxf(incoming_gain, 0.0001))
		if progress >= 1.0:
			music_player.stop()
			var outgoing_player := music_player
			music_player = music_crossfade_player
			music_crossfade_player = outgoing_player
			music_player.volume_db = music_transition_target_db + effective_master_db
			music_crossfade_player.volume_db = -80.0
			active_music_name = pending_music_name
			music_target_db = music_transition_target_db
			pending_music_name = ""
			music_transition_active = false
	else:
		var target := music_target_db + effective_master_db
		var volume_response := 1.0 - exp(-delta * (MUSIC_STOP_FADE_RATE if stop_music_after_fade else 5.0))
		music_player.volume_db = lerpf(music_player.volume_db, target, volume_response)
		if stop_music_after_fade and music_player.volume_db <= -78.0:
			music_player.stop()
			music_player.stream = null
			active_music_name = ""
			music_target_db = -80.0
			stop_music_after_fade = false
	if not music_transition_active and active_music_name == "intro" and not music_player.playing:
		_play_track("intro", -4.0)

func _stop_music() -> void:
	if music_transition_active:
		_settle_music_transition()
	music_target_db = -80.0
	stop_music_after_fade = true

func _begin_loading(target: String) -> void:
	ui_state = "loading"
	menu = true
	loading_target = target
	loading_timer = 1.65 if target == "menu" else 2.1
	loading_progress = 0.0
	if target == "game" or (active_music_name != "intro" and pending_music_name != "intro"):
		_play_track("loading", -17.0)

func _begin_title_loading() -> void:
	_play_track("intro", -4.0)
	_begin_loading("menu")

func _finish_loading() -> void:
	if loading_target == "game":
		_start_game()
	else:
		ui_state = "menu"
		menu = true
		_play_track("intro", -4.0)

func _play_note(note: int) -> void:
	if note in [1, 2, 3, 4, 5, 6, 7]:
		_play_sfx("note_%d" % note)

func _play_music_hint() -> void:
	for note in MUSIC_PATTERN:
		_play_note(note)
		await get_tree().create_timer(0.48).timeout

func _process(delta: float) -> void:
	if observed_ui_state != ui_state:
		observed_ui_state = ui_state
		ui_state_age = 0.0
	else:
		ui_state_age += delta
	var selection_smoothing := 1.0 - exp(-delta * 13.0)
	menu_choice_visual = lerpf(menu_choice_visual, float(menu_choice), selection_smoothing)
	settings_choice_visual = lerpf(settings_choice_visual, float(settings_choice), selection_smoothing)
	var about_tab_delta := float(about_tab) - about_tab_visual
	if about_tab_delta > 1.5:
		about_tab_delta -= float(ABOUT_TABS.size())
	elif about_tab_delta < -1.5:
		about_tab_delta += float(ABOUT_TABS.size())
	about_tab_visual += about_tab_delta * (1.0 - exp(-delta * 10.0))
	if absf(about_tab_delta) < 0.004:
		about_tab_visual = float(about_tab)
	master_volume_visual = lerpf(master_volume_visual, master_volume, 1.0 - exp(-delta * 18.0))
	npc_talk_timer = maxf(0.0, npc_talk_timer - delta)
	npc_focus_blend = move_toward(npc_focus_blend, 1.0 if not npc_focus_id.is_empty() else 0.0, delta * 5.5)
	time += delta
	ambience_phase += delta
	collect_flash = maxf(0.0, collect_flash - delta)
	if ui_state in ["game", "story"]:
		active_play_seconds += delta
	if ui_state == "boot":
		boot_timer -= delta
		_update_audio(delta)
		if boot_timer <= 0.0:
			_begin_title_loading()
		queue_redraw()
		return
	if ui_state == "loading":
		loading_timer -= delta
		loading_progress = 1.0 - clampf(loading_timer / (1.65 if loading_target == "menu" else 2.1), 0.0, 1.0)
		_update_audio(delta)
		if loading_timer <= 0.0:
			_finish_loading()
		queue_redraw()
		return
	if ui_state == "story":
		_process_story(delta)
		_tick_autosave(delta)
		_update_audio(delta)
		queue_redraw()
		return
	if intro_timer > 0.0:
		intro_timer = maxf(0.0, intro_timer - delta)
		if intro_timer <= 0.0:
			_say(_controls_hint())
	_update_audio(delta)
	if message_timer > 0.0:
		message_timer -= delta
	if transition_fade > 0.0:
		transition_fade = maxf(0.0, transition_fade - delta * 1.6)
		queue_redraw()
		return
	if menu or ending or intro_timer > 0.0 or ui_state in ["settings", "about", "pause"]:
		npc_focus_id = ""
		queue_redraw()
		return
	_update_player(delta)
	if level <= 3:
		_update_shadow(delta)
	_update_npc_focus()
	_tick_autosave(delta)
	if level == 2 and not shadow_puzzle_solved and player.distance_to(Vector2(940, 360)) < 90:
		message = "Arahkan cahaya ke benda-benda. Temukan bayangan yang menyatu."
		message_timer = max(message_timer, 0.2)
	queue_redraw()

func _input(event: InputEvent) -> void:
	if ui_state == "story":
		if event is InputEventKey and event.pressed and not event.echo:
			if event.keycode == KEY_ESCAPE:
				_advance_story(true)
			elif event.keycode in [KEY_ENTER, KEY_SPACE]:
				_advance_story()
			return
		if event is InputEventScreenTouch and event.pressed:
			_advance_story()
			return
		if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			_advance_story()
			return
	if event is InputEventKey and event.pressed and not event.echo:
		if ui_state == "boot":
			_stop_sfx("boot")
			_play_sfx("ui_confirm")
			_begin_title_loading()
			return
		if ui_state == "loading":
			_finish_loading()
			return
		if ui_state == "menu":
			_menu_key(event.keycode)
			return
		if ui_state == "quit_confirm":
			_quit_confirmation_key(event.keycode)
			return
		if ui_state == "seasons":
			_season_browser_key(event.keycode)
			return
		if ui_state == "season_complete":
			_season_complete_key(event.keycode)
			return
		if ui_state == "slots":
			_save_slots_key(event.keycode)
			return
		if ui_state == "delete_confirm":
			_delete_confirmation_key(event.keycode)
			return
		if ui_state == "settings":
			_settings_key(event.keycode)
			return
		if ui_state == "about":
			_about_key(event.keycode)
			return
		if ui_state == "pause":
			_pause_key(event.keycode)
			return
		if ui_state == "ending":
			if event.keycode in [KEY_ENTER, KEY_SPACE]:
				_play_sfx("ui_confirm")
				_season_complete_key(event.keycode)
			return
	if ui_state == "settings" and volume_dragging:
		if event is InputEventScreenDrag and event.index == volume_drag_touch_index:
			_set_volume_from_pointer(make_input_local(event).position)
			return
		if event is InputEventScreenTouch and not event.pressed and event.index == volume_drag_touch_index:
			_set_volume_from_pointer(make_input_local(event).position)
			_finish_volume_drag()
			return
		if event is InputEventMouseMotion and volume_drag_mouse and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			_set_volume_from_pointer(make_input_local(event).position)
			return
		if event is InputEventMouseButton and not event.pressed and event.button_index == MOUSE_BUTTON_LEFT and volume_drag_mouse:
			_set_volume_from_pointer(make_input_local(event).position)
			_finish_volume_drag()
			return
	if event is InputEventMouseMotion and ui_state != "game":
		if not volume_dragging:
			_handle_ui_hover(make_input_local(event).position)
		return
	if ui_state in ["seasons", "season_complete"] and event is InputEventScreenTouch:
		var local_position: Vector2 = make_input_local(event).position
		if event.pressed:
			season_swipe_origin = local_position
			season_swipe_active = true
		else:
			if season_swipe_active and absf(local_position.x - season_swipe_origin.x) > 70.0:
				season_browser_index = posmod(season_browser_index + (-1 if local_position.x > season_swipe_origin.x else 1), STORY_CATALOG.SEASONS.size())
				episode_browser_index = 0
				_play_sfx("ui_move")
			elif season_swipe_active:
				_handle_ui_press(local_position, event.index, false)
			season_swipe_active = false
		return
	if event is InputEventScreenTouch and event.pressed and ui_state != "game":
		_handle_ui_press(make_input_local(event).position, event.index, false)
		return
	if event is InputEventMouseButton and event.pressed and ui_state != "game":
		if event.button_index == MOUSE_BUTTON_LEFT:
			_handle_ui_press(make_input_local(event).position, -1, true)
		return
	if ui_state == "game":
		_game_input(make_input_local(event))

func _menu_key(keycode: int) -> void:
	if keycode in [KEY_UP, KEY_W]:
		menu_choice = posmod(menu_choice - 1, 4)
		_play_sfx("ui_move")
	elif keycode in [KEY_DOWN, KEY_S]:
		menu_choice = posmod(menu_choice + 1, 4)
		_play_sfx("ui_move")
	elif keycode in [KEY_ENTER, KEY_SPACE]:
		_play_sfx("ui_confirm")
		_activate_menu_choice()
	elif keycode == KEY_M:
		audio_enabled = not audio_enabled
		_save_preferences()
		_play_sfx("ui_confirm")

func _quit_confirmation_key(keycode: int) -> void:
	if keycode in [KEY_ESCAPE, KEY_BACKSPACE]:
		_close_quit_confirmation()
	elif keycode in [KEY_LEFT, KEY_A, KEY_RIGHT, KEY_D]:
		quit_confirmation_choice = 1 - quit_confirmation_choice
		_play_sfx("ui_move")
	elif keycode in [KEY_ENTER, KEY_SPACE]:
		if quit_confirmation_choice == 0:
			_confirm_quit()
		else:
			_close_quit_confirmation()

func _activate_menu_choice() -> void:
	if menu_choice == 0:
		chapter_select_launch = false
		selected_start_level = 1
		_open_save_slots()
	elif menu_choice == 1:
		_open_season_browser("menu")
	elif menu_choice == 2:
		_open_settings("menu")
	else:
		_open_quit_confirmation()

func _open_quit_confirmation() -> void:
	if ui_state != "quit_confirm":
		quit_return_state = ui_state
		quit_return_menu = menu
	quit_confirmation_choice = 1
	_set_ui_state("quit_confirm")
	menu = true
	_play_sfx("settings_open")

func _close_quit_confirmation() -> void:
	_set_ui_state(quit_return_state)
	menu = quit_return_menu
	_play_sfx("ui_confirm")

func _confirm_quit() -> void:
	if close_in_progress:
		return
	close_in_progress = true
	_stop_story_voice()
	_release_audio_players()
	_finish_graceful_shutdown()

func _open_season_browser(return_state: String) -> void:
	season_browser_return_state = return_state
	if return_state == "menu":
		season_browser_index = 0
		episode_browser_index = 0
	else:
		season_browser_index = clampi(season_browser_index, 0, STORY_CATALOG.SEASONS.size() - 1)
		episode_browser_index = clampi(episode_browser_index, 0, 6)
	_set_ui_state("seasons")
	menu = true
	_play_sfx("settings_open")

func _season_browser_key(keycode: int) -> void:
	if keycode in [KEY_ESCAPE, KEY_BACKSPACE]:
		_set_ui_state(season_browser_return_state)
		menu = true
	elif keycode in [KEY_LEFT, KEY_A]:
		season_browser_index = posmod(season_browser_index - 1, STORY_CATALOG.SEASONS.size())
		episode_browser_index = 0
		_play_sfx("ui_move")
	elif keycode in [KEY_RIGHT, KEY_D]:
		season_browser_index = posmod(season_browser_index + 1, STORY_CATALOG.SEASONS.size())
		episode_browser_index = 0
		_play_sfx("ui_move")
	elif keycode in [KEY_UP, KEY_W]:
		episode_browser_index = posmod(episode_browser_index - 1, 7)
		_play_sfx("ui_move")
	elif keycode in [KEY_DOWN, KEY_S]:
		episode_browser_index = posmod(episode_browser_index + 1, 7)
		_play_sfx("ui_move")
	elif keycode in [KEY_ENTER, KEY_SPACE]:
		_activate_season_choice()

func _season_complete_key(keycode: int) -> void:
	if keycode in [KEY_LEFT, KEY_A]:
		season_browser_index = posmod(season_browser_index - 1, STORY_CATALOG.SEASONS.size())
		episode_browser_index = 0
		_play_sfx("ui_move")
	elif keycode in [KEY_RIGHT, KEY_D]:
		season_browser_index = posmod(season_browser_index + 1, STORY_CATALOG.SEASONS.size())
		episode_browser_index = 0
		_play_sfx("ui_move")
	elif keycode in [KEY_UP, KEY_W]:
		episode_browser_index = posmod(episode_browser_index - 1, 7)
		_play_sfx("ui_move")
	elif keycode in [KEY_DOWN, KEY_S]:
		episode_browser_index = posmod(episode_browser_index + 1, 7)
		_play_sfx("ui_move")
	elif keycode in [KEY_ENTER, KEY_SPACE]:
		if ui_state == "ending":
			var finished_season := STORY_CATALOG.season_index_for_level(level)
			season_browser_index = mini(finished_season + 1, STORY_CATALOG.SEASONS.size() - 1)
			episode_browser_index = 0 if finished_season < STORY_CATALOG.SEASONS.size() - 1 else 6
			_open_season_browser("season_complete")
		else:
			_activate_season_choice()
	elif keycode in [KEY_ESCAPE, KEY_BACKSPACE]:
		_return_to_title_menu()

func _activate_season_choice() -> void:
	selected_start_level = STORY_CATALOG.global_level(season_browser_index, episode_browser_index)
	chapter_select_launch = true
	if active_save_slot in range(1, SAVE_SLOT_COUNT + 1) and FileAccess.file_exists(_slot_config_path(active_save_slot)):
		if _load_save_slot(active_save_slot, selected_start_level):
			chapter_select_launch = false
			return
	_open_save_slots("season_complete" if ui_state == "season_complete" else "seasons")

func _set_ui_state(next_state: String) -> void:
	if ui_state == next_state:
		return
	ui_state = next_state
	ui_state_age = 0.0
	observed_ui_state = next_state
	pointer_hover_control = ""
	pointer_hover_index = -1
	season_swipe_active = false
	queue_redraw()

func _return_to_title_menu() -> void:
	_set_ui_state("menu")
	menu = true
	ending = false
	menu_choice = 0
	chapter_select_launch = false
	_play_sfx("ui_confirm")
	_play_track("intro", -4.0)

func _open_save_slots(return_state: String = "menu") -> void:
	_refresh_save_slots()
	selected_save_slot = 0
	slot_notice = ""
	save_slots_return_state = return_state
	_set_ui_state("slots")
	menu = true
	_play_sfx("ui_confirm")

func _save_slots_key(keycode: int) -> void:
	if keycode in [KEY_ESCAPE, KEY_BACKSPACE]:
		_set_ui_state(save_slots_return_state)
		menu = true
	elif keycode in [KEY_LEFT, KEY_A, KEY_UP, KEY_W]:
		selected_save_slot = posmod(selected_save_slot - 1, SAVE_SLOT_COUNT)
		_play_sfx("ui_move")
	elif keycode in [KEY_RIGHT, KEY_D, KEY_DOWN, KEY_S]:
		selected_save_slot = posmod(selected_save_slot + 1, SAVE_SLOT_COUNT)
		_play_sfx("ui_move")
	elif keycode == KEY_DELETE:
		if bool(save_slots[selected_save_slot].get("occupied", false)):
			_open_delete_confirmation(selected_save_slot)
	elif keycode in [KEY_ENTER, KEY_SPACE]:
		_select_save_slot(selected_save_slot)

func _delete_confirmation_key(keycode: int) -> void:
	if keycode in [KEY_ESCAPE, KEY_BACKSPACE]:
		_close_delete_confirmation()
	elif keycode in [KEY_LEFT, KEY_A, KEY_RIGHT, KEY_D]:
		delete_confirmation_choice = 1 - delete_confirmation_choice
		_play_sfx("ui_move")
	elif keycode in [KEY_ENTER, KEY_SPACE]:
		if delete_confirmation_choice == 0:
			_delete_save_slot(pending_delete_slot)
		else:
			_close_delete_confirmation()

func _slot_config_path(slot: int) -> String:
	return _save_directory_path().path_join("slot_%d.cfg" % slot)

func _slot_preview_path(slot: int) -> String:
	return _save_directory_path().path_join("slot_%d.png" % slot)

func _refresh_save_slots() -> void:
	save_slots.clear()
	save_previews.clear()
	for slot in range(1, SAVE_SLOT_COUNT + 1):
		var data: Dictionary = {"occupied": false, "valid": true}
		var preview: Texture2D
		var config_path := _slot_config_path(slot)
		if FileAccess.file_exists(config_path):
			var config := ConfigFile.new()
			var load_error := config.load(config_path)
			if load_error != OK:
				push_error("Memori %d gagal dibaca: %s" % [slot, error_string(load_error)])
				data = {"occupied": true, "valid": false, "error": "Data memori tidak dapat dibaca."}
			elif int(config.get_value("save", "version", 0)) not in [1, 2, 3]:
				data = {"occupied": true, "valid": false, "error": "Versi data save tidak didukung."}
				push_error("Memori %d memakai versi data yang tidak didukung." % slot)
			else:
				var saved_level: Variant = config.get_value("progress", "level", 0)
				var saved_player: Variant = config.get_value("progress", "player", null)
				if typeof(saved_level) != TYPE_INT or int(saved_level) < 1 or int(saved_level) > TOTAL_CAMPAIGN_EPISODES or typeof(saved_player) != TYPE_VECTOR2:
					data = {"occupied": true, "valid": false, "error": "Data progress memori tidak valid."}
					push_error("Memori %d memiliki data progress yang tidak valid." % slot)
				else:
					data = {
						"occupied": true,
						"valid": true,
						"saved_at": str(config.get_value("save", "saved_at", "Waktu tidak tersedia")),
						"level": int(saved_level),
						"season": STORY_CATALOG.season_index_for_level(int(saved_level)) + 1,
						"diary_count": clampi(int(config.get_value("progress", "diary_count", 0)), 0, 7),
						"understanding": clampi(int(config.get_value("progress", "understanding_score", 0)), 0, 100),
						"season_completed": bool(config.get_value("progress", "season_completed", false))
					}
			var image_path := _slot_preview_path(slot)
			if FileAccess.file_exists(image_path):
				var image := Image.new()
				var image_error := image.load(image_path)
				if image_error == OK:
					preview = ImageTexture.create_from_image(image)
				else:
					push_error("Pratinjau memori %d gagal dibaca: %s" % [slot, error_string(image_error)])
		save_slots.append(data)
		save_previews.append(preview)

func _select_save_slot(slot: int) -> void:
	if slot < 0 or slot >= SAVE_SLOT_COUNT:
		return
	selected_save_slot = slot
	var data: Dictionary = save_slots[slot]
	var selected_episode_level := selected_start_level if chapter_select_launch else 0
	if bool(data.get("occupied", false)):
		if not bool(data.get("valid", false)):
			slot_notice = str(data.get("error", "Memori tidak dapat dibuka."))
			_play_sfx("click")
			return
		if not _load_save_slot(slot + 1, selected_episode_level):
			_play_sfx("click")
			return
	else:
		active_save_slot = slot + 1
		autosave_timer = 0.0
		active_play_seconds = 0.0
		understanding_score = 0
		season_completed = false
		completed_seasons.clear()
		completed_episode_levels.clear()
		_start_game(selected_start_level if chapter_select_launch else 1)
	chapter_select_launch = false

func _handle_save_slot_press(pointer_position: Vector2) -> void:
	if Rect2(550,626,180,36).has_point(pointer_position):
		_set_ui_state(save_slots_return_state)
		menu = true
		return
	for index in range(SAVE_SLOT_COUNT):
		var card := Rect2(65.0 + index * 390.0, 184.0, 370.0, 416.0)
		if not card.has_point(pointer_position):
			continue
		selected_save_slot = index
		var occupied := bool(save_slots[index].get("occupied", false))
		var delete_rect := Rect2(card.position + Vector2(18,366), Vector2(334,34))
		if occupied and delete_rect.has_point(pointer_position):
			_open_delete_confirmation(index)
		else:
			_select_save_slot(index)
		return

func _open_delete_confirmation(slot_index: int) -> void:
	pending_delete_slot = slot_index
	delete_confirmation_choice = 1
	_set_ui_state("delete_confirm")
	_play_sfx("settings_open")

func _close_delete_confirmation() -> void:
	_set_ui_state("slots")
	_play_sfx("ui_confirm")

func _delete_save_slot(slot_index: int) -> void:
	if slot_index < 0 or slot_index >= SAVE_SLOT_COUNT:
		return
	for path in [_slot_config_path(slot_index + 1), _slot_preview_path(slot_index + 1)]:
		if not FileAccess.file_exists(path):
			continue
		var remove_error := DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
		if remove_error != OK:
			push_error("Gagal menghapus berkas memori %d: %s" % [slot_index + 1, error_string(remove_error)])
			slot_notice = "Berkas memori gagal dihapus. Periksa penyimpanan perangkat."
			_set_ui_state("slots")
			return
	if active_save_slot == slot_index + 1:
		active_save_slot = 0
	_refresh_save_slots()
	selected_save_slot = slot_index
	slot_notice = "Memori %d berhasil dihapus." % (slot_index + 1)
	_set_ui_state("slots")
	menu = true
	_play_sfx("ui_confirm")

func _format_save_timestamp() -> String:
	var date := Time.get_datetime_dict_from_system()
	var weekdays := ["Minggu", "Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu"]
	var months := ["Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli", "Agustus", "September", "Oktober", "November", "Desember"]
	var weekday_index := clampi(int(date.get("weekday", 0)), 0, weekdays.size() - 1)
	var month_index := clampi(int(date.get("month", 1)) - 1, 0, months.size() - 1)
	return "%s, %02d %s %04d • %02d:%02d:%02d" % [
		weekdays[weekday_index], int(date.get("day", 1)), months[month_index],
		int(date.get("year", 2000)), int(date.get("hour", 0)),
		int(date.get("minute", 0)), int(date.get("second", 0))
	]

func _save_active_slot() -> bool:
	if active_save_slot < 1 or active_save_slot > SAVE_SLOT_COUNT:
		return true
	var directory_path := ProjectSettings.globalize_path(_save_directory_path())
	if not DirAccess.dir_exists_absolute(directory_path):
		var directory_error := DirAccess.make_dir_recursive_absolute(directory_path)
		if directory_error != OK:
			push_error("Folder save tidak dapat dibuat: %s" % error_string(directory_error))
			return false
	var config := ConfigFile.new()
	config.set_value("save", "version", 3)
	config.set_value("save", "saved_at", _format_save_timestamp())
	config.set_value("save", "state", "story" if ui_state == "story" else "season_complete" if ui_state == "season_complete" else "ending" if ui_state == "ending" else "game")
	config.set_value("progress", "level", level)
	config.set_value("progress", "player", player)
	config.set_value("progress", "player_dir", player_dir)
	config.set_value("progress", "lantern_on", lantern_on)
	config.set_value("progress", "lantern_angle", lantern_angle)
	config.set_value("progress", "is_hidden", is_hidden)
	config.set_value("progress", "shadow_pos", shadow_pos)
	config.set_value("progress", "shadow_state", shadow_state)
	config.set_value("progress", "shadow_alert", shadow_alert)
	config.set_value("progress", "shadow_speed", shadow_speed)
	config.set_value("progress", "last_seen_pos", last_seen_pos)
	config.set_value("progress", "search_timer", search_timer)
	config.set_value("progress", "diary_found", diary_found)
	config.set_value("progress", "npc_conversations", npc_conversations)
	config.set_value("progress", "music_input", music_input)
	config.set_value("progress", "attic_input", attic_input)
	config.set_value("progress", "music_solved", music_solved)
	config.set_value("progress", "shadow_puzzle_solved", shadow_puzzle_solved)
	config.set_value("progress", "level3_complete", level3_complete)
	config.set_value("progress", "note_hint", note_hint)
	config.set_value("progress", "diary_count", diary_found.size())
	config.set_value("progress", "active_play_seconds", active_play_seconds)
	config.set_value("progress", "understanding_score", understanding_score)
	config.set_value("progress", "season_completed", season_completed)
	config.set_value("progress", "completed_seasons", completed_seasons)
	config.set_value("progress", "completed_episode_levels", completed_episode_levels)
	config.set_value("progress", "campaign_clues", campaign_clues)
	config.set_value("progress", "campaign_input", campaign_input)
	config.set_value("progress", "campaign_route_index", campaign_route_index)
	config.set_value("progress", "campaign_puzzle_solved", campaign_puzzle_solved)
	config.set_value("progress", "campaign_choice", campaign_choice)
	config.set_value("progress", "pending_episode_level", pending_episode_level)
	config.set_value("story", "sequence", story_sequence)
	config.set_value("story", "index", story_index)
	config.set_value("story", "elapsed", story_elapsed)
	config.set_value("story", "return_state", story_return_state)
	config.set_value("story", "followup", story_followup)
	config.set_value("story", "diary_index", story_diary_index)
	var save_error := config.save(_slot_config_path(active_save_slot))
	if save_error != OK:
		push_error("Progress memori %d gagal disimpan: %s" % [active_save_slot, error_string(save_error)])
		return false
	if DisplayServer.get_name() == "headless":
		return true
	var game_viewport := get_viewport()
	if game_viewport == null or game_viewport.get_texture() == null:
		push_warning("Pratinjau memori %d tidak tersedia; progress tetap tersimpan." % active_save_slot)
		return true
	var image := game_viewport.get_texture().get_image()
	if image == null or image.is_empty():
		push_warning("Pratinjau memori %d tidak tersedia; progress tetap tersimpan." % active_save_slot)
		return true
	image.resize(SAVE_PREVIEW_SIZE.x, SAVE_PREVIEW_SIZE.y, Image.INTERPOLATE_LANCZOS)
	var image_error := image.save_png(_slot_preview_path(active_save_slot))
	if image_error != OK:
		push_error("Pratinjau memori %d gagal disimpan: %s" % [active_save_slot, error_string(image_error)])
		return false
	return true

func _tick_autosave(delta: float) -> void:
	if active_save_slot < 1:
		return
	autosave_timer += delta
	if autosave_timer >= 12.0:
		autosave_timer = 0.0
		_save_active_slot()

func _load_save_slot(slot: int, selected_episode_level: int = 0) -> bool:
	var config := ConfigFile.new()
	var load_error := config.load(_slot_config_path(slot))
	if load_error != OK:
		push_error("Memori %d gagal dimuat: %s" % [slot, error_string(load_error)])
		slot_notice = "Progress memori gagal dibuka."
		_refresh_save_slots()
		return false
	var saved_level: Variant = config.get_value("progress", "level", 0)
	var saved_player: Variant = config.get_value("progress", "player", null)
	var saved_direction: Variant = config.get_value("progress", "player_dir", null)
	var saved_shadow: Variant = config.get_value("progress", "shadow_pos", Vector2(1030, 350))
	var saved_last_seen: Variant = config.get_value("progress", "last_seen_pos", Vector2(245, 390))
	if typeof(saved_level) != TYPE_INT or int(saved_level) < 1 or int(saved_level) > TOTAL_CAMPAIGN_EPISODES or typeof(saved_player) != TYPE_VECTOR2 or typeof(saved_direction) != TYPE_VECTOR2 or typeof(saved_shadow) != TYPE_VECTOR2 or typeof(saved_last_seen) != TYPE_VECTOR2:
		push_error("Memori %d memiliki data progress yang tidak valid." % slot)
		slot_notice = "Data memori tidak valid. Hapus memori ini lalu mulai lagi."
		_refresh_save_slots()
		return false
	var saved_state := str(config.get_value("save", "state", "game"))
	var saved_sequence := str(config.get_value("story", "sequence", ""))
	var saved_return_state := str(config.get_value("story", "return_state", "game"))
	var saved_diary_index := int(config.get_value("story", "diary_index", -1))
	var saved_followup := str(config.get_value("story", "followup", ""))
	if saved_state not in ["game", "story", "ending", "season_complete"] or saved_return_state not in ["game", "ending"] or (not saved_followup.is_empty() and not _is_valid_story_sequence(saved_followup)):
		push_error("Memori %d memiliki status permainan yang tidak valid." % slot)
		slot_notice = "Data memori tidak valid. Hapus memori ini lalu mulai lagi."
		_refresh_save_slots()
		return false
	if saved_state == "story" and not _is_valid_story_sequence(saved_sequence):
		push_error("Memori %d berisi rangkaian cerita yang tidak dikenal." % slot)
		slot_notice = "Data cerita memori tidak valid. Hapus memori ini lalu mulai lagi."
		_refresh_save_slots()
		return false
	active_save_slot = slot
	autosave_timer = 0.0
	_stop_music()
	level = int(saved_level)
	active_play_seconds = maxf(0.0, float(config.get_value("progress", "active_play_seconds", 0.0)))
	understanding_score = clampi(int(config.get_value("progress", "understanding_score", 0)), 0, 100)
	season_completed = bool(config.get_value("progress", "season_completed", saved_state in ["ending", "season_complete"]))
	if season_completed:
		var finished_season_index := STORY_CATALOG.season_index_for_level(level)
		season_browser_index = mini(finished_season_index + 1, STORY_CATALOG.SEASONS.size() - 1)
		episode_browser_index = 0 if finished_season_index < STORY_CATALOG.SEASONS.size() - 1 else 6
	completed_seasons.clear()
	for completed_season in config.get_value("progress", "completed_seasons", []):
		if typeof(completed_season) == TYPE_INT and int(completed_season) in range(1, STORY_CATALOG.SEASONS.size() + 1) and int(completed_season) not in completed_seasons:
			completed_seasons.append(int(completed_season))
	if season_completed:
		var completed_season_number := STORY_CATALOG.season_index_for_level(level) + 1
		if completed_season_number not in completed_seasons:
			completed_seasons.append(completed_season_number)
	completed_episode_levels.clear()
	var saved_completed_episode_levels: Variant = config.get_value("progress", "completed_episode_levels", null)
	if saved_completed_episode_levels is Array:
		for completed_episode_level in saved_completed_episode_levels:
			if typeof(completed_episode_level) == TYPE_INT and int(completed_episode_level) in range(1, TOTAL_CAMPAIGN_EPISODES + 1) and int(completed_episode_level) not in completed_episode_levels:
				completed_episode_levels.append(int(completed_episode_level))
	else:
		# Legacy slots only stored completed seasons, so restore their episode rows as complete.
		for legacy_completed_season_number in completed_seasons:
			var first_level := (legacy_completed_season_number - 1) * 7 + 1
			for completed_episode_level in range(first_level, first_level + 7):
				_mark_episode_completed(completed_episode_level)
		if season_completed:
			_mark_episode_completed(level)
	player = saved_player
	player_velocity = Vector2.ZERO
	player_dir = saved_direction.normalized()
	walk_cycle = 0.0
	if player_dir.is_zero_approx():
		player_dir = Vector2.RIGHT
	lantern_on = bool(config.get_value("progress", "lantern_on", config.get_value("progress", "flashlight_on", true)))
	lantern_angle = float(config.get_value("progress", "lantern_angle", player_dir.angle()))
	is_hidden = bool(config.get_value("progress", "is_hidden", false))
	shadow_pos = saved_shadow
	shadow_velocity = Vector2.ZERO
	shadow_patrol_index = 0
	shadow_state = str(config.get_value("progress", "shadow_state", "PATROL"))
	if shadow_state not in ["PATROL", "ALERT", "CHASE", "SEARCH"]:
		shadow_state = "PATROL"
	shadow_alert = clampf(float(config.get_value("progress", "shadow_alert", 0.0)), 0.0, 1.0)
	shadow_speed = maxf(32.0, float(config.get_value("progress", "shadow_speed", 105.0)))
	last_seen_pos = saved_last_seen
	search_timer = maxf(0.0, float(config.get_value("progress", "search_timer", 0.0)))
	diary_found.clear()
	for page in config.get_value("progress", "diary_found", []):
		if typeof(page) == TYPE_INT and int(page) in range(1, 8) and int(page) not in diary_found:
			diary_found.append(int(page))
	music_input.clear()
	for note in config.get_value("progress", "music_input", []):
		if typeof(note) == TYPE_INT and int(note) in range(1, 4):
			music_input.append(int(note))
	attic_input.clear()
	for memory in config.get_value("progress", "attic_input", []):
		if typeof(memory) == TYPE_INT and int(memory) in range(1, 8):
			attic_input.append(int(memory))
	music_solved = bool(config.get_value("progress", "music_solved", false))
	shadow_puzzle_solved = bool(config.get_value("progress", "shadow_puzzle_solved", false))
	level3_complete = bool(config.get_value("progress", "level3_complete", false))
	note_hint = bool(config.get_value("progress", "note_hint", false))
	campaign_clues.clear()
	for clue_index in config.get_value("progress", "campaign_clues", []):
		if typeof(clue_index) == TYPE_INT and int(clue_index) in range(3) and int(clue_index) not in campaign_clues:
			campaign_clues.append(int(clue_index))
	campaign_input.clear()
	for input_value in config.get_value("progress", "campaign_input", []):
		if typeof(input_value) == TYPE_INT and int(input_value) in range(1, 4):
			campaign_input.append(int(input_value))
	campaign_route_index = clampi(int(config.get_value("progress", "campaign_route_index", 0)), 0, 3)
	campaign_puzzle_solved = bool(config.get_value("progress", "campaign_puzzle_solved", false))
	campaign_choice = clampi(int(config.get_value("progress", "campaign_choice", 0)), 0, 3)
	pending_episode_level = clampi(int(config.get_value("progress", "pending_episode_level", 0)), 0, TOTAL_CAMPAIGN_EPISODES)
	npc_conversations.clear()
	var saved_conversations: Variant = config.get_value("progress", "npc_conversations", {})
	if typeof(saved_conversations) == TYPE_DICTIONARY:
		for echo_id in saved_conversations:
			var conversation_count: Variant = saved_conversations[echo_id]
			if typeof(conversation_count) == TYPE_INT:
				npc_conversations[str(echo_id)] = maxi(0, int(conversation_count))
	npc_focus_id = ""
	npc_talking_id = ""
	npc_talk_timer = 0.0
	touch_active = false
	touch_move_index = -1
	touch_breath_active = false
	touch_breath_indices.clear()
	touch_number_index = 0
	touch_number_touch_index = -1
	breathing = false
	touch_vector = Vector2.ZERO
	story_followup = saved_followup
	ending = false
	if saved_state == "story" and saved_sequence == "diary" and saved_diary_index not in range(1, 8):
		push_error("Memori %d memiliki nomor halaman cerita yang tidak valid." % slot)
		active_save_slot = 0
		return false
	if selected_episode_level > 0:
		active_play_seconds = 0.0
		understanding_score = 0
		season_completed = false
		chapter_select_launch = true
		_start_game(selected_episode_level)
		chapter_select_launch = false
		return true
	if saved_state == "story":
		restoring_save = true
		_begin_story(saved_sequence, saved_return_state, saved_diary_index)
		story_index = clampi(int(config.get_value("story", "index", 0)), 0, story_cards.size() - 1)
		story_elapsed = 0.0
		story_exit_started = false
		_start_story_card_voice()
		story_followup = str(config.get_value("story", "followup", ""))
		restoring_save = false
	elif saved_state in ["ending", "season_complete"]:
		ui_state = "season_complete"
		ending = true
		menu = false
	else:
		ui_state = "game"
		ending = false
		menu = false
	message = "Progress memori %d berhasil dimuat." % slot
	message_timer = 3.5
	shadow_speed = maxf(32.0, shadow_speed)
	_play_sfx("ui_confirm")
	return true

func _settings_key(keycode: int) -> void:
	if keycode == KEY_ESCAPE:
		_close_settings()
	elif keycode in [KEY_UP, KEY_W]:
		settings_choice = posmod(settings_choice - 1, SETTINGS_ROW_Y.size())
		_play_sfx("ui_move")
	elif keycode in [KEY_DOWN, KEY_S]:
		settings_choice = posmod(settings_choice + 1, SETTINGS_ROW_Y.size())
		_play_sfx("ui_move")
	elif keycode in [KEY_LEFT, KEY_A] and settings_choice == 0:
		_change_volume(-0.05)
	elif keycode in [KEY_RIGHT, KEY_D] and settings_choice == 0:
		_change_volume(0.05)
	elif keycode in [KEY_ENTER, KEY_SPACE] and settings_choice == 1:
		audio_enabled = not audio_enabled
		_save_preferences()
		_play_sfx("ui_confirm")
	elif keycode in [KEY_ENTER, KEY_SPACE] and settings_choice == 2:
		_toggle_narration()
	elif keycode in [KEY_ENTER, KEY_SPACE] and settings_choice == 3:
		gentle_mode = not gentle_mode
		_save_preferences()
		_play_sfx("ui_confirm")
	elif keycode in [KEY_ENTER, KEY_SPACE] and settings_choice == 4:
		_open_about()
	elif keycode == KEY_M:
		audio_enabled = not audio_enabled
		_save_preferences()
		_play_sfx("ui_confirm")
	elif keycode in [KEY_ENTER, KEY_SPACE] and settings_choice == 5:
		_close_settings()

func _about_key(keycode: int) -> void:
	if keycode in [KEY_ESCAPE, KEY_BACKSPACE]:
		_close_about()
	elif keycode in [KEY_LEFT, KEY_A]:
		about_tab = posmod(about_tab - 1, ABOUT_TABS.size())
		_play_sfx("ui_move")
	elif keycode in [KEY_RIGHT, KEY_D]:
		about_tab = posmod(about_tab + 1, ABOUT_TABS.size())
		_play_sfx("ui_move")

func _pause_key(keycode: int) -> void:
	if keycode == KEY_ESCAPE:
		_resume_game()
	elif keycode in [KEY_UP, KEY_W]:
		menu_choice = posmod(menu_choice - 1, 4)
		_play_sfx("ui_move")
	elif keycode in [KEY_DOWN, KEY_S]:
		menu_choice = posmod(menu_choice + 1, 4)
		_play_sfx("ui_move")
	elif keycode in [KEY_ENTER, KEY_SPACE]:
		_activate_pause_choice()

func _activate_pause_choice() -> void:
	_play_sfx("ui_confirm")
	if menu_choice == 0:
		_resume_game()
	elif menu_choice == 1:
		_open_settings("pause")
	elif menu_choice == 2:
		_begin_loading("game")
	else:
		_save_active_slot()
		active_save_slot = 0
		_set_ui_state("menu")
		menu = true
		ending = false
		menu_choice = 0
		_play_track("intro", -4.0)

func _open_settings(return_state: String) -> void:
	settings_return_state = return_state
	settings_choice = 0
	volume_dragging = false
	volume_drag_touch_index = -1
	volume_drag_mouse = false
	_set_ui_state("settings")
	menu = true
	_play_sfx("settings_open")

func _open_about() -> void:
	about_return_state = "settings"
	about_tab = 0
	about_tab_visual = 0.0
	_set_ui_state("about")
	menu = true
	_play_sfx("settings_open")

func _close_about() -> void:
	_set_ui_state(about_return_state)
	menu = ui_state != "game"
	_play_sfx("ui_confirm")

func _close_settings() -> void:
	volume_dragging = false
	volume_drag_touch_index = -1
	volume_drag_mouse = false
	_set_ui_state(settings_return_state)
	menu = ui_state != "game"
	_play_sfx("ui_confirm")

func _resume_game() -> void:
	_set_ui_state("game")
	menu = false
	_stop_music()
	_play_sfx("ui_confirm")

func _open_pause() -> void:
	_save_active_slot()
	_set_ui_state("pause")
	menu = true
	menu_choice = 0
	touch_active = false
	touch_move_index = -1
	touch_breath_active = false
	touch_breath_indices.clear()
	touch_number_index = 0
	touch_number_touch_index = -1
	breathing = false
	touch_vector = Vector2.ZERO
	_play_sfx("settings_open")
	_play_track("title", -12.0)

func _change_volume(amount: float) -> void:
	master_volume = clampf(master_volume + amount, 0.0, 1.0)
	_save_preferences()
	_play_sfx("ui_move")

func _set_volume_from_pointer(pointer_position: Vector2) -> void:
	master_volume = clampf((pointer_position.x - 645.0) / 190.0, 0.0, 1.0)

func _finish_volume_drag() -> void:
	volume_dragging = false
	volume_drag_touch_index = -1
	volume_drag_mouse = false
	_save_preferences()

func _handle_ui_hover(pointer_position: Vector2) -> void:
	pointer_hover_control = ""
	pointer_hover_index = -1
	if ui_state == "quit_confirm":
		if Rect2(408,405,210,58).has_point(pointer_position):
			quit_confirmation_choice = 0
			pointer_hover_control = "quit_yes"
		elif Rect2(662,405,210,58).has_point(pointer_position):
			quit_confirmation_choice = 1
			pointer_hover_control = "quit_no"
	elif ui_state == "menu":
		if pointer_position.x >= 660.0 and pointer_position.x <= 1150.0 and pointer_position.y >= 340.0 and pointer_position.y < 536.0:
			menu_choice = clampi(int((pointer_position.y - 344.0) / 48.0), 0, 3)
			pointer_hover_control = "menu"
	elif ui_state in ["seasons", "season_complete"]:
		if Rect2(1068,85,48,42).has_point(pointer_position):
			pointer_hover_control = "season_previous"
		elif Rect2(1124,85,48,42).has_point(pointer_position):
			pointer_hover_control = "season_next"
		elif Rect2(105,574,420,48).has_point(pointer_position):
			pointer_hover_control = "season_select"
		elif Rect2(1000,578,170,42).has_point(pointer_position):
			pointer_hover_control = "season_back"
		else:
			for index in range(7):
				var episode_row := Rect2(560,180 + index * 50,600,46)
				if episode_row.has_point(pointer_position):
					episode_browser_index = index
					pointer_hover_control = "season_episode"
					pointer_hover_index = index
					return
	elif ui_state == "settings":
		if pointer_position.x >= 340.0 and pointer_position.x <= 940.0:
			for row in range(SETTINGS_ROW_Y.size()):
				if absf(pointer_position.y - SETTINGS_ROW_Y[row]) <= 27.0:
					settings_choice = row
					pointer_hover_control = "settings"
					pointer_hover_index = row
					break
	elif ui_state == "about":
		if pointer_position.y >= 178.0 and pointer_position.y <= 232.0 and pointer_position.x >= 145.0 and pointer_position.x <= 1135.0:
			if pointer_position.x < 490.0:
				about_tab = 0
			elif pointer_position.x < 790.0:
				about_tab = 1
			else:
				about_tab = 2
			pointer_hover_control = "about_tab"
			pointer_hover_index = about_tab
		elif pointer_position.y >= 592.0 and pointer_position.y <= 648.0 and pointer_position.x >= 490.0 and pointer_position.x <= 790.0:
			pointer_hover_control = "about_back"
	elif ui_state == "pause":
		if pointer_position.x >= 490.0 and pointer_position.x <= 790.0 and pointer_position.y >= 345.0 and pointer_position.y < 585.0:
			menu_choice = clampi(int((pointer_position.y - 345.0) / 57.0), 0, 3)
			pointer_hover_control = "pause"
	elif ui_state == "slots":
		if Rect2(550,626,180,36).has_point(pointer_position):
			pointer_hover_control = "slots_back"
			return
		for index in range(SAVE_SLOT_COUNT):
			var card := Rect2(65.0 + index * 390.0, 184.0, 370.0, 416.0)
			if not card.has_point(pointer_position):
				continue
			selected_save_slot = index
			pointer_hover_index = index
			var data: Dictionary = save_slots[index]
			if bool(data.get("occupied", false)) and Rect2(card.position + Vector2(18,366), Vector2(334,34)).has_point(pointer_position):
				pointer_hover_control = "slot_delete"
			elif Rect2(card.position + Vector2(18,316), Vector2(334,42)).has_point(pointer_position):
				pointer_hover_control = "slot_select"
			else:
				pointer_hover_control = "slot_card"
			return
	elif ui_state == "delete_confirm":
		if Rect2(408,408,210,56).has_point(pointer_position):
			delete_confirmation_choice = 0
			pointer_hover_control = "delete_yes"
		elif Rect2(662,408,210,56).has_point(pointer_position):
			delete_confirmation_choice = 1
			pointer_hover_control = "delete_no"

func _handle_ui_press(pointer_position: Vector2, touch_index: int = -1, is_mouse: bool = false) -> void:
	_handle_ui_hover(pointer_position)
	if ui_state == "quit_confirm":
		if Rect2(408,405,210,58).has_point(pointer_position):
			_confirm_quit()
		elif Rect2(662,405,210,58).has_point(pointer_position):
			_close_quit_confirmation()
	elif ui_state == "boot":
		_stop_sfx("boot")
		_play_sfx("ui_confirm")
		_begin_title_loading()
	elif ui_state == "loading":
		_play_sfx("ui_confirm")
		_finish_loading()
	elif ui_state == "ending":
		_play_sfx("ui_confirm")
		_season_complete_key(KEY_ENTER)
	elif ui_state == "season_complete":
		if Rect2(1068,85,48,42).has_point(pointer_position):
			season_browser_index = posmod(season_browser_index - 1, STORY_CATALOG.SEASONS.size())
			episode_browser_index = 0
			_play_sfx("ui_move")
		elif Rect2(1124,85,48,42).has_point(pointer_position):
			season_browser_index = posmod(season_browser_index + 1, STORY_CATALOG.SEASONS.size())
			episode_browser_index = 0
			_play_sfx("ui_move")
		elif Rect2(560,180,600,346).has_point(pointer_position):
			episode_browser_index = clampi(int((pointer_position.y - 180.0) / 50.0), 0, 6)
			_play_sfx("ui_confirm")
		elif Rect2(105,574,420,48).has_point(pointer_position):
			_activate_season_choice()
		elif Rect2(1000,578,170,42).has_point(pointer_position):
			_return_to_title_menu()
	elif ui_state == "menu":
		if pointer_position.x >= 660.0 and pointer_position.x <= 1150.0 and pointer_position.y >= 340.0 and pointer_position.y < 536.0:
			menu_choice = clampi(int((pointer_position.y - 344.0) / 48.0), 0, 3)
			_play_sfx("ui_confirm")
			_activate_menu_choice()
	elif ui_state == "seasons":
		if Rect2(1068,85,48,42).has_point(pointer_position):
			season_browser_index = posmod(season_browser_index - 1, STORY_CATALOG.SEASONS.size())
			episode_browser_index = 0
			_play_sfx("ui_move")
		elif Rect2(1124,85,48,42).has_point(pointer_position):
			season_browser_index = posmod(season_browser_index + 1, STORY_CATALOG.SEASONS.size())
			episode_browser_index = 0
			_play_sfx("ui_move")
		elif Rect2(560,180,600,346).has_point(pointer_position):
			episode_browser_index = clampi(int((pointer_position.y - 180.0) / 50.0), 0, 6)
			_play_sfx("ui_confirm")
		elif Rect2(105,574,420,48).has_point(pointer_position):
			_activate_season_choice()
		elif Rect2(1000,578,170,42).has_point(pointer_position):
			_set_ui_state(season_browser_return_state)
			menu = true
	elif ui_state == "slots":
		_handle_save_slot_press(pointer_position)
	elif ui_state == "delete_confirm":
		if Rect2(408,408,210,56).has_point(pointer_position):
			_delete_save_slot(pending_delete_slot)
		elif Rect2(662,408,210,56).has_point(pointer_position):
			_close_delete_confirmation()
	elif ui_state == "settings":
		var settings_row := -1
		for row in range(SETTINGS_ROW_Y.size()):
			if absf(pointer_position.y - SETTINGS_ROW_Y[row]) <= 27.0:
				settings_row = row
				break
		if settings_row < 0 or pointer_position.x < 340.0 or pointer_position.x > 940.0:
			return
		if settings_row == 0:
			settings_choice = 0
			if pointer_position.x >= 620.0 and pointer_position.x <= 860.0:
				volume_dragging = true
				volume_drag_touch_index = touch_index
				volume_drag_mouse = is_mouse
				_set_volume_from_pointer(pointer_position)
		elif settings_row == 1:
			settings_choice = 1
			audio_enabled = not audio_enabled
			_save_preferences()
			_play_sfx("ui_confirm")
		elif settings_row == 2:
			settings_choice = 2
			_toggle_narration()
		elif settings_row == 3:
			settings_choice = 3
			gentle_mode = not gentle_mode
			_save_preferences()
			_play_sfx("ui_confirm")
		elif settings_row == 4:
			settings_choice = 4
			_open_about()
		elif settings_row == 5:
			settings_choice = 5
			_close_settings()
	elif ui_state == "about":
		if pointer_position.y >= 178.0 and pointer_position.y <= 232.0 and pointer_position.x >= 145.0 and pointer_position.x <= 1135.0:
			if pointer_position.x < 490.0:
				about_tab = 0
			elif pointer_position.x < 790.0:
				about_tab = 1
			else:
				about_tab = 2
			_play_sfx("ui_confirm")
		elif pointer_position.y >= 592.0 and pointer_position.y <= 648.0 and pointer_position.x >= 490.0 and pointer_position.x <= 790.0:
			_close_about()
	elif ui_state == "pause":
		if pointer_position.x < 490.0 or pointer_position.x > 790.0:
			return
		if pointer_position.y >= 345.0 and pointer_position.y < 405.0:
			menu_choice = 0
		elif pointer_position.y >= 405.0 and pointer_position.y < 465.0:
			menu_choice = 1
		elif pointer_position.y >= 465.0 and pointer_position.y < 525.0:
			menu_choice = 2
		elif pointer_position.y >= 525.0 and pointer_position.y < 585.0:
			menu_choice = 3
		else:
			return
		_activate_pause_choice()

func _game_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if intro_timer > 0.0:
			return
		match event.keycode:
			KEY_F:
				_toggle_lantern()
				_say("Lentera dipadamkan." if not lantern_on else "Cahaya lentera menyebar di sekeliling Maya.")
			KEY_H:
				is_hidden = not is_hidden
				_play_sfx("click")
				_say("Maya bersembunyi dalam gelap." if is_hidden else "Maya keluar dari persembunyian.")
			KEY_E:
				_interact()
			KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6, KEY_7:
				_music_note(int(event.keycode - KEY_0))
			KEY_Q:
				_rotate_lantern(-0.20)
			KEY_R:
				_rotate_lantern(0.20)
			KEY_ESCAPE:
				_open_pause()
			KEY_M:
				audio_enabled = not audio_enabled
				_save_preferences()
				_say("Audio aktif." if audio_enabled else "Audio dimatikan.")
	if event is InputEventScreenTouch:
		if event.pressed:
			if menu:
				_start_game()
			elif ending:
				_reset_game()
			elif intro_timer > 0.0:
				return
			else:
				var p: Vector2 = (event as InputEventScreenTouch).position
				var puzzle_number := _touch_number_at(p)
				if puzzle_number > 0:
					touch_number_index = puzzle_number
					touch_number_touch_index = event.index
					_music_note(puzzle_number)
				elif touch_ui and p.distance_to(TOUCH_ACTION_CENTERS["breath"]) < 48.0:
					if event.index not in touch_breath_indices:
						touch_breath_indices.append(event.index)
					touch_breath_active = true
				elif touch_ui and p.distance_to(TOUCH_PAUSE_CENTER) < 38.0:
					_open_pause()
				elif p.distance_to(TOUCH_ACTION_CENTERS["interact"]) < 48.0:
					_interact()
				elif p.distance_to(TOUCH_ACTION_CENTERS["lantern"]) < 48.0:
					_toggle_lantern()
				elif p.distance_to(TOUCH_ACTION_CENTERS["hide"]) < 48.0:
					is_hidden = not is_hidden
					_play_sfx("click")
				elif p.distance_to(TOUCH_ACTION_CENTERS["turn_left"]) < 42.0:
					_rotate_lantern(-0.30)
				elif p.distance_to(TOUCH_ACTION_CENTERS["turn_right"]) < 42.0:
					_rotate_lantern(0.30)
				elif touch_ui and p.x < 340.0 and p.y > 420.0 and (not touch_active or touch_move_index == event.index):
					touch_active = true
					touch_move_index = event.index
					touch_origin = p
					touch_vector = Vector2.ZERO
				else:
					_interact()
		else:
			if event.index == touch_move_index:
				touch_active = false
				touch_move_index = -1
				touch_vector = Vector2.ZERO
			if event.index == touch_number_touch_index:
				touch_number_index = 0
				touch_number_touch_index = -1
			if event.index in touch_breath_indices:
				touch_breath_indices.erase(event.index)
				touch_breath_active = not touch_breath_indices.is_empty()
	elif event is InputEventScreenDrag and touch_active and event.index == touch_move_index:
		touch_vector = (event.position - touch_origin).limit_length(TOUCH_JOYSTICK_TRAVEL) / TOUCH_JOYSTICK_TRAVEL
	elif event is InputEventMouseButton and event.pressed:
		if intro_timer > 0.0:
			return
		elif menu:
			_start_game()
		elif ending:
			_reset_game()
		elif event.button_index == MOUSE_BUTTON_LEFT:
			_interact()
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			_toggle_lantern()

func _toggle_lantern() -> void:
	lantern_on = not lantern_on
	_play_sfx("lantern_glow" if lantern_on else "click")

func _rotate_lantern(amount: float) -> void:
	lantern_angle = wrapf(lantern_angle + amount, -PI, PI)

func _start_game(start_level: int = 1) -> void:
	menu = false
	ending = false
	ui_state = "game"
	story_followup = ""
	level = clampi(start_level, 1, TOTAL_CAMPAIGN_EPISODES)
	if not season_completed:
		active_play_seconds = 0.0
		understanding_score = 0
	player = Vector2(245, 390) if level <= 3 else Vector2(145, 555)
	player_velocity = Vector2.ZERO
	player_dir = Vector2.RIGHT
	walk_cycle = 0.0
	shadow_pos = Vector2(1040, 350)
	shadow_velocity = Vector2.ZERO
	shadow_patrol_index = 0
	diary_found.clear()
	if chapter_select_launch and level == 2:
		diary_found = [1]
	elif chapter_select_launch and level == 3:
		diary_found = [1, 2, 3, 4, 5, 6, 7]
	npc_conversations.clear()
	npc_focus_id = ""
	npc_talking_id = ""
	npc_talk_timer = 0.0
	music_input.clear()
	attic_input.clear()
	campaign_clues.clear()
	campaign_input.clear()
	campaign_route_index = 0
	campaign_puzzle_solved = false
	campaign_choice = 0
	pending_episode_level = 0
	music_solved = false
	shadow_puzzle_solved = false
	level3_complete = false
	note_hint = false
	lantern_on = true
	lantern_angle = player_dir.angle()
	is_hidden = false
	shadow_alert = 0.0
	footsteps = 0.0
	touch_active = false
	touch_move_index = -1
	touch_breath_active = false
	touch_breath_indices.clear()
	touch_number_index = 0
	touch_number_touch_index = -1
	breathing = false
	breath_was_active = false
	touch_vector = Vector2.ZERO
	transition_fade = 0.0
	intro_timer = 0.0
	shadow_state = "PATROL"
	shadow_speed = 105.0
	search_timer = 0.0
	last_seen_pos = player
	_say(_controls_hint())
	_stop_music()
	if level == 1:
		_begin_story("opening", "game")
	else:
		_begin_story("episode_intro", "game")

func _play_opening() -> void:
	_play_sfx("step")
	await get_tree().create_timer(0.55).timeout
	_play_sfx("step")
	await get_tree().create_timer(0.5).timeout
	lantern_on = true
	lantern_angle = player_dir.angle()
	_play_sfx("click")

func _reset_game() -> void:
	_start_game()

func _begin_story(sequence: String, return_state: String, diary_index: int = -1) -> void:
	story_sequence = sequence
	story_return_state = return_state
	story_diary_index = diary_index
	if sequence == "diary":
		var page_index := clampi(diary_index - 1, 0, DIARY_TEXT.size() - 1)
		story_cards = [{
			"chapter": "HALAMAN %02d  •  POTONGAN INGATAN" % diary_index,
			"title": DIARY_SUMMARIES[page_index],
			"body": "%s\n\n%s" % [DIARY_TEXT[page_index], DIARY_DETAILS[page_index]],
			"visual": "diary",
			"duration": 9.0
		}]
	elif sequence in ["episode_intro", "episode_outro"]:
		var episode: Dictionary = STORY_CATALOG.episode_for_level(level)
		var season_number := int(episode.get("season_number", 1))
		var episode_number := int(episode.get("number", 1))
		var is_intro := sequence == "episode_intro"
		var story_text := str(episode.get("intro" if is_intro else "outro", episode.get("summary", "")))
		if not is_intro and str(episode.get("mechanic", "")) == "choice" and campaign_choice in range(1, 4):
			var outcomes: Array = episode.get("choice_outcomes", [])
			if outcomes.size() == 3:
				story_text = str(outcomes[campaign_choice - 1])
		story_cards = [{
			"chapter": "SEASON %02d • EPISODE %02d / %s" % [season_number, episode_number, str(episode.get("title", "" )).to_upper()],
			"title": str(episode.get("title", "")),
			"body": story_text,
			"visual": str(episode.get("environment", "memory")),
			"duration": 8.0
		}]
	elif sequence == "campaign_finale":
		story_cards = [{
			"chapter": "SEASON 03 • EPISODE 07 / RUMAH DI DALAM CAHAYA",
			"title": "Jalan pulang tetap terbuka",
			"body": "Maya menutup atlas dan melihat tiga jalur cahaya bertemu: rumah, pesisir, dan hutan. Ia belum mengetahui semua jawaban tentang malam ketika Raka hilang. Namun kini ia tahu: ia tidak sendirian, ia bukan penyebabnya, dan ia boleh pulang. Lentera di tangannya tetap hangat—bukan untuk menerangi semua jalan, melainkan untuk menerangi langkah berikutnya.",
			"visual": "dawn_chamber",
			"duration": 9.0
		}]
	else:
		story_cards = STORY_SEQUENCES[sequence].duplicate(true)
	story_index = 0
	story_elapsed = 0.0
	story_exit_started = false
	story_exit_elapsed = 0.0
	story_exit_skips_sequence = false
	ui_state = "story"
	menu = false
	if sequence == "campaign_finale":
		_play_track("intro", -11.0)
	if not restoring_save:
		_start_story_card_voice()
		_save_active_slot()

func _is_valid_story_sequence(sequence: String) -> bool:
	return sequence == "diary" or sequence in ["episode_intro", "episode_outro", "campaign_finale"] or STORY_SEQUENCES.has(sequence)

func _advance_story(skip_sequence: bool = false) -> void:
	if ui_state != "story":
		return
	story_exit_skips_sequence = story_exit_skips_sequence or skip_sequence
	if story_exit_started:
		return
	story_exit_started = true
	story_exit_elapsed = 0.0
	_stop_story_voice()

func _process_story(delta: float) -> void:
	if story_cards.is_empty() or story_index < 0 or story_index >= story_cards.size():
		return
	if story_exit_started:
		story_exit_elapsed += delta
		if story_exit_elapsed >= STORY_CHARACTER_EXIT_SECONDS:
			_finish_story_transition()
		return
	story_elapsed += delta
	if story_voice_active:
		if story_voice_uses_asset:
			if story_audio_player == null:
				push_error("AudioStreamPlayer narasi hilang saat cerita diputar.")
				_finish_story_asset_voice()
			elif not story_audio_player.playing:
				_finish_story_asset_voice()
			else:
				var body_length := str(story_cards[story_index].get("body", "")).length()
				var stream_length := maxf(story_audio_player.stream.get_length(), 0.1)
				var playback_progress := clampf(story_audio_player.get_playback_position() / stream_length, 0.0, 1.0)
				story_voice_visible_chars = clampi(floori(float(body_length) * playback_progress), 0, body_length)
				story_voice_reveal_position = float(story_voice_visible_chars)
		else:
			if DisplayServer.tts_is_speaking():
				_mark_story_voice_started()
				story_voice_idle_elapsed = 0.0
			elif not story_voice_started:
				story_voice_start_timeout += delta
				if story_voice_start_timeout >= STORY_VOICE_START_TIMEOUT:
					DisplayServer.tts_stop()
					story_voice_active = false
					story_voice_done = true
					story_voice_speaking = false
			else:
				story_voice_speaking = false
				story_voice_idle_elapsed += delta
				if story_voice_idle_elapsed >= 1.5:
					_on_story_voice_ended(story_voice_utterance_id)
		if story_voice_active and story_elapsed >= story_voice_watchdog:
			_stop_story_voice()
		elif story_voice_active and story_voice_started and not story_voice_uses_asset:
			var body_length := str(story_cards[story_index].get("body", "")).length()
			if story_voice_boundary_seen:
				story_voice_reveal_position = move_toward(
					story_voice_reveal_position,
					story_voice_reveal_target,
					story_voice_reveal_rate * delta
				)
			else:
				var elapsed_since_voice_start := maxf(0.0, story_elapsed - story_voice_started_at)
				story_voice_reveal_position = maxf(story_voice_reveal_position, elapsed_since_voice_start * story_voice_reveal_rate)
			story_voice_reveal_position = clampf(story_voice_reveal_position, 0.0, float(body_length))
			story_voice_visible_chars = clampi(floori(story_voice_reveal_position), 0, body_length)
	var duration := float(story_cards[story_index].get("duration", 7.0))
	var narration_finished := story_voice_started and story_voice_done and story_elapsed >= story_voice_finished_at + STORY_POST_NARRATION_PAUSE
	var fallback_finished := not story_voice_started and story_voice_done and story_elapsed >= duration
	if narration_finished or fallback_finished:
		_advance_story()

func _finish_story_asset_voice() -> void:
	story_voice_active = false
	story_voice_uses_asset = false
	story_voice_done = true
	story_voice_speaking = false
	story_voice_finished_at = story_elapsed
	if not story_cards.is_empty():
		story_voice_visible_chars = str(story_cards[story_index].get("body", "")).length()
		story_voice_reveal_position = float(story_voice_visible_chars)
		story_voice_reveal_target = story_voice_reveal_position

func _finish_story_transition() -> void:
	var skip_sequence := story_exit_skips_sequence
	story_exit_started = false
	story_exit_elapsed = 0.0
	story_exit_skips_sequence = false
	if not skip_sequence and story_index + 1 < story_cards.size():
		story_index += 1
		story_elapsed = 0.0
		_start_story_card_voice()
		_play_sfx("ui_move")
		_save_active_slot()
		return
	if not story_followup.is_empty():
		var next_sequence := story_followup
		story_followup = ""
		_begin_story(next_sequence, story_return_state)
		return
	if story_sequence == "episode_outro" and pending_episode_level > 0:
		var next_level := pending_episode_level
		pending_episode_level = 0
		_enter_campaign_episode(next_level)
		return
	ui_state = "season_complete" if story_return_state == "ending" else story_return_state
	story_elapsed = 0.0
	story_voice_active = false
	story_voice_speaking = false
	if story_return_state == "ending":
		ending = true
		season_completed = true
		understanding_score = _calculate_understanding_score()
		var finished_season := STORY_CATALOG.season_index_for_level(level)
		season_browser_index = mini(finished_season + 1, STORY_CATALOG.SEASONS.size() - 1)
		episode_browser_index = 0 if finished_season < STORY_CATALOG.SEASONS.size() - 1 else 6
		menu = false
	elif story_return_state == "game":
		ending = false
		menu = false
		if story_sequence == "opening":
			_play_opening()
			_say(_controls_hint())
		elif story_sequence == "episode_intro":
			_play_sfx("game_start")
	_save_active_slot()

func _enter_campaign_episode(next_level: int) -> void:
	level = clampi(next_level, 1, TOTAL_CAMPAIGN_EPISODES)
	player = Vector2(145, 555)
	player_velocity = Vector2.ZERO
	player_dir = Vector2.RIGHT
	lantern_on = true
	lantern_angle = 0.0
	shadow_pos = Vector2(1040, 350)
	shadow_velocity = Vector2.ZERO
	shadow_alert = 0.0
	shadow_state = "PATROL"
	search_timer = 0.0
	shadow_speed = 90.0
	shadow_patrol_index = 0
	last_seen_pos = player
	campaign_clues.clear()
	campaign_input.clear()
	campaign_route_index = 0
	campaign_puzzle_solved = false
	campaign_choice = 0
	music_input.clear()
	attic_input.clear()
	music_solved = false
	shadow_puzzle_solved = false
	level3_complete = false
	note_hint = false
	is_hidden = false
	npc_focus_id = ""
	npc_talking_id = ""
	npc_talk_timer = 0.0
	season_completed = false
	transition_fade = 1.0
	story_followup = ""
	ui_state = "game"
	menu = false
	ending = false
	_play_sfx("door")
	_begin_story("episode_intro", "game")

func _complete_campaign_episode() -> void:
	var season_index := STORY_CATALOG.season_index_for_level(level)
	var episode_number := STORY_CATALOG.episode_number_for_level(level)
	_mark_episode_completed(level)
	story_followup = ""
	pending_episode_level = 0
	if episode_number == 7:
		season_completed = true
		if season_index + 1 not in completed_seasons:
			completed_seasons.append(season_index + 1)
		if level == TOTAL_CAMPAIGN_EPISODES:
			story_followup = "campaign_finale"
			_begin_story("episode_outro", "ending")
		else:
			_begin_story("episode_outro", "ending")
	else:
		pending_episode_level = level + 1
		_begin_story("episode_outro", "game")

func _mark_episode_completed(global_level: int) -> void:
	if global_level < 1 or global_level > TOTAL_CAMPAIGN_EPISODES:
		return
	if global_level not in completed_episode_levels:
		completed_episode_levels.append(global_level)

func _is_episode_completed(global_level: int) -> bool:
	return global_level in completed_episode_levels

func _episode_status_label(global_level: int) -> String:
	return "SELESAI" if _is_episode_completed(global_level) else "MAINKAN"

func _say(text: String) -> void:
	message = text
	message_timer = 3.5

func _lantern_points_at(target: Vector2, minimum_alignment: float = 0.64) -> bool:
	var to_target := target - player
	if to_target.length_squared() < 0.001:
		return true
	var lantern_direction := Vector2.RIGHT.rotated(lantern_angle)
	return lantern_direction.dot(to_target.normalized()) >= minimum_alignment

func _controls_hint() -> String:
	if level >= 4:
		var episode: Dictionary = STORY_CATALOG.episode_for_level(level)
		var mechanic := str(episode.get("mechanic", "sequence"))
		var puzzle_hint := "1–3 POLA" if mechanic == "sequence" else "1–3 PILIH" if mechanic == "choice" else "1 SAAT KILAU" if mechanic == "timing" else "E IKUTI JALUR" if mechanic == "route" else "E ANTARKAN BENDA" if mechanic == "delivery" else "E ARAHKAN LENTERA"
		return ("JOYSTICK GERAK  •  L: LENTERA  •  Q/R: PUTAR  •  E PERIKSA  •  %s" % puzzle_hint) if touch_ui else ("WASD / PANAH GERAK    E PERIKSA    %s    F LENTERA    Q / R PUTAR" % puzzle_hint)
	if touch_ui:
		var mobile_hint := "JOYSTICK: GERAK    L: LENTERA    Q/R: PUTAR    H: SEMBUNYI    E: AKSI    B: NAPAS"
		if level == 1:
			mobile_hint += "    •    NADA 1–3"
		elif level == 2:
			mobile_hint += "    •    PUTAR LENTERA"
		elif level == 3:
			mobile_hint += "    •    INGATAN 1–7"
		return mobile_hint
	var desktop_hint := "WASD / PANAH GERAK    F LENTERA    H SEMBUNYI    E INTERAKSI    SPACE NAPAS    M AUDIO"
	if level == 1:
		desktop_hint += "    1-3 NADA"
	elif level == 2:
		desktop_hint += "    Q / R PUTAR LENTERA"
	elif level == 3:
		desktop_hint += "    1-7 URUTAN INGATAN"
	return desktop_hint

func _update_player(delta: float) -> void:
	var move_input := Vector2.ZERO
	move_input.x = int(Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT)) - int(Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT))
	move_input.y = int(Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)) - int(Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP))
	if touch_active:
		move_input = touch_vector
	if move_input.length_squared() > 1.0:
		move_input = move_input.normalized()
	var target_velocity := move_input * PLAYER_SPEED
	var movement_response := 820.0 if move_input.length_squared() > 0.01 else 980.0
	player_velocity = player_velocity.move_toward(target_velocity, movement_response * delta)
	if player_velocity.length_squared() < 16.0 and move_input.length_squared() == 0.0:
		player_velocity = Vector2.ZERO
	moving = player_velocity.length() > 10.0
	breathing = (Input.is_key_pressed(KEY_SPACE) or touch_breath_active) and not moving
	if breathing:
		shadow_alert = maxf(0.0, shadow_alert - delta * 0.55)
		if not breath_was_active:
			_play_sfx("breath")
	breath_was_active = breathing
	if moving:
		player_dir = player_velocity.normalized()
		lantern_angle = player_dir.angle()
		is_hidden = false
		player += player_velocity * delta
		walk_cycle += delta * lerpf(5.0, 11.5, clampf(player_velocity.length() / PLAYER_SPEED, 0.0, 1.0))
		footsteps += delta * clampf(player_velocity.length() / PLAYER_SPEED, 0.0, 1.0)
		if footsteps > 0.48:
			footsteps = fposmod(footsteps, 0.48)
			var step_noise := 0.055 if gentle_mode else 0.10
			shadow_alert = minf(1.0, shadow_alert + (step_noise if lantern_on else step_noise * 0.65))
			if not is_hidden:
				_play_sfx("step")
	else:
		shadow_alert = maxf(0.0, shadow_alert - delta * (0.55 if breathing else 0.13))
	var old_position := player
	player.x = clampf(player.x, 85.0, 1195.0)
	player.y = clampf(player.y, 145.0, 590.0)
	if not is_equal_approx(old_position.x, player.x):
		player_velocity.x = 0.0
	if not is_equal_approx(old_position.y, player.y):
		player_velocity.y = 0.0

func _update_shadow(delta: float) -> void:
	if level > 3:
		return
	if level == 1:
		var distant_target := Vector2(1080.0 + sin(time * 0.31) * 26.0, 335.0 + cos(time * 0.43) * 12.0)
		shadow_pos = shadow_pos.lerp(distant_target, 1.0 - exp(-delta * 0.48))
		return
	var distance := shadow_pos.distance_to(player)
	var light_pressure := 0.30 if gentle_mode else 0.46
	var sound_pressure := 0.52 if gentle_mode else 0.72
	var detect := (1.0 if lantern_on else 0.0) * light_pressure + shadow_alert * sound_pressure
	if is_hidden:
		detect *= (0.12 if gentle_mode else 0.16)
	if breathing:
		detect *= 0.42
	var chase_range := 285.0 if gentle_mode else 330.0
	var alert_range := 440.0 if gentle_mode else 520.0
	var chase_threshold := 0.40 if gentle_mode else 0.35
	var alert_threshold := 0.22 if gentle_mode else 0.18
	if distance < chase_range and detect > chase_threshold:
		shadow_state = "CHASE"
		last_seen_pos = player
		search_timer = 2.8
	elif distance < alert_range and detect > alert_threshold:
		shadow_state = "ALERT"
		last_seen_pos = player
		search_timer = 2.8
	elif shadow_state in ["CHASE", "ALERT"]:
		shadow_state = "SEARCH"
		search_timer = 2.8
	elif shadow_state == "SEARCH":
		search_timer -= delta
		if search_timer <= 0.0:
			shadow_state = "PATROL"
	else:
		shadow_state = "PATROL"
	var patrol_points: Array = STORY_CATALOG.SHADOW_PATROL_POINTS[level]
	var target := Vector2(1000, 340)
	var state_speed := 0.0
	match shadow_state:
		"CHASE":
			target = player
			state_speed = 0.88 if gentle_mode else 1.25
		"ALERT":
			target = last_seen_pos
			state_speed = 0.48 if gentle_mode else 0.7
		"SEARCH":
			var scan_angle := time * 1.25 + float(shadow_patrol_index) * 0.8
			target = last_seen_pos + Vector2(cos(scan_angle) * 54.0, sin(scan_angle * 0.72) * 34.0)
			state_speed = 0.24 if gentle_mode else 0.35
		_:
			if patrol_points.size() > 0:
				var patrol_target: Vector2 = patrol_points[shadow_patrol_index % patrol_points.size()]
				if shadow_pos.distance_to(patrol_target) < 32.0:
					shadow_patrol_index = (shadow_patrol_index + 1) % patrol_points.size()
				target = patrol_points[shadow_patrol_index % patrol_points.size()]
			state_speed = 0.32 if gentle_mode else 0.48
	var speed := shadow_speed * state_speed
	var desired_velocity := (target - shadow_pos).normalized() * speed
	shadow_velocity = shadow_velocity.move_toward(desired_velocity, maxf(120.0, speed * 3.8) * delta)
	shadow_pos += shadow_velocity * delta
	if shadow_state == "CHASE" and distance < 38:
		shadow_alert = 0.0
		if gentle_mode:
			shadow_state = "SEARCH"
			search_timer = 3.5
			shadow_pos = player + Vector2(150, 90)
			shadow_velocity = Vector2.ZERO
			_play_sfx("breath")
			_say("Cahaya memberi Maya waktu. Kamu aman sejenak; tarik napas perlahan.")
		else:
			player = Vector2(245, 390)
			player_velocity = Vector2.ZERO
			shadow_pos = Vector2(1040, 350)
			shadow_velocity = Vector2.ZERO
			_say("Maya kembali ke tempat terang. Ia masih bisa mencoba lagi.")

func _update_npc_focus() -> void:
	var nearest_id := ""
	var nearest_distance := 112.0
	for echo in STORY_CATALOG.echoes_for_campaign_level(level, diary_found.size()):
		var echo_position: Vector2 = echo["position"]
		var distance_to_echo := player.distance_to(echo_position)
		if distance_to_echo < nearest_distance:
			nearest_distance = distance_to_echo
			nearest_id = str(echo["id"])
	npc_focus_id = nearest_id

func _try_interact_with_echo() -> bool:
	if npc_focus_id.is_empty():
		return false
	for echo in STORY_CATALOG.echoes_for_campaign_level(level, diary_found.size()):
		if str(echo["id"]) != npc_focus_id:
			continue
		var lines: Array = echo["lines"]
		if lines.is_empty():
			return false
		var line_index := mini(int(npc_conversations.get(npc_focus_id, 0)), lines.size() - 1)
		npc_conversations[npc_focus_id] = int(npc_conversations.get(npc_focus_id, 0)) + 1
		npc_talking_id = npc_focus_id
		npc_talk_timer = 2.6
		_say("%s: %s" % [str(echo["name"]), str(lines[line_index])])
		message_timer = 6.0
		_play_sfx("memory_reveal")
		_save_active_slot()
		return true
	return false

func _interact() -> void:
	if level >= 4:
		_interact_campaign_episode()
		return
	if _try_interact_with_echo():
		return
	if level == 1:
		if player.distance_to(Vector2(640, 350)) < 145:
			if lantern_on:
				_say("Kotak musik: dengarkan polanya, lalu ulangi dengan tombol 1, 2, 3.")
				note_hint = true
				_play_music_hint()
			else:
				_say("Nyalakan lentera untuk membaca ukiran pola pada kotak musik.")
		elif player.distance_to(Vector2(1060, 250)) < 130 and music_solved and 1 in diary_found:
			_mark_episode_completed(1)
			level = 2
			player = Vector2(135, 360)
			player_velocity = Vector2.ZERO
			player_dir = Vector2.RIGHT
			lantern_on = true
			lantern_angle = 0.0
			walk_cycle = 0.0
			transition_fade = 1.0
			shadow_pos = Vector2(1080, 330)
			shadow_velocity = Vector2.ZERO
			shadow_patrol_index = 0
			shadow_alert = 0.0
			shadow_state = "PATROL"
			last_seen_pos = player
			search_timer = 0.0
			npc_focus_id = ""
			npc_focus_blend = 0.0
			npc_talking_id = ""
			npc_talk_timer = 0.0
			_play_sfx("door")
			_play_sfx("whisper")
			_say("Pintu loteng terbuka. Lorong ingatan menunggumu...")
			_begin_story("chapter_two", "game")
		elif player.distance_to(Vector2(1060, 250)) < 130 and music_solved:
			_say("Ambil halaman diari di dekat peti sebelum melewati pintu.")
		elif player.distance_to(Vector2(370, 520)) < 95 and music_solved:
			_collect_diary(1)
		else:
			_say("Tidak ada yang bisa dijangkau. Dekati kotak musik atau pintu loteng.")
	elif level == 2:
		if player.distance_to(LEVEL2_DIARY_POSITIONS[0]) < 100:
			_collect_diary(2)
		elif player.distance_to(LEVEL2_DIARY_POSITIONS[1]) < 100:
			_collect_diary(3)
		elif player.distance_to(LEVEL2_DIARY_POSITIONS[2]) < 100:
			_collect_diary(4)
		elif player.distance_to(LEVEL2_DIARY_POSITIONS[3]) < 100:
			_collect_diary(5)
		elif player.distance_to(LEVEL2_DIARY_POSITIONS[4]) < 100:
			_collect_diary(6)
		elif player.distance_to(LEVEL2_DIARY_POSITIONS[5]) < 100:
			if shadow_puzzle_solved:
				_collect_diary(7)
			else:
				_say("Cahaya harus menyatukan bayangan sebelum halaman ini terbuka.")
		elif player.distance_to(Vector2(760, 360)) < 115:
			if lantern_on and _lantern_points_at(Vector2(940,355), 0.70):
				shadow_puzzle_solved = true
				_play_sfx("lantern_glow")
				_say("Bayangan menyatu menjadi jalan. Halaman terakhir kini terlihat.")
				_save_active_slot()
			else:
				_say("Berdirilah di tanda lantai, nyalakan lentera, lalu putar cahayanya ke pantulan. Q / R memutar lentera.")
		if shadow_puzzle_solved and diary_found.size() >= 7:
			_mark_episode_completed(2)
			level = 3
			player = Vector2(640, 490)
			player_velocity = Vector2.ZERO
			player_dir = Vector2.RIGHT
			lantern_on = true
			lantern_angle = 0.0
			walk_cycle = 0.0
			transition_fade = 1.0
			shadow_pos = Vector2(640, 180)
			shadow_speed = 90.0
			shadow_velocity = Vector2.ZERO
			shadow_patrol_index = 0
			shadow_alert = 0.0
			last_seen_pos = player
			search_timer = 0.0
			npc_focus_id = ""
			npc_focus_blend = 0.0
			npc_talking_id = ""
			npc_talk_timer = 0.0
			_play_sfx("door")
			_say("Semua ingatan terkumpul. Saatnya menghadapi kebenaran di loteng.")
			if ui_state == "story" and story_sequence == "diary":
				story_followup = "chapter_three"
			else:
				_begin_story("chapter_three", "game")
	elif level == 3:
		if player.distance_to(Vector2(640, 345)) < 190:
			_say("Susun halaman sesuai urutan ingatan. Tekan angka 1 sampai 7.")
			note_hint = true

func _collect_diary(n: int) -> void:
	if n in diary_found:
		_say("Halaman ini sudah tersimpan di diari.")
		return
	if not lantern_on:
		_say("Nyalakan lentera untuk menemukan tulisan pada halaman ini.")
		return
	if level == 2 and n == 7 and not shadow_puzzle_solved:
		_say("Sebuah bayangan menutupi halaman terakhir. Selesaikan teka-teki cahaya.")
		return
	diary_found.append(n)
	collect_flash = 0.8
	_play_sfx("memory_reveal")
	_say("Halaman diari %d ditemukan: %s" % [n, DIARY_TEXT[n-1]])
	_begin_story("diary", "game", n)

func _interact_campaign_episode() -> void:
	if _try_interact_with_echo():
		return
	var episode: Dictionary = STORY_CATALOG.episode_for_level(level)
	var clues: Array = episode.get("clues", [])
	for clue_index in range(clues.size()):
		if player.distance_to(CAMPAIGN_CLUE_POSITIONS[clue_index]) > 88.0:
			continue
		if not lantern_on:
			_say("Nyalakan lentera untuk menyingkap petunjuk di tempat ini.")
			return
		if clue_index in campaign_clues:
			_say("Potongan ini sudah tersimpan: %s." % str(clues[clue_index]))
		else:
			campaign_clues.append(clue_index)
			collect_flash = 0.8
			_play_sfx("memory_reveal")
			_say("Ditemukan: %s.  %d / %d" % [str(clues[clue_index]), campaign_clues.size(), clues.size()])
			if campaign_clues.size() == clues.size():
				message += " Kini petunjuknya lengkap."
		_save_active_slot()
		return
	var mechanic := str(episode.get("mechanic", "sequence"))
	if mechanic == "route":
		for route_index in range(CAMPAIGN_ROUTE_POSITIONS.size()):
			if player.distance_to(CAMPAIGN_ROUTE_POSITIONS[route_index]) > 72.0:
				continue
			if not lantern_on:
				_say("Nyalakan lentera agar penanda jalur terlihat.")
				return
			if campaign_clues.size() < clues.size():
				_say("Cari semua penanda cerita sebelum mengikuti jalurnya.")
				return
			var pattern: Array = episode.get("pattern", [1, 2, 3])
			if campaign_route_index < pattern.size() and route_index + 1 == int(pattern[campaign_route_index]):
				campaign_route_index += 1
				_play_sfx("pickup")
				if campaign_route_index >= pattern.size():
					campaign_puzzle_solved = true
					_say("Jalurnya tersambung. Pintu keluar sekarang menyala.")
				else:
					_say("Penanda %d dari %d tersambung." % [campaign_route_index, pattern.size()])
			else:
				campaign_route_index = 0
				_say("Jalur terputus. Periksa kembali petunjuk dan mulai dari penanda awal.")
			_save_active_slot()
			return
	if player.distance_to(CAMPAIGN_PUZZLE_ANCHOR) < 112.0:
		if campaign_clues.size() < clues.size():
			_say("Petunjuk terkumpul %d / %d. Cari penanda di lokasi ini dahulu." % [campaign_clues.size(), clues.size()])
			return
		if not lantern_on:
			_say("Nyalakan lentera untuk membaca dan menyelesaikan teka-teki lokasi.")
			return
		match mechanic:
			"align":
				var target := Vector2(1015, 245)
				if _lantern_points_at(target, 0.64):
					campaign_puzzle_solved = true
					_play_sfx("lantern_glow")
					_say("Pantulan menyatu. Jalan keluar terlihat sekarang.")
				else:
					_say("Berdiri pada tanda, nyalakan lentera, lalu putar cahaya lembutnya ke kilau. Q / R memutar lentera.")
			"delivery":
				campaign_puzzle_solved = true
				_play_sfx("ui_confirm")
				_say("Semua benda sampai di tempatnya. Pintu keluar kini terbuka.")
			"sequence":
				_say(str(episode.get("puzzle_hint", "Masukkan pola dengan tombol 1–3.")))
				campaign_input.clear()
			"choice":
				_say(str(episode.get("puzzle_hint", "Pilih 1, 2, atau 3.")))
			"timing":
				_say(str(episode.get("puzzle_hint", "Tekan 1 saat cahaya berada di tanda.")))
		_save_active_slot()
		return
	if player.distance_to(CAMPAIGN_EXIT) < 112.0:
		if campaign_clues.size() < clues.size():
			_say("Masih ada potongan cerita. Cari semuanya sebelum melanjutkan.")
		elif not campaign_puzzle_solved:
			_say("Jalan keluar belum terbuka. Selesaikan mekanik lokasi terlebih dahulu.")
		else:
			_complete_campaign_episode()
		return
	_say("Jelajahi lokasi, dekati benda bercahaya, lalu tekan E untuk memeriksa.")

func _campaign_puzzle_note(value: int) -> void:
	if campaign_puzzle_solved:
		return
	if not lantern_on:
		_say("Nyalakan lentera untuk membaca pola pada penanda.")
		return
	if player.distance_to(CAMPAIGN_PUZZLE_ANCHOR) > 125.0:
		_say("Dekati penanda puzzle bercahaya sebelum memasukkan pola.")
		return
	var episode: Dictionary = STORY_CATALOG.episode_for_level(level)
	var clues: Array = episode.get("clues", [])
	if campaign_clues.size() < clues.size():
		_say("Kumpulkan semua %d petunjuk terlebih dahulu." % clues.size())
		return
	var mechanic := str(episode.get("mechanic", "sequence"))
	var pattern: Array = episode.get("pattern", [1, 2, 3])
	match mechanic:
		"sequence":
			campaign_input.append(value)
			var expected_index := campaign_input.size() - 1
			if expected_index >= pattern.size() or value != int(pattern[expected_index]):
				campaign_input.clear()
				_say("Urutannya belum cocok. Baca petunjuk lagi dan mulai dari angka pertama.")
			elif campaign_input.size() >= pattern.size():
				campaign_puzzle_solved = true
				campaign_input.clear()
				_play_sfx("memory_reveal")
				_say("Pola tersambung. Jalan keluar kini terbuka.")
			else:
				_say("Pola %d / %d." % [campaign_input.size(), pattern.size()])
		"choice":
			if value in pattern:
				campaign_choice = value
				campaign_puzzle_solved = true
				_play_sfx("memory_reveal")
				_say("Pilihanmu tersimpan. Cerita berikutnya mengikuti yang kamu bawa.")
			else:
				_say("Pilih salah satu dari tiga kenangan yang kamu temukan.")
		"timing":
			var phase := fposmod(time, 2.0)
			if value == int(pattern[0]) and phase < 0.82:
				campaign_puzzle_solved = true
				_play_sfx("lantern_glow")
				_say("Irama pasang tertangkap. Jalan keluar terbuka.")
			else:
				_say("Belum tepat. Tunggu kilau melewati penanda lalu tekan angka yang ditunjukkan.")
	_save_active_slot()

func _music_note(n: int) -> void:
	_play_note(n)
	if level >= 4:
		_campaign_puzzle_note(n)
		return
	if not lantern_on and ((level == 1 and note_hint and not music_solved) or level == 3):
		_say("Nyalakan lentera agar pola ingatan terlihat.")
		return
	if level == 1 and note_hint and not music_solved:
		music_input.append(n)
		if music_input.size() >= MUSIC_PATTERN.size():
			if music_input == MUSIC_PATTERN:
				music_solved = true
				_play_sfx("memory_reveal")
				_say("Melodi tepat. Kunci loteng berderit terbuka. Ambil halaman diari!")
			else:
				_say("Nada itu keliru. Dengarkan kembali: 1 – 3 – 2 – 1.")
			music_input.clear()
	elif level == 3 and player.distance_to(Vector2(640, 345)) < 190:
		if attic_input.size() < 7 and n == DIARY_ORDER[attic_input.size()]:
			attic_input.append(n)
			shadow_speed = max(32.0, shadow_speed - 10.0)
			_play_sfx("pickup")
			_say("Ingatan %d diterima. Bayangan melemah..." % n)
			if attic_input.size() == 7:
				level3_complete = true
				_complete_campaign_episode()
		else:
			attic_input.clear()
			_say("Urutannya belum tepat. Coba mulai lagi dari halaman pertama.")
	elif level == 3:
		_say("Dekati meja ingatan untuk menyusun halaman.")
	if ui_state != "story":
		_save_active_slot()

func _draw() -> void:
	var quit_return_uses_title := ui_state == "quit_confirm" and (quit_return_state in ["boot", "loading", "menu", "slots", "delete_confirm", "seasons", "season_complete"] or (quit_return_state in ["settings", "about"] and settings_return_state == "menu"))
	var title_backdrop := quit_return_uses_title or ui_state in ["boot", "loading", "menu", "slots", "delete_confirm", "seasons", "season_complete"] or (ui_state in ["settings", "about"] and settings_return_state == "menu")
	var supports_textures := DisplayServer.get_name() != "headless"
	if title_backdrop and supports_textures and TITLE_BACKDROP != null:
		var drift := Vector2(sin(time * 0.11) * 3.0, cos(time * 0.09) * 2.0)
		draw_texture_rect(TITLE_BACKDROP, Rect2(drift - Vector2(4, 4), SCREEN + Vector2(8, 8)), false)
	else:
		_draw_world()
	if ui_state == "boot":
		_draw_boot()
		return
	if ui_state == "loading":
		_draw_loading()
		return
	if ui_state == "menu":
		_draw_menu()
		return
	if ui_state == "quit_confirm":
		_draw_quit_return_state()
		_draw_quit_confirmation()
		return
	if ui_state == "seasons":
		_draw_season_browser(false)
		return
	if ui_state == "slots":
		_draw_save_slots()
		return
	if ui_state == "delete_confirm":
		_draw_save_slots()
		_draw_delete_confirmation()
		return
	if ui_state == "settings":
		_draw_settings()
		return
	if ui_state == "about":
		_draw_about()
		return
	if ui_state == "story":
		_draw_story()
		return
	if ui_state == "pause":
		_draw_pause()
		return
	if ui_state == "season_complete":
		_draw_season_browser(true)
		return
	if ui_state == "ending" or ending:
		_draw_ending()
		return
	_draw_gameplay()

func _draw_quit_return_state() -> void:
	match quit_return_state:
		"boot": _draw_boot()
		"loading": _draw_loading()
		"menu": _draw_menu()
		"seasons": _draw_season_browser(false)
		"season_complete": _draw_season_browser(true)
		"slots": _draw_save_slots()
		"delete_confirm":
			_draw_save_slots()
			_draw_delete_confirmation()
		"settings": _draw_settings()
		"about": _draw_about()
		"story": _draw_story()
		"pause": _draw_pause()
		"ending": _draw_ending()
		"game": _draw_gameplay()
		_:
			_draw_menu()

func _draw_gameplay() -> void:
	if intro_timer > 0.0:
		_draw_intro()
		return
	_draw_lantern_glow()
	if level <= 3:
		_draw_shadow()
	_draw_echo_npcs()
	_draw_player()
	_draw_particles()
	_draw_hud()
	if transition_fade > 0.0:
		draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.008,0.006,0.012,transition_fade))

func _ui_reveal() -> float:
	var amount := clampf(ui_state_age / 0.48, 0.0, 1.0)
	return amount * amount * (3.0 - 2.0 * amount)

func _draw_rounded_panel(rect: Rect2, fill: Color, outline: Color, radius: float = 12.0) -> void:
	var r := minf(radius, minf(rect.size.x, rect.size.y) * 0.5)
	var points := PackedVector2Array()
	for corner in range(4):
		var center: Vector2
		var start_angle: float
		match corner:
			0:
				center = Vector2(rect.end.x - r, rect.position.y + r)
				start_angle = -PI * 0.5
			1:
				center = rect.end - Vector2(r, r)
				start_angle = 0.0
			2:
				center = Vector2(rect.position.x + r, rect.end.y - r)
				start_angle = PI * 0.5
			_:
				center = rect.position + Vector2(r, r)
				start_angle = PI
		for step in range(7):
			var angle := start_angle + (PI * 0.5) * float(step) / 6.0
			points.append(center + Vector2(cos(angle), sin(angle)) * r)
	draw_colored_polygon(points, fill)
	points.append(points[0])
	draw_polyline(points, outline, 1.0, true)

func _draw_intro() -> void:
	var reveal := 1.0 - intro_timer / 2.8
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.012,0.009,0.017,0.88 - reveal * 0.28))
	_draw_lantern_glow()
	_draw_player()
	var alpha := clampf(1.0 - absf(reveal - 0.45) * 2.0, 0.0, 1.0)
	draw_string(ThemeDB.fallback_font, Vector2(0,305), "RUMAH ITU MENGENALI LANGKAHNYA", HORIZONTAL_ALIGNMENT_CENTER, 1280, 18, Color(0.85,0.76,0.62,alpha))
	draw_string(ThemeDB.fallback_font, Vector2(0,338), "Maya kembali untuk mengenang Raka, bukan menghukum dirinya sendiri.", HORIZONTAL_ALIGNMENT_CENTER, 1280, 14, Color(0.62,0.57,0.52,alpha))

func _draw_story() -> void:
	var card: Dictionary = story_cards[story_index]
	var reveal := clampf(story_elapsed / 0.65, 0.0, 1.0)
	reveal = reveal * reveal * (3.0 - 2.0 * reveal)
	var visual: String = card.get("visual", "memory")
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.008,0.007,0.012,0.83))
	for i in range(12):
		var radius := 125.0 + i * 36.0 + sin(time * 0.55 + i * 0.35) * 5.0
		draw_arc(Vector2(318,352), radius, 0.1 + i * 0.11, TAU - 0.1 - i * 0.11, 72, Color(0.83,0.65,0.41,0.018), 1.0)
	_draw_rounded_panel(Rect2(54,34,1172,652), Color(0.022,0.019,0.029,0.96), Color(0.79,0.62,0.40,0.42 * reveal), 22)
	draw_rect(Rect2(54,34,1172,7), Color(0.80,0.61,0.37,0.78 * reveal))
	draw_string(ThemeDB.fallback_font, Vector2(102,94), str(card.get("chapter", "")), HORIZONTAL_ALIGNMENT_LEFT, 680, 11, Color(0.80,0.66,0.47,reveal))
	draw_line(Vector2(102,111), Vector2(1178,111), Color(0.74,0.58,0.38,0.25 * reveal), 1)

	var art := Rect2(92,138,430,422)
	_draw_rounded_panel(art, Color(0.038,0.034,0.044,0.98), Color(0.77,0.61,0.40,0.38 * reveal), 16)
	draw_rect(Rect2(art.position + Vector2(10,10), art.size - Vector2(20,20)), Color(0.08,0.075,0.085))
	draw_rect(Rect2(art.position + Vector2(10,10), Vector2(art.size.x - 20,art.size.y * 0.63)), Color(0.10,0.12,0.17))
	var moon := Vector2(art.position.x + 322.0 + sin(time * 0.15) * 4.0, art.position.y + 105.0)
	draw_circle(moon, 54.0 + sin(time * 0.8) * 2.0, Color(0.82,0.72,0.57,0.045))
	draw_circle(moon, 25.0, Color(0.88,0.79,0.64,0.72))
	draw_rect(Rect2(art.position.x + 10,art.position.y + 265,art.size.x - 20,art.size.y - 275), Color(0.15,0.12,0.11))
	for plank in range(7):
		var plank_y := art.position.y + 274.0 + plank * 38.0
		draw_line(Vector2(art.position.x + 18,plank_y), Vector2(art.end.x - 18,plank_y), Color(0.38,0.28,0.21,0.27), 1)
	for drop in range(26):
		var rain_x := art.position.x + 25.0 + fposmod(float(drop * 71) + time * (46.0 + float(drop % 4) * 12.0), art.size.x - 50.0)
		var rain_y := art.position.y + 24.0 + fposmod(float(drop * 53) + time * 67.0, art.size.y - 100.0)
		draw_line(Vector2(rain_x,rain_y), Vector2(rain_x - 5.0,rain_y + 14.0), Color(0.67,0.73,0.82,0.19), 1)
	var glow_center := Vector2(art.position.x + 264.0,art.position.y + 286.0)
	for glow in range(5):
		draw_circle(glow_center, 22.0 + glow * 20.0 + sin(time * 2.0) * 3.0, Color(0.94,0.67,0.36,0.045 - glow * 0.006))
	if story_sequence == "campaign_finale":
		var sky := Rect2(art.position + Vector2(10,10), Vector2(art.size.x - 20, art.size.y - 20))
		draw_rect(sky, Color("#302941"))
		var sun_center := Vector2(art.position.x + art.size.x * 0.52, art.position.y + 211.0)
		for ray in range(18):
			var angle := TAU * float(ray) / 18.0 + time * 0.012
			var inner_left := sun_center + Vector2.RIGHT.rotated(angle - 0.045) * 46.0
			var inner_right := sun_center + Vector2.RIGHT.rotated(angle + 0.045) * 46.0
			var outer_left := sun_center + Vector2.RIGHT.rotated(angle - 0.13) * 220.0
			var outer_right := sun_center + Vector2.RIGHT.rotated(angle + 0.13) * 220.0
			draw_colored_polygon(PackedVector2Array([inner_left, outer_left, outer_right, inner_right]), Color(1.0,0.72,0.44,0.035 * reveal))
		for halo in range(6, 0, -1):
			draw_circle(sun_center, 27.0 + halo * 13.0, Color(1.0,0.68,0.40,0.025 * reveal))
		draw_circle(sun_center, 35.0 + sin(time * 0.7) * 1.5, Color("#f4c995") * Color(1,1,1,reveal))
		draw_rect(Rect2(sky.position.x, art.position.y + 275, sky.size.x, 138), Color("#493b47"))
		var far_horizon := PackedVector2Array([Vector2(sky.position.x,art.position.y+278),Vector2(art.position.x+68,art.position.y+247),Vector2(art.position.x+137,art.position.y+279),Vector2(art.position.x+220,art.position.y+250),Vector2(art.position.x+306,art.position.y+278),Vector2(art.end.x-10,art.position.y+244),Vector2(sky.end.x,art.position.y+286),Vector2(sky.end.x,art.position.y+341),Vector2(sky.position.x,art.position.y+341)])
		draw_colored_polygon(far_horizon, Color("#71605d"))
		var near_horizon := PackedVector2Array([Vector2(sky.position.x,art.position.y+319),Vector2(art.position.x+90,art.position.y+291),Vector2(art.position.x+166,art.position.y+319),Vector2(art.position.x+270,art.position.y+289),Vector2(sky.end.x,art.position.y+321),sky.end,Vector2(sky.position.x,sky.end.y)])
		draw_colored_polygon(near_horizon, Color("#332e3a"))
		for route in range(3):
			var start_x := art.position.x + 70.0 + float(route) * 145.0
			var route_points := PackedVector2Array([Vector2(start_x,art.end.y-40),Vector2(start_x+18,art.position.y+361),sun_center+Vector2(-12.0+route*12.0,105),sun_center+Vector2(12.0+route*12.0,105),Vector2(start_x+42,art.position.y+365),Vector2(start_x+42,art.end.y-40)])
			draw_colored_polygon(route_points, Color(1.0,0.74,0.44,0.12 * reveal))
		var maya_center := Vector2(art.position.x + art.size.x * 0.52, art.end.y - 53.0)
		draw_ellipse_shadow(maya_center + Vector2(0,30), 31, 7, 0.42)
		draw_colored_polygon(PackedVector2Array([maya_center+Vector2(-17,25),maya_center+Vector2(17,25),maya_center+Vector2(24,62),maya_center+Vector2(-24,62)]), Color("#181a26"))
		draw_circle(maya_center + Vector2(0,-1), 12, Color("#181a26"))
		var held_lantern := maya_center + Vector2(30,-4)
		for halo in range(4, 0, -1):
			draw_circle(held_lantern, 4.0 + halo * 7.0, Color(1.0,0.67,0.36,0.035 * reveal))
		draw_circle(held_lantern, 5.0, Color("#ffd89a") * Color(1,1,1,reveal))
		for mote in range(18):
			var mote_x := art.position.x + 24.0 + fposmod(float(mote * 53) + time * (8.0 + float(mote % 3) * 3.0), art.size.x - 48.0)
			var mote_y := art.position.y + 65.0 + fposmod(float(mote * 31) - time * (6.0 + float(mote % 4)), art.size.y - 95.0)
			draw_circle(Vector2(mote_x,mote_y), 1.1 + float(mote % 3) * 0.45, Color(1.0,0.84,0.62,0.38 * reveal))
	if visual in ["shadow", "corridor"]:
		var shadow_center := Vector2(art.position.x + 353.0,art.position.y + 277.0)
		for ring in range(6):
			draw_circle(shadow_center, 15.0 + ring * 12.0 + sin(time * 2.0 + ring) * 4.0, Color(0.015,0.009,0.023,0.16 - ring * 0.018))
		draw_polygon(PackedVector2Array([shadow_center + Vector2(-30,84),shadow_center + Vector2(-18,-28),shadow_center + Vector2(0,-55),shadow_center + Vector2(22,-24),shadow_center + Vector2(37,84)]), PackedColorArray([Color(0.018,0.012,0.026,0.94)]))
		draw_circle(shadow_center + Vector2(-9,-16), 2.0, Color(0.82,0.66,0.78,0.82))
		draw_circle(shadow_center + Vector2(10,-16), 2.0, Color(0.82,0.66,0.78,0.82))
	if visual == "music":
		var box := Rect2(art.position.x + 135.0,art.position.y + 267.0 + sin(time * 2.0) * 2.0,126.0,66.0)
		draw_rect(box, Color("#62452f"))
		draw_rect(Rect2(box.position + Vector2(8,7),Vector2(110,16)), Color("#c29a62"))
		draw_circle(box.position + Vector2(63,-8), 11.0 + sin(time * 3.0) * 2.0, Color(0.98,0.74,0.42,0.80))
		for note in range(4):
			var note_pos := box.position + Vector2(27.0 + note * 26.0, -42.0 - sin(time * 1.6 + note) * 8.0)
			draw_circle(note_pos, 3.0, Color(0.96,0.77,0.48,0.65))
			draw_arc(note_pos, 10.0 + note * 2.0, 0.0, TAU, 28, Color(0.96,0.77,0.48,0.18), 1.0)
	elif visual in ["diary", "memory"]:
		var page_center := Vector2(art.position.x + 222.0,art.position.y + 303.0 + sin(time * 1.3) * 3.0)
		draw_set_transform(page_center, sin(time * 0.5) * 0.025, Vector2.ONE)
		draw_rect(Rect2(-78,-88,156,176), Color("#d8c8a4"))
		draw_rect(Rect2(-68,-78,136,156), Color("#ede0c1"))
		for line_index in range(6):
			draw_line(Vector2(-48,-45 + line_index * 20), Vector2(48,-45 + line_index * 20), Color(0.35,0.27,0.20,0.37), 1)
		draw_circle(Vector2(50,-64), 5, Color("#bf8654"))
		draw_set_transform(Vector2.ZERO)
	draw_string(ThemeDB.fallback_font, Vector2(art.position.x + 20,art.end.y - 18), "ECHOES  •  MEMORY ARCHIVE", HORIZONTAL_ALIGNMENT_LEFT, 380, 9, Color(0.75,0.64,0.48,0.72 * reveal))

	var copy_x := 554.0
	var copy_width := 410.0
	draw_string(ThemeDB.fallback_font, Vector2(copy_x,197), str(card.get("title", "")), HORIZONTAL_ALIGNMENT_LEFT, copy_width, 22, Color(0.96,0.87,0.69,reveal))
	draw_rect(Rect2(copy_x,218,58,2), Color(0.89,0.68,0.40,0.75 * reveal))
	var narration_status := "AUDIO MATI  •  AKTIFKAN DI PENGATURAN" if not audio_enabled else "NARASI MATI  •  AKTIFKAN DI PENGATURAN" if not narration_enabled else "MAYA  •  NARASI WAV BAHASA INDONESIA" if FileAccess.file_exists(_story_voice_asset_path()) else "MAYA  •  NARASI INDONESIA" if not story_voice_id.is_empty() else "NARASI TIDAK TERSEDIA DI PERANGKAT INI"
	draw_string(ThemeDB.fallback_font, Vector2(copy_x,246), narration_status, HORIZONTAL_ALIGNMENT_LEFT, copy_width, 9, Color(0.73,0.62,0.47,0.86 * reveal))
	var body: String = str(card.get("body", ""))
	var fallback_progress := clampf(story_elapsed / maxf(0.1, float(card.get("duration", 7.0))), 0.0, 1.0)
	var visible_chars := int(float(body.length()) * fallback_progress)
	if story_voice_active:
		visible_chars = story_voice_visible_chars if story_voice_started else 0
	elif story_voice_started and story_voice_done:
		visible_chars = body.length()
	if story_exit_started:
		visible_chars = body.length()
	visible_chars = mini(body.length(), visible_chars)
	var story_body_font_size := 18 if touch_ui else 15
	var story_body_line_spacing := 29 if touch_ui else 25
	draw_multiline_string(ThemeDB.fallback_font, Vector2(copy_x,270), body.substr(0,visible_chars), HORIZONTAL_ALIGNMENT_LEFT, copy_width, story_body_font_size, story_body_line_spacing, Color(0.81,0.77,0.70,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(copy_x,514), "%02d  /  %02d" % [story_index + 1, story_cards.size()], HORIZONTAL_ALIGNMENT_LEFT, 90, 10, Color(0.73,0.62,0.47,0.9 * reveal))
	for dot in range(story_cards.size()):
		var dot_pos := Vector2(copy_x + 126.0 + dot * 18.0,510.0)
		draw_circle(dot_pos, 3.5 if dot == story_index else 2.4, Color(0.91,0.71,0.45,0.85 if dot == story_index else 0.30))
	_draw_rounded_panel(Rect2(copy_x,535,copy_width,4), Color(0.18,0.16,0.16,0.9), Color(0.68,0.54,0.37,0.18), 2)
	var progress := float(visible_chars) / maxf(1.0, float(body.length()))
	if not story_voice_active and not story_voice_started:
		progress = fallback_progress
	draw_rect(Rect2(copy_x + 1.0,536, (copy_width - 2.0) * progress,2), Color(0.89,0.68,0.40,0.88))
	draw_string(ThemeDB.fallback_font, Vector2(copy_x,585), "ENTER / SENTUH  •  LANJUT", HORIZONTAL_ALIGNMENT_LEFT, 260, 10, Color(0.80,0.70,0.55,0.85 * reveal))
	draw_string(ThemeDB.fallback_font, Vector2(copy_x + 150.0,585), "ESC  •  LEWATI CERITA", HORIZONTAL_ALIGNMENT_RIGHT, 260, 10, Color(0.61,0.58,0.55,0.75 * reveal))

	var stage := Rect2(986,138,202,422)
	_draw_rounded_panel(stage, Color(0.031,0.029,0.039,0.96), Color(0.77,0.61,0.40,0.40 * reveal), 15)
	draw_rect(Rect2(stage.position + Vector2(9,9), stage.size - Vector2(18,18)), Color(0.075,0.079,0.098,0.95))
	draw_rect(Rect2(stage.position.x + 9.0,stage.position.y + 300.0,stage.size.x - 18.0,stage.size.y - 309.0), Color(0.15,0.12,0.11,0.96))
	for floor_line in range(4):
		var floor_y := stage.position.y + 312.0 + floor_line * 31.0
		draw_line(Vector2(stage.position.x + 16.0,floor_y), Vector2(stage.end.x - 16.0,floor_y), Color(0.38,0.28,0.21,0.22 * reveal), 1)
	var entrance := clampf(story_elapsed / STORY_CHARACTER_ENTRY_SECONDS, 0.0, 1.0)
	entrance = 1.0 - pow(1.0 - entrance, 3.0)
	var exit_progress := clampf(story_exit_elapsed / STORY_CHARACTER_EXIT_SECONDS, 0.0, 1.0) if story_exit_started else 0.0
	var exit_ease := exit_progress * exit_progress * (3.0 - 2.0 * exit_progress)
	var actor_x := lerpf(1312.0, 1084.0, entrance) + exit_ease * 246.0
	var actor_alpha := reveal * entrance * (1.0 - exit_ease)
	var actor_foot := Vector2(actor_x, 548.0 + sin(time * 1.9) * 1.7)
	draw_circle(actor_foot + Vector2(0, -106), 100.0 + sin(time * 1.2) * 4.0, Color(0.94,0.67,0.36,0.045 * actor_alpha))
	draw_circle(actor_foot, 42.0, Color(0.04,0.03,0.035,0.58 * actor_alpha))
	if MAYA_TEXTURE != null and DisplayServer.get_name() != "headless":
		var portrait_size := Vector2(162,216)
		_draw_maya_sprite(actor_foot, portrait_size, time * 1.8, sin(time * 0.58) * 0.012, Color(1.0,0.96,0.84,actor_alpha))
		var mouth_phase := sin(time * 7.5 + float(story_voice_visible_chars) * 0.4)
		if story_voice_speaking and not story_exit_started and mouth_phase > 0.05:
			var mouth_center := actor_foot + Vector2(portrait_size.x * 0.032, -portrait_size.y * 0.60)
			draw_set_transform(mouth_center, 0.0, Vector2(1.0,0.72))
			draw_circle(Vector2.ZERO, 4.0, Color(0.20,0.075,0.08,actor_alpha))
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	draw_string(ThemeDB.fallback_font, Vector2(stage.position.x + 8,stage.end.y + 24), "MAYA  /  MENGINGAT", HORIZONTAL_ALIGNMENT_CENTER, stage.size.x - 16, 9, Color(0.82,0.69,0.49,actor_alpha))
	draw_rect(Rect2(54,34,1172,10), Color(0,0,0,0.9))
	draw_rect(Rect2(54,676,1172,10), Color(0,0,0,0.9))

func _draw_world() -> void:
	if level >= 4:
		_draw_campaign_environment()
		return
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color("#100f16"))
	var floor_col := Color("#302820") if level != 2 else Color("#25232b")
	draw_rect(Rect2(55, 105, 1170, 540), floor_col)
	for y in range(118, 640, 44):
		draw_line(Vector2(58, y), Vector2(1222, y), Color(0.10,0.075,0.055,0.65), 2)
	for row in range(0, 12):
		var yy := 125 + row * 44
		for x in range(90 + (row % 2) * 65, 1220, 190):
			draw_line(Vector2(x, yy), Vector2(x, yy+42), Color(0.08,0.06,0.05,0.48), 1)
	draw_rect(Rect2(55, 105, 1170, 18), Color("#51402f"))
	draw_rect(Rect2(55, 627, 1170, 18), Color("#51402f"))
	draw_rect(Rect2(0,0,1280,105), Color("#17151b"))
	draw_rect(Rect2(0,645,1280,75), Color("#17151b"))
	for i in range(18):
		var a := float(i) / 18.0
		draw_rect(Rect2(i*3, i*2, 1280-i*6, 720-i*4), Color(0.01,0.008,0.018,a*0.25), false, 2)
	if level == 1:
		_draw_foyer()
	elif level == 2:
		_draw_corridor()
	else:
		_draw_attic()

func _draw_campaign_environment() -> void:
	var episode: Dictionary = STORY_CATALOG.episode_for_level(level)
	var season: Dictionary = STORY_CATALOG.season_at(int(episode.get("season_index", 0)))
	var palette: Array = season.get("palette", ["#27303b", "#557b82", "#e8ba79"])
	var deep := Color(str(palette[0]))
	var mid := Color(str(palette[1]))
	var accent := Color(str(palette[2]))
	var environment := str(episode.get("environment", "memory"))
	draw_rect(Rect2(Vector2.ZERO, SCREEN), deep)
	var outdoors := environment in ["rain_garden", "porch_dawn", "fog_station", "old_market", "keeper_house", "water_tower", "tidal_tunnel", "lighthouse", "snow_village", "clock_garden", "forest_ravine", "light_crossroads", "dawn_chamber"]
	var ground := deep.lerp(mid, 0.33)
	draw_rect(Rect2(28,86,1224,576), Color(deep.r*0.38,deep.g*0.38,deep.b*0.43))
	draw_rect(Rect2(48, 105, 1184, 540), ground)
	if outdoors:
		draw_rect(Rect2(48,105,1184,272), Color(deep.r*0.42,deep.g*0.48,deep.b*0.62))
		draw_rect(Rect2(48,290,1184,87), Color(mid.r*0.40,mid.g*0.43,mid.b*0.47,0.42))
		var ridge_far := PackedVector2Array([Vector2(48,310),Vector2(178,233),Vector2(314,299),Vector2(502,220),Vector2(676,302),Vector2(851,237),Vector2(1034,301),Vector2(1151,244),Vector2(1232,286),Vector2(1232,377),Vector2(48,377)])
		draw_colored_polygon(ridge_far,Color(deep.r*0.58,deep.g*0.62,deep.b*0.70,0.80))
		var ridge_near := PackedVector2Array([Vector2(48,350),Vector2(188,300),Vector2(366,365),Vector2(552,304),Vector2(728,365),Vector2(924,309),Vector2(1080,361),Vector2(1232,317),Vector2(1232,410),Vector2(48,410)])
		draw_colored_polygon(ridge_near,Color(mid.r*0.48,mid.g*0.51,mid.b*0.55,0.72))
		draw_line(Vector2(48,377),Vector2(1232,377),Color(accent.r,accent.g,accent.b,0.28),2)
	else:
		draw_rect(Rect2(48,105,1184,224), Color(deep.r*0.54,deep.g*0.48,deep.b*0.52,0.92))
		for panel_x in range(92,1200,138):
			draw_rect(Rect2(panel_x,125,3,188),Color(mid.r,mid.g,mid.b,0.11))
			draw_line(Vector2(panel_x+8,314),Vector2(panel_x+126,314),Color(accent.r,accent.g,accent.b,0.12),1)
	draw_rect(Rect2(48,326,1184,319), Color(ground.r*0.78,ground.g*0.77,ground.b*0.80,0.82))
	for i in range(9):
		var row_y := 352.0 + float(i)*36.0
		var row_alpha := 0.12 - float(i)*0.009
		draw_line(Vector2(60,row_y),Vector2(1220,row_y),Color(mid.r,mid.g,mid.b,row_alpha),1)
		var stagger := 54.0 if i%2 == 0 else 142.0
		for seam_x in range(80,1220,190):
			draw_line(Vector2(float(seam_x)+stagger,row_y),Vector2(float(seam_x)+stagger,row_y+34),Color(deep.r,deep.g,deep.b,0.16),1)
	for glow in range(7):
		var glow_alpha := 0.018 - float(glow)*0.0018
		draw_circle(Vector2(640,455),150.0+float(glow)*36.0,Color(accent.r,accent.g,accent.b,glow_alpha))
	draw_rect(Rect2(48,105,1184,540), Color(accent.r,accent.g,accent.b,0.34), false, 2)
	_draw_campaign_landmark(environment, deep, mid, accent)
	_draw_campaign_atmosphere(environment, mid, accent)
	_draw_campaign_markers(episode, accent, mid)
	for i in range(24):
		var x := fposmod(float(i * 167) + sin(time * 0.3 + i) * 24.0, 1160.0) + 60.0
		var y := fposmod(float(i * 83) + time * (5.0 + float(i % 4)), 500.0) + 118.0
		draw_circle(Vector2(x,y), 1.1 + float(i % 3) * 0.45, Color(accent.r,accent.g,accent.b,0.12))
	draw_rect(Rect2(0,0,1280,105), Color(deep.r * 0.45,deep.g * 0.45,deep.b * 0.48))
	draw_rect(Rect2(0,645,1280,75), Color(deep.r * 0.40,deep.g * 0.40,deep.b * 0.43))
	draw_line(Vector2(48,105), Vector2(1232,105), Color(accent.r,accent.g,accent.b,0.42), 2)
	draw_line(Vector2(48,645), Vector2(1232,645), Color(accent.r,accent.g,accent.b,0.38), 2)

func _draw_campaign_atmosphere(environment: String, mid: Color, accent: Color) -> void:
	if environment == "rain_garden":
		for drop in range(44):
			var x := fposmod(float(drop*83)+time*(32.0+float(drop%5)*8.0),1180.0)+50.0
			var y := fposmod(float(drop*57)+time*(85.0+float(drop%4)*14.0),530.0)+108.0
			draw_line(Vector2(x,y),Vector2(x-7,y+17),Color(0.78,0.84,0.92,0.17),1)
	elif environment == "fog_station":
		for layer in range(4):
			var fog_y := 260.0+float(layer)*72.0+sin(time*0.22+float(layer))*12.0
			draw_rect(Rect2(48,fog_y,1184,30),Color(mid.r,mid.g,mid.b,0.045))
	elif environment == "snow_village":
		for flake in range(42):
			var x := fposmod(float(flake*97)+time*(9.0+float(flake%4)*3.0),1180.0)+50.0
			var y := fposmod(float(flake*61)+time*(13.0+float(flake%3)*4.0),520.0)+112.0
			draw_circle(Vector2(x,y),1.2+float(flake%3)*0.45,Color(0.90,0.94,0.98,0.45))
	elif environment in ["tidal_tunnel", "lighthouse"]:
		for ripple in range(9):
			var ripple_y := 420.0+float(ripple)*24.0+sin(time*0.7+float(ripple))*4.0
			draw_line(Vector2(75,ripple_y),Vector2(1205,ripple_y),Color(mid.r,mid.g,mid.b,0.08),1)
	elif environment == "forest_ravine":
		for mote in range(20):
			var x := fposmod(float(mote*113)+time*(4.0+float(mote%3)),1160.0)+60.0
			var y := fposmod(float(mote*71)+time*(7.0+float(mote%4)),500.0)+120.0
			draw_circle(Vector2(x,y),1.4,Color(accent.r,accent.g,accent.b,0.28))
	else:
		for mote in range(9):
			var x := fposmod(float(mote*151)+time*(5.0+float(mote%3)),1160.0)+60.0
			var y := fposmod(float(mote*79)+float(mote%4)*67.0+time*3.0,480.0)+132.0
			draw_circle(Vector2(x,y),1.0+float(mote%2)*0.5,Color(accent.r,accent.g,accent.b,0.14))

func _draw_campaign_landmark(environment: String, deep: Color, mid: Color, accent: Color) -> void:
	var pale := Color(accent.r, accent.g, accent.b, 0.72)
	match environment:
		"family_archive":
			for x in [150, 365, 920, 1110]:
				draw_rect(Rect2(x,180,105,300), Color(deep.r*0.43,deep.g*0.40,deep.b*0.38))
				for y in [225,300,375,450]: draw_line(Vector2(x+8,y),Vector2(x+96,y),Color(mid.r,mid.g,mid.b,0.62),3)
			draw_line(Vector2(115,205),Vector2(1160,205),pale,2)
		"rain_garden":
			draw_rect(Rect2(585,110,120,265), Color(deep.r*0.38,deep.g*0.36,deep.b*0.34))
			draw_line(Vector2(645,370),Vector2(645,205),Color("#47372d"),18)
			for branch in range(6):
				var origin := Vector2(645,245)
				var tip := origin + Vector2.RIGHT.rotated(float(branch)*TAU/6.0) * 115.0
				draw_line(origin,tip,Color(mid.r,mid.g,mid.b,0.70),7)
				draw_circle(tip,34,Color(mid.r,mid.g,mid.b,0.38))
			for i in range(12): draw_line(Vector2(95+i*95,385),Vector2(140+i*95,470),Color(pale.r,pale.g,pale.b,0.18),1)
		"photo_gallery":
			for i in range(5):
				var frame := Rect2(125+i*220,160+(i%2)*24,130,105)
				draw_rect(frame,Color(accent.r,accent.g,accent.b,0.24),false,5)
				draw_rect(frame.grow(-11),Color(mid.r*0.48,mid.g*0.48,mid.b*0.52,0.72))
				draw_circle(frame.position+Vector2(43,40),13,pale)
				draw_line(frame.position+Vector2(20,80),frame.position+Vector2(105,80),Color(accent.r,accent.g,accent.b,0.58),2)
		"porch_dawn":
			draw_circle(Vector2(1030,205),82,Color(accent.r,accent.g,accent.b,0.26))
			draw_arc(Vector2(1030,205),82,PI,TAU,48,pale,3)
			for x in range(160,1160,120):
				draw_rect(Rect2(x,180,14,310),Color(mid.r*0.72,mid.g*0.67,mid.b*0.62,0.66))
			draw_line(Vector2(105,490),Vector2(1175,490),pale,3)
		"fog_station":
			draw_rect(Rect2(115,145,1050,82),Color(deep.r*0.34,deep.g*0.34,deep.b*0.36))
			for x in [190,470,750,1030]:
				draw_rect(Rect2(x,145,22,210),Color(mid.r*0.60,mid.g*0.60,mid.b*0.57,0.72))
				draw_arc(Vector2(x+11,170),70,PI,TAU,36,Color(mid.r,mid.g,mid.b,0.58),6)
			for y in [430,462,494]: draw_line(Vector2(100,y),Vector2(1180,y),pale,2)
			draw_circle(Vector2(640,185),31,Color(deep.r,deep.g,deep.b,0.88)); draw_arc(Vector2(640,185),31,0,TAU,36,pale,2)
		"old_market":
			for i in range(4):
				var x := 135+i*280
				draw_rect(Rect2(x,205,205,180),Color(deep.r*0.40,deep.g*0.42,deep.b*0.42))
				var canopy := PackedVector2Array([Vector2(x-12,205),Vector2(x+218,205),Vector2(x+190,260),Vector2(x+15,260)])
				draw_colored_polygon(canopy,Color(mid.r,mid.g,mid.b,0.70))
				for stripe in range(5): draw_line(Vector2(x+stripe*42,210),Vector2(x+stripe*36+12,252),Color(accent.r,accent.g,accent.b,0.70),3)
				draw_line(Vector2(x+20,315),Vector2(x+180,315),pale,2)
		"keeper_house":
			draw_rect(Rect2(60,360,1160,180),Color(mid.r*0.45,mid.g*0.58,mid.b*0.65,0.82))
			for y in [390,430,475,515]: draw_line(Vector2(60,y),Vector2(1220,y),Color(accent.r,accent.g,accent.b,0.24),2)
			draw_colored_polygon(PackedVector2Array([Vector2(765,285),Vector2(930,150),Vector2(1095,285)]),Color(deep.r*0.36,deep.g*0.32,deep.b*0.34))
			draw_rect(Rect2(795,285,270,190),Color(mid.r*0.62,mid.g*0.51,mid.b*0.40))
			draw_rect(Rect2(895,355,70,120),Color(deep.r*0.42,deep.g*0.38,deep.b*0.40))
		"water_tower":
			draw_line(Vector2(515,285),Vector2(465,570),pale,11); draw_line(Vector2(765,285),Vector2(815,570),pale,11)
			draw_rect(Rect2(455,180,370,140),Color(mid.r*0.72,mid.g*0.75,mid.b*0.72))
			draw_arc(Vector2(640,180),185,PI,TAU,64,pale,4)
			for y in range(350,555,44): draw_line(Vector2(540,y),Vector2(740,y),Color(accent.r,accent.g,accent.b,0.34),3)
		"post_office":
			draw_rect(Rect2(345,155,590,400),Color(deep.r*0.39,deep.g*0.39,deep.b*0.42))
			for row in range(4):
				for col in range(6):
					var box := Rect2(390+col*78,200+row*70,62,48)
					draw_rect(box,Color(mid.r*0.72,mid.g*0.68,mid.b*0.62),false,2)
					draw_line(box.position+Vector2(8,15),box.position+Vector2(52,15),Color(accent.r,accent.g,accent.b,0.5),1)
			draw_rect(Rect2(525,350,230,26),pale)
			draw_line(Vector2(540,376),Vector2(760,376),Color(accent.r,accent.g,accent.b,0.72),3)
			for col in range(3): draw_rect(Rect2(565+col*62,325,38,25),Color(accent.r,accent.g,accent.b,0.78),false,2)
		"tidal_tunnel":
			for x in [155,420,685,950,1215]:
				draw_arc(Vector2(x,385),132,PI,TAU,56,Color(mid.r,mid.g,mid.b,0.72),12)
				draw_line(Vector2(x-132,385),Vector2(x-132,560),Color(mid.r,mid.g,mid.b,0.58),12)
			draw_rect(Rect2(55,500,1170,70),Color(mid.r*0.50,mid.g*0.70,mid.b*0.76,0.40))
			for x in range(90,1210,92): draw_line(Vector2(x,500),Vector2(x+40,490+sin(time*2.0+x)*8),pale,1)
		"lighthouse":
			draw_rect(Rect2(50,390,1180,220),Color(mid.r*0.52,mid.g*0.65,mid.b*0.78,0.72))
			for y in [430,480,535,585]: draw_line(Vector2(60,y),Vector2(1220,y),Color(accent.r,accent.g,accent.b,0.30),2)
			draw_colored_polygon(PackedVector2Array([Vector2(535,470),Vector2(580,190),Vector2(700,190),Vector2(745,470)]),Color(mid.r*0.82,mid.g*0.78,mid.b*0.68))
			draw_rect(Rect2(565,155,150,48),pale); draw_rect(Rect2(590,115,100,42),Color(accent.r,accent.g,accent.b,0.62))
			draw_colored_polygon(PackedVector2Array([Vector2(640,138),Vector2(205,205),Vector2(640,230)]),Color(accent.r,accent.g,accent.b,0.10))
		"midnight_library":
			for x in [110,355,925,1170]:
				draw_rect(Rect2(x-65,140,130,410),Color(deep.r*0.43,deep.g*0.44,deep.b*0.50))
				for y in range(190,535,82): draw_line(Vector2(x-55,y),Vector2(x+55,y),Color(mid.r,mid.g,mid.b,0.68),5)
			draw_arc(Vector2(640,360),230,PI,TAU,56,pale,3)
			draw_circle(Vector2(640,335),115,Color(accent.r,accent.g,accent.b,0.08))
		"snow_village":
			draw_rect(Rect2(50,380,1180,230),Color(mid.r*0.66,mid.g*0.70,mid.b*0.76,0.82))
			for i in range(8):
				var x := 110+i*150
				draw_colored_polygon(PackedVector2Array([Vector2(x-55,365),Vector2(x,260),Vector2(x+55,365)]),Color(mid.r*0.48,mid.g*0.56,mid.b*0.68,0.82))
				draw_colored_polygon(PackedVector2Array([Vector2(x-45,355),Vector2(x,275),Vector2(x+45,355)]),Color(mid.r*0.75,mid.g*0.82,mid.b*0.88,0.72))
			for x in [230,590,960]:
				draw_colored_polygon(PackedVector2Array([Vector2(x-80,380),Vector2(x,305),Vector2(x+80,380)]),Color(deep.r*0.45,deep.g*0.47,deep.b*0.55))
				draw_rect(Rect2(x-68,380,136,95),Color(mid.r*0.57,mid.g*0.58,mid.b*0.62))
		"clock_garden":
			for x in [200,430,850,1080]:
				draw_line(Vector2(x,475),Vector2(x,245),Color(mid.r,mid.g,mid.b,0.58),7)
				draw_arc(Vector2(x,250),93,PI,TAU,42,pale,3)
			for i in range(5):
				var c := Vector2(370+i*140,360+(i%2)*42)
				draw_circle(c,44,Color(accent.r,accent.g,accent.b,0.10)); draw_arc(c,38,0,TAU,42,pale,2)
				for tooth in range(8): draw_line(c+Vector2.RIGHT.rotated(TAU*tooth/8.0)*35,c+Vector2.RIGHT.rotated(TAU*tooth/8.0)*47,pale,3)
		"forest_ravine":
			draw_colored_polygon(PackedVector2Array([Vector2(48,110),Vector2(430,110),Vector2(560,645),Vector2(48,645)]),Color(deep.r*0.53,deep.g*0.60,deep.b*0.51,0.86))
			draw_colored_polygon(PackedVector2Array([Vector2(850,110),Vector2(1232,110),Vector2(1232,645),Vector2(720,645)]),Color(deep.r*0.58,deep.g*0.64,deep.b*0.53,0.86))
			for x in [115,255,365,945,1080,1190]:
				draw_line(Vector2(x,455),Vector2(x,190),Color("#493b32"),10)
				for dy in [210,270,330]: draw_line(Vector2(x,dy),Vector2(x-42,dy-45),Color(mid.r,mid.g,mid.b,0.66),6); draw_line(Vector2(x,dy),Vector2(x+45,dy-40),Color(mid.r,mid.g,mid.b,0.62),6)
			draw_line(Vector2(465,438),Vector2(820,438),pale,11)
			for x in range(485,810,38): draw_line(Vector2(x,425),Vector2(x+25,455),Color(accent.r,accent.g,accent.b,0.46),2)
		"cartographer_room":
			for x in range(105,1180,42): draw_line(Vector2(x,128),Vector2(x,625),Color(mid.r,mid.g,mid.b,0.10),1)
			for y in range(130,630,42): draw_line(Vector2(60,y),Vector2(1220,y),Color(mid.r,mid.g,mid.b,0.10),1)
			draw_rect(Rect2(330,220,620,270),Color(deep.r*0.40,deep.g*0.42,deep.b*0.48,0.85))
			draw_arc(Vector2(640,355),120,0,TAU,72,pale,2); draw_line(Vector2(520,355),Vector2(760,355),pale,1); draw_line(Vector2(640,235),Vector2(640,475),pale,1)
		"light_crossroads":
			var center := Vector2(640,385)
			for route in range(5):
				var angle := -PI*0.88 + float(route)*PI*0.44
				var end := center + Vector2.RIGHT.rotated(angle)*570.0
				draw_line(center,end,Color(accent.r,accent.g,accent.b,0.17),38)
				draw_line(center,end,Color(accent.r,accent.g,accent.b,0.44),2)
				draw_circle(end,11,pale)
			for ring in range(5): draw_arc(center,60+ring*36,0,TAU,72,Color(mid.r,mid.g,mid.b,0.28-ring*0.035),2)
		"dawn_chamber":
			draw_circle(Vector2(640,345),215,Color(accent.r,accent.g,accent.b,0.055))
			for ring in range(5): draw_arc(Vector2(640,345),105+ring*44,0,TAU,80,Color(accent.r,accent.g,accent.b,0.48-ring*0.07),2)
			for x in [180,320,960,1100]:
				draw_rect(Rect2(x,170,17,390),Color(mid.r,mid.g,mid.b,0.46))
				draw_circle(Vector2(x+8,170),17,pale)
		"_":
			for ring in range(6): draw_arc(Vector2(640,350),80+ring*62,0,TAU,72,Color(accent.r,accent.g,accent.b,0.10),2)

func _draw_campaign_markers(episode: Dictionary, accent: Color, mid: Color) -> void:
	var clues: Array = episode.get("clues", [])
	var lantern_reveal := 1.0 if lantern_on else 0.20
	for index in range(CAMPAIGN_CLUE_POSITIONS.size()):
		var marker_position: Vector2 = CAMPAIGN_CLUE_POSITIONS[index]
		var found := index in campaign_clues
		var tint := Color(mid.r,mid.g,mid.b,0.30) if found else accent
		draw_circle(marker_position,24+sin(time*2.2+index)*2,Color(tint.r,tint.g,tint.b,0.12 * lantern_reveal))
		draw_arc(marker_position,18,0,TAU,36,Color(tint.r,tint.g,tint.b,0.88 * lantern_reveal),2)
		if index == 0: draw_rect(Rect2(marker_position+Vector2(-7,-10),Vector2(14,20)),Color(tint.r,tint.g,tint.b,0.92 * lantern_reveal),false,2)
		elif index == 1: draw_colored_polygon(PackedVector2Array([marker_position+Vector2(0,-11),marker_position+Vector2(10,8),marker_position+Vector2(-10,8)]),Color(tint.r,tint.g,tint.b,0.90 * lantern_reveal))
		else: draw_circle(marker_position,7,Color(tint.r,tint.g,tint.b,0.90 * lantern_reveal))
		draw_string(ThemeDB.fallback_font,marker_position+Vector2(-82,39),str(clues[index]),HORIZONTAL_ALIGNMENT_CENTER,164,9,Color(0.94,0.88,0.76,(0.78 if not found else 0.40) * lantern_reveal))
	var mechanic := str(episode.get("mechanic", "sequence"))
	if mechanic == "route":
		var pattern: Array = episode.get("pattern", [1,2,3])
		for index in range(CAMPAIGN_ROUTE_POSITIONS.size()):
			var marker_position: Vector2 = CAMPAIGN_ROUTE_POSITIONS[index]
			var active := index + 1 in pattern
			draw_circle(marker_position,25,Color(accent.r,accent.g,accent.b,(0.12 if active else 0.04) * lantern_reveal))
			draw_arc(marker_position,20,0,TAU,36,Color(accent.r,accent.g,accent.b,(0.76 if active else 0.22) * lantern_reveal),2)
			draw_string(ThemeDB.fallback_font,marker_position+Vector2(-4,5),str(index+1),HORIZONTAL_ALIGNMENT_LEFT,20,13,Color(accent.r,accent.g,accent.b,0.95 * lantern_reveal))
	elif mechanic == "delivery":
		var desk := CAMPAIGN_PUZZLE_ANCHOR
		draw_rect(Rect2(desk+Vector2(-48,-22),Vector2(96,44)),Color(accent.r,accent.g,accent.b,0.12 * lantern_reveal))
		draw_rect(Rect2(desk+Vector2(-48,-22),Vector2(96,44)),Color(accent.r,accent.g,accent.b,0.86 * lantern_reveal),false,2)
		draw_line(desk+Vector2(-34,0),desk+Vector2(34,0),Color(accent.r,accent.g,accent.b,0.92 * lantern_reveal),3)
		for parcel in range(3): draw_rect(Rect2(desk+Vector2(-29+parcel*21,-12),Vector2(14,10)),Color(accent.r,accent.g,accent.b,0.82 * lantern_reveal))
	elif mechanic != "delivery":
		var anchor := CAMPAIGN_PUZZLE_ANCHOR
		var pulse := 0.48 + 0.24 * sin(time * 2.0)
		draw_circle(anchor,36,Color(accent.r,accent.g,accent.b,(0.07+pulse*0.06) * lantern_reveal))
		if mechanic == "timing":
			var timing_phase := fposmod(time,2.0) / 2.0
			draw_arc(anchor,41,0.0,timing_phase*TAU,48,Color(accent.r,accent.g,accent.b,0.88 * lantern_reveal),4)
			draw_line(anchor+Vector2(0,-48),anchor+Vector2(0,-34),Color(1.0,0.94,0.81,lantern_reveal),3)
		draw_arc(anchor,27,0,TAU,48,Color(accent.r,accent.g,accent.b,(0.52+pulse*0.24) * lantern_reveal),2)
		draw_line(anchor+Vector2(-10,0),anchor+Vector2(10,0),Color(accent.r,accent.g,accent.b,0.88 * lantern_reveal),2)
		draw_line(anchor+Vector2(0,-10),anchor+Vector2(0,10),Color(accent.r,accent.g,accent.b,0.88 * lantern_reveal),2)
		if mechanic == "align":
			var target := Vector2(1015,245)
			draw_line(anchor,target,Color(accent.r,accent.g,accent.b,0.20 * lantern_reveal),2)
			draw_circle(target,24,Color(accent.r,accent.g,accent.b,0.10 * lantern_reveal))
			draw_circle(target,7,Color(accent.r,accent.g,accent.b,0.94 * lantern_reveal))
			draw_arc(target,18,0,TAU,36,Color(accent.r,accent.g,accent.b,0.85 * lantern_reveal),2)
	var exit_color := accent if campaign_puzzle_solved else mid
	var exit_pos := CAMPAIGN_EXIT
	draw_rect(Rect2(exit_pos+Vector2(-29,-45),Vector2(58,90)),Color(exit_color.r,exit_color.g,exit_color.b,0.18),false,2)
	draw_arc(exit_pos+Vector2(0,-8),30,PI,TAU,32,Color(exit_color.r,exit_color.g,exit_color.b,0.80),2)
	draw_circle(exit_pos,5,Color(exit_color.r,exit_color.g,exit_color.b,0.96))
	draw_string(ThemeDB.fallback_font,exit_pos+Vector2(-42,64),"LANJUT",HORIZONTAL_ALIGNMENT_CENTER,84,9,Color(exit_color.r,exit_color.g,exit_color.b,0.86))

func _draw_foyer() -> void:
	_draw_furniture(Vector2(640,350))
	_draw_door(Vector2(1060,250), music_solved)
	draw_rect(Rect2(320, 480, 100, 65), Color("#403126"))
	draw_rect(Rect2(330, 488, 80, 48), Color("#59402c"))
	_draw_diary_icon(Vector2(370, 505), 1 in diary_found)
	draw_string(ThemeDB.fallback_font, Vector2(580,420), "KOTAK MUSIK", HORIZONTAL_ALIGNMENT_CENTER, 130, 13, Color("#b79a72"))
	draw_string(ThemeDB.fallback_font, Vector2(1010,190), "PINTU LOTENG", HORIZONTAL_ALIGNMENT_CENTER, 100, 12, Color("#b79a72"))
	# framed family portrait
	draw_rect(Rect2(170,170,110,90), Color("#60452f"))
	draw_rect(Rect2(178,178,94,74), Color("#1c1b20"))
	draw_circle(Vector2(205,205), 12, Color("#b08b6b")); draw_circle(Vector2(245,205), 12, Color("#b08b6b"))
	draw_rect(Rect2(190,220,70,23), Color("#6b5143"))

func _draw_corridor() -> void:
	# corridor perspective and false doors
	for x in [250, 500, 750, 1000]:
		draw_rect(Rect2(x-42, 145, 84, 250), Color("#17161d"), false, 5)
		draw_rect(Rect2(x-34, 153, 68, 234), Color("#39302b"))
		draw_circle(Vector2(x+22,270), 4, Color("#b18a55"))
	draw_rect(Rect2(900, 260, 90, 190), Color("#6b5138"))
	draw_rect(Rect2(910, 270, 70, 170), Color("#201b1c"))
	# symbolic shadow-casting objects
	draw_rect(Rect2(900,330,30,80), Color("#96744e"))
	draw_circle(Vector2(950,330), 20, Color("#b28b58"))
	draw_line(Vector2(930,355), Vector2(1025,355), Color("#d4b17b"), 3)
	for i in range(LEVEL2_DIARY_POSITIONS.size()):
		var page := i + 2
		var hidden_page := page == 7 and not shadow_puzzle_solved
		_draw_diary_icon(LEVEL2_DIARY_POSITIONS[i], page in diary_found or hidden_page)
	# Alignment mark and the lantern cast the corridor's shaped shadow.
	draw_circle(Vector2(760,360), 28, Color(0.77,0.60,0.36,0.08))
	draw_arc(Vector2(760,360), 25, 0, TAU, 48, Color("#c7a36e"), 2)
	draw_rect(Rect2(929,323,22,64), Color("#a98453"))
	draw_circle(Vector2(940,320), 16, Color(0.98,0.73,0.40,0.20 if lantern_on else 0.05))
	if shadow_puzzle_solved:
		draw_polyline(PackedVector2Array([Vector2(777,360),Vector2(840,336),Vector2(900,360),Vector2(940,355)]), Color(0.88,0.69,0.42,0.65), 4)
	else:
		draw_polyline(PackedVector2Array([Vector2(777,360),Vector2(840,336),Vector2(900,360),Vector2(940,355)]), Color(0.45,0.38,0.34,0.35), 2)
	draw_string(ThemeDB.fallback_font, Vector2(850,150), "RUANG INGATAN", HORIZONTAL_ALIGNMENT_CENTER, 180, 14, Color("#9b8c84"))

func _draw_attic() -> void:
	# rafters, crates, memory table
	for i in range(7):
		var x := 110 + i*175
		draw_line(Vector2(x,120), Vector2(x+110,230), Color("#59402f"), 9)
		draw_line(Vector2(x+110,230), Vector2(x+220,120), Color("#59402f"), 9)
	draw_rect(Rect2(485,270,310,160), Color("#62472f"))
	draw_rect(Rect2(500,282,280,135), Color("#a17a4c"))
	draw_rect(Rect2(520,300,240,100), Color("#33251f"))
	for i in range(7):
		var x := 535 + i*31
		draw_rect(Rect2(x,325,23,38), Color("#e1d2ad") if i < attic_input.size() else Color("#77614a"))
		if i < attic_input.size():
			draw_string(ThemeDB.fallback_font, Vector2(x+7,350), str(i+1), HORIZONTAL_ALIGNMENT_LEFT, 18, 13, Color("#30231b"))
	draw_string(ThemeDB.fallback_font, Vector2(565,455), "MEJA INGATAN  •  URUTKAN 1–7", HORIZONTAL_ALIGNMENT_CENTER, 260, 13, Color("#d2b98d"))
	draw_circle(Vector2(640,170), 60, Color(0.78,0.57,0.31,0.08))

func _draw_furniture(pos: Vector2) -> void:
	draw_rect(Rect2(pos.x-105,pos.y+30,210,22), Color(0.02,0.012,0.01,0.55))
	draw_rect(Rect2(pos.x-83,pos.y+4,12,47), Color("#39251c"))
	draw_rect(Rect2(pos.x+71,pos.y+4,12,47), Color("#39251c"))
	draw_rect(Rect2(pos.x-91,pos.y-5,182,36), Color("#62452f"))
	draw_rect(Rect2(pos.x-87,pos.y-11,174,13), Color("#a47a4c"))
	draw_line(Vector2(pos.x-78,pos.y+8), Vector2(pos.x+78,pos.y+8), Color("#c39a62"), 2)
	draw_rect(Rect2(pos.x-44,pos.y-55,88,40), Color("#34241f"))
	draw_rect(Rect2(pos.x-37,pos.y-51,74,27), Color("#b08a58"))
	draw_rect(Rect2(pos.x-28,pos.y-45,56,17), Color("#5b3927"))
	draw_circle(pos+Vector2(0,-35), 6+sin(time*2.0), Color(1.0,0.73,0.38,0.86))
	draw_arc(pos+Vector2(0,-35), 19+sin(time*2.0)*2, 0, TAU, 36, Color(1.0,0.71,0.39,0.23), 2)

func _draw_door(pos: Vector2, opened: bool) -> void:
	draw_rect(Rect2(pos.x-65,pos.y-106,130,216), Color(0.01,0.008,0.015,0.6))
	draw_rect(Rect2(pos.x-54,pos.y-98,108,198), Color("#33231d"))
	draw_rect(Rect2(pos.x-47,pos.y-92,94,188), Color("#715037"))
	draw_rect(Rect2(pos.x-38,pos.y-82,76,73), Color("#493127"), false, 4)
	draw_rect(Rect2(pos.x-38,pos.y+6,76,73), Color("#493127"), false, 4)
	draw_line(pos+Vector2(-31,-78), pos+Vector2(-31,78), Color("#997049"), 2)
	draw_circle(pos+Vector2(31,5), 5, Color("#e0b872"))
	if opened:
		draw_polygon(PackedVector2Array([pos+Vector2(0,-90),pos+Vector2(65,-70),pos+Vector2(65,85),pos+Vector2(0,95)]), PackedColorArray([Color(0.92,0.64,0.32,0.2)]))

func _draw_diary_icon(pos: Vector2, found: bool) -> void:
	if found: return
	var reveal := 1.0 if lantern_on else 0.22
	draw_rect(Rect2(pos.x-11,pos.y-14,22,28), Color(0.85,0.78,0.63,reveal))
	draw_line(pos+Vector2(-5,-6),pos+Vector2(5,-6),Color(0.50,0.41,0.29,reveal),1)
	draw_line(pos+Vector2(-5,0),pos+Vector2(5,0),Color(0.50,0.41,0.29,reveal),1)
	draw_line(pos+Vector2(-5,6),pos+Vector2(3,6),Color(0.50,0.41,0.29,reveal),1)
	draw_circle(pos+Vector2(0,0), 23, Color(0.95,0.76,0.43,(0.08+0.04*sin(time*3)) * reveal))

func _draw_shadow() -> void:
	if level == 1:
		var alpha := 0.20 + 0.10 * sin(time * 1.7)
		var drift := Vector2(sin(time * 0.72) * 3.0, cos(time * 0.93) * 4.0)
		draw_circle(shadow_pos + drift, 52.0 + sin(time * 1.8) * 3.0, Color(0.025,0.012,0.035,alpha * 0.72))
		draw_ellipse_shadow(shadow_pos + drift, 36, 68, alpha)
	else:
		var pulse := 0.76 + 0.18 * sin(time * (4.0 if shadow_state != "CHASE" else 7.5))
		var body_sway := sin(time * (1.7 if shadow_state != "CHASE" else 3.4)) * (6.0 if shadow_state != "CHASE" else 10.0)
		var body_center := shadow_pos + Vector2(body_sway * 0.35, sin(time * 2.6) * 3.5)
		var glow_color := Color(0.62,0.22,0.35,0.10) if shadow_state == "CHASE" else Color(0.42,0.29,0.53,0.075)
		for i in range(7):
			var r := 22.0 + i * 10.0 + 5.0 * sin(time * 2.4 + i * 0.7)
			draw_circle(body_center, r, Color(0.025,0.01,0.035,0.07 * pulse))
			draw_arc(body_center, r + 3.0, 0.15, TAU - 0.15, 56, Color(glow_color.r, glow_color.g, glow_color.b, glow_color.a * pulse), 1.5)
		for tendril in range(6):
			var angle := TAU * float(tendril) / 6.0 + time * (0.38 if shadow_state != "CHASE" else 1.05)
			var reach := 42.0 + 13.0 * sin(time * 3.2 + tendril * 0.9)
			var tip := body_center + Vector2.RIGHT.rotated(angle) * reach
			var width := 10.0 + 4.0 * sin(time * 2.1 + tendril)
			draw_line(body_center, tip, Color(0.035,0.015,0.045,0.22), width * 1.6)
			draw_circle(tip, width, Color(0.035,0.015,0.045,0.46))
		var body_shape := PackedVector2Array([
			body_center + Vector2(-30.0 - body_sway * 0.14, 45),
			body_center + Vector2(-24, -20 - pulse * 4.0),
			body_center + Vector2(-12, -57 - pulse * 8.0),
			body_center + Vector2(5, -63 - pulse * 7.0),
			body_center + Vector2(25, -22),
			body_center + Vector2(32 + body_sway * 0.14, 45)
		])
		draw_colored_polygon(body_shape, Color(0.055,0.027,0.067,0.76))
		draw_polyline(PackedVector2Array([
			body_center + Vector2(-24.0, -26.0),
			body_center + Vector2(-12.0, -49.0 - pulse * 4.0),
			body_center + Vector2(0.0, -34.0),
			body_center + Vector2(14.0, -50.0 - pulse * 3.0),
			body_center + Vector2(25.0, -24.0)
		]), Color(0.40,0.27,0.43,0.22 * pulse), 2.0, true)
		draw_line(body_center + Vector2(-22.0, 4.0), body_center + Vector2(-11.0, 28.0), Color(0.52,0.31,0.46,0.18 * pulse), 1.5)
		draw_line(body_center + Vector2(18.0, 5.0), body_center + Vector2(9.0, 31.0), Color(0.52,0.31,0.46,0.18 * pulse), 1.5)
		draw_ellipse_shadow(body_center, 29 + 4 * sin(time * 5.0), 62, 0.82)
		var gaze := (player - shadow_pos).normalized() * 2.4
		var eye_color := Color(0.92,0.45,0.56,0.95) if shadow_state == "CHASE" else Color("#d0a6d0")
		draw_circle(body_center + Vector2(-8,-14) + gaze, 3.1 + pulse * 0.6, eye_color)
		draw_circle(body_center + Vector2(8,-14) + gaze, 3.1 + pulse * 0.6, eye_color)
		draw_circle(body_center + Vector2(-8,-14) + gaze, 1.2, Color("#fff0dc"))
		draw_circle(body_center + Vector2(8,-14) + gaze, 1.2, Color("#fff0dc"))
		if shadow_state == "CHASE":
			draw_arc(body_center, 56 + pulse * 4, 0, TAU, 48, Color(0.78,0.20,0.30,0.40), 3)

func draw_ellipse_shadow(pos: Vector2, rx: float, ry: float, alpha: float) -> void:
	for i in range(8):
		draw_set_transform(pos, 0, Vector2(1.0, ry / maxf(rx, 0.001)))
		draw_arc(Vector2.ZERO, rx+i*3, 0, TAU, 40, Color(0.015,0.008,0.025,alpha*(0.14-i*0.012)), 5)
		draw_set_transform(Vector2.ZERO)

func _draw_echo_npcs() -> void:
	var echo_index := 0
	for echo in STORY_CATALOG.echoes_for_campaign_level(level, diary_found.size()):
		var echo_id := str(echo["id"])
		var scale_factor := float(echo.get("height", 1.0))
		var anchor: Vector2 = echo["position"]
		var bob := sin(time * 1.65 + float(echo_index) * 1.9) * 3.2
		var center := anchor + Vector2(0, bob)
		var tint: Color = echo["tint"]
		var talking := echo_id == npc_talking_id and npc_talk_timer > 0.0
		var focus := echo_id == npc_focus_id
		var alpha := 0.53 + 0.08 * sin(time * 1.2 + float(echo_index))
		if focus:
			alpha += npc_focus_blend * 0.18
		if talking:
			alpha = 0.9
		draw_circle(center + Vector2(0,-28 * scale_factor), 47 * scale_factor, Color(tint.r, tint.g, tint.b, 0.045 * alpha))
		draw_ellipse_shadow(center + Vector2(0,12), 23 * scale_factor, 6 * scale_factor, 0.32 * alpha)
		var body := PackedVector2Array([
			center + Vector2(-14,-28) * scale_factor,
			center + Vector2(-22,4) * scale_factor,
			center + Vector2(-16,34) * scale_factor,
			center + Vector2(16,34) * scale_factor,
			center + Vector2(22,4) * scale_factor,
			center + Vector2(14,-28) * scale_factor
		])
		draw_colored_polygon(body, Color(tint.r * 0.62, tint.g * 0.70, tint.b * 0.78, alpha * 0.73))
		draw_polyline(PackedVector2Array([body[0],body[1],body[2],body[3],body[4],body[5]]), Color(tint.r, tint.g, tint.b, alpha * 0.75), 1.5, true)
		var head := center + Vector2(0,-42 * scale_factor)
		draw_circle(head, 14 * scale_factor, Color(tint.r * 0.88, tint.g * 0.82, tint.b * 0.78, alpha * 0.92))
		var hair_color := Color(tint.r * 0.45, tint.g * 0.48, tint.b * 0.55, alpha * 0.86)
		draw_arc(head + Vector2(0,-2 * scale_factor), 14 * scale_factor, PI, TAU, 24, hair_color, 5 * scale_factor)
		if echo_id == "neighbor_foyer":
			draw_colored_polygon(PackedVector2Array([
				center + Vector2(-18,-18) * scale_factor,
				center + Vector2(0,-5) * scale_factor,
				center + Vector2(18,-18) * scale_factor,
				center + Vector2(27,30) * scale_factor,
				center + Vector2(-27,30) * scale_factor
			]), Color(tint.r * 0.72, tint.g * 0.75, tint.b * 0.72, alpha * 0.9))
			draw_circle(head + Vector2(11,-8) * scale_factor, 6 * scale_factor, hair_color)
			var keepsake := center + Vector2(28,18) * scale_factor
			draw_circle(keepsake, 12 * scale_factor, Color(1.0,0.69,0.32,0.12 * alpha))
			draw_rect(Rect2(keepsake - Vector2(3,5) * scale_factor, Vector2(6,12) * scale_factor), Color("#e6bc76", alpha))
		elif echo_id == "father_corridor":
			draw_line(head + Vector2(-5,7) * scale_factor, head + Vector2(5,7) * scale_factor, hair_color, 2 * scale_factor)
		elif echo_id in ["raka_corridor", "raka_attic"]:
			draw_circle(head + Vector2(-8,-8) * scale_factor, 5 * scale_factor, hair_color)
		elif echo_id == "maya_child_attic":
			draw_circle(head + Vector2(10,-10) * scale_factor, 3 * scale_factor, Color("#d9b879", alpha))
		var eye_y := head.y + 1 * scale_factor
		var blink := fposmod(time + float(echo_index) * 1.1, 4.2) < 0.12
		if blink:
			draw_line(Vector2(head.x - 6 * scale_factor, eye_y), Vector2(head.x - 2 * scale_factor, eye_y), hair_color, 1.5)
			draw_line(Vector2(head.x + 2 * scale_factor, eye_y), Vector2(head.x + 6 * scale_factor, eye_y), hair_color, 1.5)
		else:
			draw_circle(Vector2(head.x - 4 * scale_factor, eye_y), 1.3 * scale_factor, Color(0.92,0.86,0.77,alpha))
			draw_circle(Vector2(head.x + 4 * scale_factor, eye_y), 1.3 * scale_factor, Color(0.92,0.86,0.77,alpha))
		var mouth_open := talking and sin(time * 19.0) > 0.0
		if mouth_open:
			draw_circle(head + Vector2(0,6 * scale_factor), 2.0 * scale_factor, Color(0.24,0.11,0.16,alpha))
		else:
			draw_line(head + Vector2(-2,6) * scale_factor, head + Vector2(2,6) * scale_factor, Color(0.35,0.17,0.20,alpha), 1.2)
		if focus:
			draw_arc(center + Vector2(0,-18 * scale_factor), 36 * scale_factor + sin(time * 2.7) * 2.0, 0.15, TAU - 0.15, 48, Color(tint.r, tint.g, tint.b, 0.55 * npc_focus_blend), 1.5)
			draw_string(ThemeDB.fallback_font, Vector2(anchor.x - 82,anchor.y - 78 * scale_factor), "E  /  BICARA", HORIZONTAL_ALIGNMENT_CENTER, 164, 10, Color(0.96,0.85,0.67,npc_focus_blend))
		else:
			draw_string(ThemeDB.fallback_font, Vector2(anchor.x - 82,anchor.y - 72 * scale_factor), str(echo["name"]), HORIZONTAL_ALIGNMENT_CENTER, 164, 9, Color(tint.r, tint.g, tint.b, alpha * 0.78))
		echo_index += 1

func _draw_player() -> void:
	var gait_phase := walk_cycle if moving else time * 1.25
	var bob := sin(gait_phase * (1.0 if moving else 1.5)) * (2.8 if moving else 1.2)
	var p := player + Vector2(0,bob)
	var sway := sin(gait_phase * 0.5) * (0.055 if moving else 0.025) + sin(time * 0.7) * 0.012
	if breathing:
		for ring in range(3):
			draw_arc(p + Vector2(0,-28), 34.0 + ring * 16.0 + fposmod(time * 18.0, 14.0), 0, TAU, 48, Color(0.76,0.85,0.75,0.15 - ring * 0.03), 1.2)
	if collect_flash > 0.0:
		var glow_alpha := collect_flash / 0.8
		for sparkle in range(8):
			var angle := TAU * float(sparkle) / 8.0 + time
			var radius := 24.0 + (0.8 - collect_flash) * 68.0
			draw_circle(p + Vector2.RIGHT.rotated(angle) * radius, 2.2 * glow_alpha, Color(1.0,0.84,0.57,glow_alpha))
	draw_ellipse_shadow(p+Vector2(0,7), 18, 7, 0.56)
	var lantern_side := -1.0 if player_dir.x < -0.32 else 1.0
	var lantern_swing := sin(walk_cycle * 0.5) * (3.0 if moving else 1.2)
	var lantern_pos := p + Vector2(23.0 * lantern_side, -23.0 + lantern_swing)
	var lantern_pulse := 0.78 + 0.22 * sin(time * 3.1 + sin(time * 0.7))
	var lantern_visibility := 1.0 if lantern_on else 0.32
	draw_circle(lantern_pos, (24.0 + lantern_pulse * 5.0) * lantern_visibility, Color(1.0,0.68,0.31,0.085 * lantern_pulse * lantern_visibility))
	draw_circle(lantern_pos, 10.0 * lantern_visibility, Color(1.0,0.78,0.42,0.10 * lantern_pulse * lantern_visibility))
	var maya_tint := Color(0.66,0.78,0.70,0.78) if is_hidden else Color(1.0,0.98,0.92,1.0)
	if MAYA_TEXTURE != null and DisplayServer.get_name() != "headless":
		_draw_maya_sprite(p + Vector2(0,3), Vector2(82,110), gait_phase, sway, maya_tint, lantern_side)
		var blink_phase := fposmod(time + 0.27, 4.9)
		if blink_phase < 0.13:
			var face := p + Vector2(-1.0, -67.0)
			draw_line(face + Vector2(-4,-1), face + Vector2(-1,0), Color("#553a40", maya_tint.a), 1.5)
			draw_line(face + Vector2(3,-1), face + Vector2(6,0), Color("#553a40", maya_tint.a), 1.5)
	else:
		draw_colored_polygon(PackedVector2Array([p+Vector2(-14,7),p+Vector2(14,7),p+Vector2(20,31),p+Vector2(-19,31)]), Color("#435165"))
		draw_line(p+Vector2(-4,24), p+Vector2(-9,39), Color("#302d36"), 6)
		draw_line(p+Vector2(4,24), p+Vector2(9,39), Color("#302d36"), 6)
		draw_circle(p+Vector2(0,-8), 12, Color("#c49a79"))
		draw_arc(p+Vector2(0,-11), 13, PI, TAU, 24, Color("#56343a"), 8)
		draw_line(p+Vector2(-11,4), p+Vector2(0,20), Color("#4d837f"), 5)
	if is_hidden:
		draw_arc(p + Vector2(0,-26), 54 + sin(time * 2.0) * 3.0, 0, TAU, 48, Color(0.5,0.76,0.63,0.36), 2)

func _draw_maya_sprite(foot_position: Vector2, sprite_size: Vector2, phase: float, sprite_rotation: float, tint: Color, facing_x: float = 1.0) -> void:
	var breathing_scale := 1.0 + sin(time * 1.45) * (0.009 if moving else 0.014)
	var sprite_scale := Vector2(breathing_scale * facing_x, 2.0 - breathing_scale)
	var gait_sway := sin(phase) * (0.018 if moving else 0.0)
	draw_set_transform(foot_position, sprite_rotation + gait_sway, sprite_scale)
	draw_texture_rect(MAYA_TEXTURE, Rect2(Vector2(-sprite_size.x * 0.5, -sprite_size.y * 0.94), sprite_size), false, tint)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _draw_lantern_glow() -> void:
	if not lantern_on:
		return
	var pulse := 0.82 + 0.18 * sin(time * 2.4)
	var center := player + Vector2(0.0, -5.0)
	for halo in range(10):
		var radius := 24.0 + float(halo) * 19.0
		var alpha := (0.042 - float(halo) * 0.0037) * pulse
		draw_circle(center, radius, Color(1.0, 0.66, 0.31, alpha))
	var lobe_center := player + Vector2.RIGHT.rotated(lantern_angle) * 48.0 + Vector2(0.0, -8.0)
	draw_set_transform(lobe_center, lantern_angle, Vector2(1.55, 0.82))
	for layer in range(7):
		draw_circle(Vector2.ZERO, 20.0 + float(layer) * 18.0, Color(1.0, 0.72, 0.39, (0.040 - float(layer) * 0.005) * pulse))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	var orbit_angle := time * 0.72 + lantern_angle
	for spark in range(4):
		var angle := orbit_angle + float(spark) * TAU / 4.0
		var orbit_position := center + Vector2.RIGHT.rotated(angle) * (28.0 + 4.0 * sin(time * 1.7 + spark))
		draw_circle(orbit_position, 2.0 + float(spark % 2), Color(1.0, 0.82, 0.52, 0.46 * pulse))
	draw_arc(center, 36.0 + 3.0 * sin(time * 1.3), orbit_angle, orbit_angle + PI * 1.22, 48, Color(1.0, 0.79, 0.48, 0.34 * pulse), 1.5)

func _draw_particles() -> void:
	for i in range(38):
		var x := fposmod(i*173.0 + sin(time*0.4+i)*26.0, 1180.0)+50
		var y := fposmod(i*97.0 + time*(7.0+(i%4)*2), 520.0)+115
		draw_circle(Vector2(x,y), 1.0+(i%3)*0.45, Color(0.9,0.78,0.58,0.12))

func _draw_hud() -> void:
	draw_rect(Rect2(0,0,1280,94), Color(0.025,0.022,0.03,0.94))
	draw_line(Vector2(32,91), Vector2(1248,91), Color(0.64,0.47,0.29,0.52), 1)
	var episode: Dictionary = STORY_CATALOG.episode_for_level(level)
	var season_number := int(episode.get("season_number", 1))
	var episode_number := int(episode.get("number", 1))
	draw_string(ThemeDB.fallback_font, Vector2(40,36), "SEASON %02d  /  %s" % [season_number, str(episode.get("season_title", ""))], HORIZONTAL_ALIGNMENT_LEFT, 405, 13, Color("#ead2a7"))
	draw_string(ThemeDB.fallback_font, Vector2(40,64), "EPISODE %02d / 07   %s" % [episode_number, str(episode["title"])], HORIZONTAL_ALIGNMENT_LEFT, 410, 10, Color("#c1ac8d"))
	var objective_panel := Rect2(472,16,438,62)
	_draw_rounded_panel(objective_panel, Color(0.06,0.065,0.078,0.72), Color(0.66,0.55,0.40,0.25), 9)
	draw_string(ThemeDB.fallback_font, Vector2(488,34), "TUJUAN", HORIZONTAL_ALIGNMENT_LEFT, 100, 8, Color("#c6a978"))
	draw_multiline_string(ThemeDB.fallback_font, Vector2(488,49), str(episode.get("objective", "")), HORIZONTAL_ALIGNMENT_LEFT, 406, 9, 11, Color("#e0d7c9"))
	draw_rect(Rect2(924,22,1,48), Color(0.66,0.55,0.40,0.32))
	var progress_count := diary_found.size()
	var progress_total := 7
	var progress_label := "DIARI"
	if level >= 4:
		var clues: Array = episode.get("clues", [])
		progress_count = campaign_clues.size()
		progress_total = maxi(1, clues.size())
		progress_label = "PETUNJUK"
	draw_string(ThemeDB.fallback_font, Vector2(946,34), "%s   %02d / %02d" % [progress_label, progress_count, progress_total], HORIZONTAL_ALIGNMENT_LEFT, 208, 12, Color("#e1d1b4"))
	draw_rect(Rect2(946,48,208,5), Color("#40382f"))
	draw_rect(Rect2(946,48,208.0*float(progress_count)/float(progress_total),5), Color("#d2a66a"))
	draw_string(ThemeDB.fallback_font, Vector2(1167,35), "SFX" if audio_enabled else "OFF", HORIZONTAL_ALIGNMENT_LEFT, 44, 9, Color("#d2b887"))
	draw_rect(Rect2(0,650,1280,70), Color(0.02,0.018,0.024,0.97))
	draw_line(Vector2(32,650), Vector2(1248,650), Color(0.64,0.47,0.29,0.35), 1)
	var hint := _controls_hint()
	draw_string(ThemeDB.fallback_font, Vector2(40,692), hint, HORIZONTAL_ALIGNMENT_LEFT, 1120, 12, Color("#b9aa95"))
	draw_string(ThemeDB.fallback_font, Vector2(1114,624), "LENTERA  %s" % ("ON" if lantern_on else "OFF"), HORIZONTAL_ALIGNMENT_RIGHT, 94, 9, Color("#d2b887" if lantern_on else "#786b60"))
	draw_circle(Vector2(1200,682), 12, Color(0.82,0.64,0.38,0.1 if lantern_on else 0.025))
	draw_circle(Vector2(1200,682), 6, Color("#e4c58e") if lantern_on else Color("#574e47"))
	if level in [2, 3]:
		draw_string(ThemeDB.fallback_font, Vector2(1005,620), shadow_state, HORIZONTAL_ALIGNMENT_RIGHT, 90, 10, Color("#bd8d89" if shadow_state == "CHASE" else "#b6a78f"))
		draw_rect(Rect2(1108,614,100,5), Color("#393034"))
		var danger := maxf(shadow_alert, 0.88 if shadow_state == "CHASE" else 0.52 if shadow_state == "ALERT" else 0.22 if shadow_state == "SEARCH" else 0.0)
		draw_rect(Rect2(1108,614,100.0*clampf(danger,0.0,1.0),5), Color("#bd6964"))
	if message_timer > 0:
		var panel := Rect2(210,550,860,76)
		if touch_ui:
			panel = Rect2(290,420,680,72)
		_draw_rounded_panel(panel, Color(0.035,0.028,0.038,0.93), Color(0.78,0.61,0.39,0.48), 10)
		draw_rect(Rect2(panel.position.x + 1,panel.position.y + 12,2,panel.size.y - 24), Color("#c69d65"))
		draw_multiline_string(ThemeDB.fallback_font, Vector2(panel.position.x+22,panel.position.y+29), message, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x-44, 13, 2, Color("#e4d5bd"))
	if level == 1 and note_hint and not music_solved:
		_draw_rounded_panel(Rect2(470,130,340,76), Color(0.035,0.028,0.038,0.94), Color(0.78,0.61,0.39,0.48), 10)
		draw_string(ThemeDB.fallback_font, Vector2(500,160), "POLA KOTAK MUSIK", HORIZONTAL_ALIGNMENT_LEFT, 280, 13, Color("#d8bc8c"))
		draw_string(ThemeDB.fallback_font, Vector2(500,188), "1 - 3 - 2 - 1", HORIZONTAL_ALIGNMENT_LEFT, 280, 20, Color("#f1d8a8"))
	if level == 3:
		draw_string(ThemeDB.fallback_font, Vector2(475,250), "INGATAN: %s" % str(attic_input), HORIZONTAL_ALIGNMENT_CENTER, 330, 15, Color("#e8d5b2"))
	if touch_ui:
		_draw_touch_controls()

func _draw_touch_controls() -> void:
	var pause_center: Vector2 = TOUCH_PAUSE_CENTER
	draw_circle(pause_center, 26, Color(0.04,0.035,0.04,0.78))
	draw_arc(pause_center, 25, 0, TAU, 40, Color(0.84,0.72,0.54,0.76), 2)
	draw_line(pause_center + Vector2(-5,-9), pause_center + Vector2(-5,9), Color("#ead2a7"), 3)
	draw_line(pause_center + Vector2(5,-9), pause_center + Vector2(5,9), Color("#ead2a7"), 3)
	draw_circle(TOUCH_JOYSTICK_CENTER, 72, Color(0.04,0.035,0.04,0.58))
	draw_arc(TOUCH_JOYSTICK_CENTER, 68, 0, TAU, 56, Color(0.84,0.72,0.54,0.56), 2)
	draw_circle(TOUCH_JOYSTICK_CENTER + touch_vector * TOUCH_JOYSTICK_TRAVEL, 30, Color(0.78,0.65,0.48,0.38))
	_draw_touch_button(TOUCH_ACTION_CENTERS["breath"], "B", true)
	_draw_touch_button(TOUCH_ACTION_CENTERS["lantern"], "L")
	_draw_touch_button(TOUCH_ACTION_CENTERS["hide"], "H")
	_draw_touch_button(TOUCH_ACTION_CENTERS["turn_left"], "Q", false, 38)
	_draw_touch_button(TOUCH_ACTION_CENTERS["turn_right"], "R", false, 38)
	_draw_touch_button(TOUCH_ACTION_CENTERS["interact"], "E", true)
	_draw_touch_puzzle_keypad()

func _touch_puzzle_button_count() -> int:
	if not touch_ui:
		return 0
	if level == 1 and note_hint and not music_solved:
		return 3
	if level == 3 and not level3_complete:
		return 7
	if level >= 4 and not campaign_puzzle_solved:
		var mechanic := str(STORY_CATALOG.episode_for_level(level).get("mechanic", "sequence"))
		if mechanic in ["sequence", "choice"]:
			return 3
		if mechanic == "timing":
			return 1
	return 0

func _touch_number_button_rect(number: int) -> Rect2:
	var count := _touch_puzzle_button_count()
	if number < 1 or number > count:
		return Rect2()
	if count == 7:
		return Rect2(364.0 + float(number - 1) * 69.0, 568.0, 58.0, 56.0)
	if count == 1:
		return Rect2(598.0, 568.0, 84.0, 56.0)
	return Rect2(486.0 + float(number - 1) * 108.0, 568.0, 92.0, 56.0)

func _touch_number_at(pointer_position: Vector2) -> int:
	for number in range(1, _touch_puzzle_button_count() + 1):
		if _touch_number_button_rect(number).has_point(pointer_position):
			return number
	return 0

func _draw_touch_puzzle_keypad() -> void:
	var count := _touch_puzzle_button_count()
	if count == 0:
		return
	var panel := Rect2(430, 520, 420, 124)
	if count == 7:
		panel = Rect2(315, 520, 570, 124)
	elif count == 1:
		panel = Rect2(564, 520, 152, 124)
	_draw_rounded_panel(panel, Color(0.025,0.022,0.031,0.90), Color(0.82,0.66,0.43,0.62), 13)
	var title := "KOTAK MUSIK" if level == 1 else "URUTAN INGATAN" if level == 3 else "PILIH INGATAN"
	if level >= 4:
		var mechanic := str(STORY_CATALOG.episode_for_level(level).get("mechanic", "sequence"))
		if mechanic == "timing":
			title = "TEKAN SAAT KILAU"
		elif mechanic == "sequence":
			title = "MASUKKAN URUTAN"
	draw_string(ThemeDB.fallback_font, panel.position + Vector2(14,20), title, HORIZONTAL_ALIGNMENT_LEFT, panel.size.x - 76.0, 9, Color("#cdbb9c"))
	var progress_text := ""
	if level == 1:
		progress_text = "%d / %d" % [music_input.size(), MUSIC_PATTERN.size()]
	elif level == 3:
		progress_text = "%d / 7" % attic_input.size()
	elif level >= 4 and str(STORY_CATALOG.episode_for_level(level).get("mechanic", "")) == "sequence":
		var pattern: Array = STORY_CATALOG.episode_for_level(level).get("pattern", [1, 2, 3])
		progress_text = "%d / %d" % [campaign_input.size(), pattern.size()]
	if not progress_text.is_empty():
		draw_string(ThemeDB.fallback_font, panel.position + Vector2(panel.size.x - 58.0,20), progress_text, HORIZONTAL_ALIGNMENT_RIGHT, 44, 9, Color("#dfc092"))
	for number in range(1, count + 1):
		_draw_number_button(number, _touch_number_button_rect(number))

func _draw_number_button(number: int, rect: Rect2) -> void:
	var pressed := number == touch_number_index
	var button_rect := rect
	if pressed:
		button_rect.position.y += 2.0
	else:
		_draw_rounded_panel(Rect2(rect.position + Vector2(0,3), rect.size), Color(0.012,0.010,0.014,0.92), Color(0.08,0.065,0.05,0.65), 22)
	var fill := Color(0.40,0.30,0.21,1.0) if pressed else Color(0.075,0.062,0.050,0.99)
	var outline := Color("#f0d09a") if pressed else Color("#bc9764")
	_draw_rounded_panel(button_rect, fill, Color(outline.r, outline.g, outline.b, 0.96), 22)
	draw_rect(Rect2(button_rect.position + Vector2(9,10), Vector2(2,button_rect.size.y - 20)), Color(outline.r,outline.g,outline.b,0.58))
	var font_size := 19 if rect.size.x >= 60.0 else 17
	draw_string(ThemeDB.fallback_font, Vector2(button_rect.position.x, button_rect.position.y + 36.0), str(number), HORIZONTAL_ALIGNMENT_CENTER, button_rect.size.x, font_size, Color("#f3dfbd"))

func _draw_touch_button(center: Vector2, label: String, emphasized: bool = false, radius: float = 42.0) -> void:
	var fill := Color(0.60,0.43,0.29,0.48) if emphasized else Color(0.04,0.035,0.04,0.74)
	var outline := Color("#dfc092") if emphasized else Color(0.84,0.72,0.54,0.68)
	var label_color := Color("#f3dfbd") if emphasized else Color("#ead2a7")
	draw_circle(center, radius, fill)
	draw_arc(center, radius, 0, TAU, 48, outline, 2)
	draw_string(ThemeDB.fallback_font, center + Vector2(-8,6), label, HORIZONTAL_ALIGNMENT_LEFT, 24, 16, label_color)

func _draw_boot() -> void:
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.012,0.01,0.018,0.28))
	var pulse := 0.55 + 0.45 * sin(time * 1.8) * sin(time * 1.8)
	var center := Vector2(640, 330)
	for i in range(6):
		var radius := 40.0 + i * 30.0 + sin(time * 0.7 + i * 0.25) * 4.0
		draw_arc(center, radius, 0.12 + i * 0.08, TAU - 0.12 - i * 0.08, 80, Color(0.84,0.68,0.44,(0.045 + pulse * 0.025) * _ui_reveal()), 1.2)
	draw_circle(center, 48.0 + pulse * 5.0, Color(0.87,0.67,0.39,0.11 + pulse * 0.06))
	draw_arc(center, 32.0 + pulse * 3.0, 0, TAU, 64, Color("#ead2a7"), 1.5)
	draw_line(center + Vector2(-82,0), center + Vector2(82,0), Color(0.88,0.72,0.49,0.45), 1)
	draw_line(center + Vector2(0,-82), center + Vector2(0,82), Color(0.88,0.72,0.49,0.45), 1)
	draw_circle(center, 8, Color("#fff0ce"))
	var title_alpha := _ui_reveal()
	draw_string(ThemeDB.fallback_font, Vector2(0,530), "ECHOES OF THE ATTIC", HORIZONTAL_ALIGNMENT_CENTER, 1280, 26, Color(0.92,0.84,0.68,title_alpha))
	draw_string(ThemeDB.fallback_font, Vector2(0,562), "G E M A   D I   L O T E N G", HORIZONTAL_ALIGNMENT_CENTER, 1280, 11, Color(0.78,0.67,0.52,title_alpha * 0.82))
	if boot_timer < 2.3:
		draw_string(ThemeDB.fallback_font, Vector2(0,650), "TEKAN TOMBOL APA SAJA  /  SENTUH LAYAR", HORIZONTAL_ALIGNMENT_CENTER, 1280, 10, Color(0.84,0.76,0.64,(0.5 + pulse * 0.3) * title_alpha))

func _draw_loading() -> void:
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.012,0.01,0.018,0.48))
	var reveal := _ui_reveal()
	var center := Vector2(640,290)
	draw_circle(center, 112 + sin(time * 1.1) * 4.0, Color(0.83,0.65,0.42,0.035))
	draw_arc(center, 86, 0, TAU, 80, Color(0.78,0.59,0.36,0.25), 1)
	for i in range(12):
		var angle := TAU * float(i) / 12.0 + time * 0.42
		var radius := 76.0
		var phase := fposmod(time * 1.5 - float(i) / 12.0, 1.0)
		var dot_color := Color(0.92,0.75,0.49,0.18 + (1.0 - phase) * 0.62)
		draw_circle(center + Vector2.RIGHT.rotated(angle) * radius, 2.0 if i % 3 == 0 else 1.3, dot_color)
	var card := Rect2(370,446 + (1.0 - reveal) * 10.0, 540, 166)
	_draw_rounded_panel(card, Color(0.028,0.025,0.038,0.84), Color(0.78,0.60,0.38,0.35 * reveal), 16)
	draw_string(ThemeDB.fallback_font, Vector2(0,525), "MENYIAPKAN KENANGAN", HORIZONTAL_ALIGNMENT_CENTER, 1280, 18, Color(0.90,0.81,0.66,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,551), "MENYIAPKAN RUANG DAN GEMA...", HORIZONTAL_ALIGNMENT_CENTER, 1280, 10, Color(0.64,0.58,0.51,reveal))
	var eased_progress := loading_progress * loading_progress * (3.0 - 2.0 * loading_progress)
	_draw_rounded_panel(Rect2(445,574,390,8), Color(0.18,0.16,0.17,0.9), Color(0.66,0.54,0.38,0.32), 4)
	draw_rect(Rect2(447,576,386.0 * eased_progress,4), Color(0.84,0.69,0.46,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,605), "SENTUH ATAU TEKAN TOMBOL UNTUK MELANJUTKAN", HORIZONTAL_ALIGNMENT_CENTER, 1280, 9, Color(0.72,0.66,0.57,0.8 * reveal))

func _draw_menu() -> void:
	var reveal := _ui_reveal()
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.008,0.010,0.018,0.38))
	_draw_rounded_panel(Rect2(42,42,1196,636), Color(0.018,0.028,0.045,0.54), Color(0.47,0.82,0.88,0.58 * reveal), 22)
	var crest := Vector2(505,470 + sin(time * 0.62) * 5.0)
	for i in range(4):
		var radius := 48.0 + i * 25.0 + sin(time * 0.5 + float(i) * 0.35) * 2.0
		draw_arc(crest, radius, 0.12 + i * 0.08, TAU - 0.12 - i * 0.08, 96, Color(0.84,0.66,0.40,(0.16 - i * 0.018) * reveal), 1)
	for i in range(8):
		var angle := TAU * float(i) / 8.0 + time * 0.025
		var inner := crest + Vector2.RIGHT.rotated(angle) * 42.0
		var outer := crest + Vector2.RIGHT.rotated(angle) * 116.0
		draw_line(inner, outer, Color(0.88,0.71,0.46,0.12 * reveal), 1)
	draw_circle(crest, 28 + sin(time * 1.3) * 2.0, Color(0.91,0.69,0.41,0.11 * reveal))
	draw_arc(crest, 32 + sin(time * 1.3) * 2.0, 0, TAU, 64, Color(0.91,0.76,0.53,0.78 * reveal), 1.4)
	draw_circle(crest + Vector2(-8,-4), 2.5, Color(0.90,0.77,0.90,0.9 * reveal))
	draw_circle(crest + Vector2(8,-4), 2.5, Color(0.90,0.77,0.90,0.9 * reveal))
	draw_string(ThemeDB.fallback_font, Vector2(112,225), "PETUALANGAN FANTASI  •  UNTUK SEMUA USIA", HORIZONTAL_ALIGNMENT_LEFT, 470, 11, Color("#9fe4df") * Color(1,1,1,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(108,279), "ECHOES", HORIZONTAL_ALIGNMENT_LEFT, 500, 46, Color("#fff4d8") * Color(1,1,1,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(110,325), "OF THE ATTIC", HORIZONTAL_ALIGNMENT_LEFT, 500, 24, Color("#ffd487") * Color(1,1,1,reveal))
	draw_line(Vector2(112,348), Vector2(535,348), Color("#71d7d1") * Color(1,1,1,0.62 * reveal), 2)
	draw_string(ThemeDB.fallback_font, Vector2(112,382), "G E M A   D I   L O T E N G", HORIZONTAL_ALIGNMENT_LEFT, 450, 11, Color("#b8ded4") * Color(1,1,1,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(112,442), "Setiap ingatan meninggalkan gema.", HORIZONTAL_ALIGNMENT_LEFT, 480, 15, Color("#fff0d5") * Color(1,1,1,reveal))
	draw_multiline_string(ThemeDB.fallback_font, Vector2(112,470), "Jelajahi perlahan. Berhenti dan tarik\nnapas kapan saja. Cahaya menunggumu.", HORIZONTAL_ALIGNMENT_LEFT, 328, 11, 18, Color("#d0dce5") * Color(1,1,1,reveal))
	var maya_glow := Vector2(540,500)
	draw_circle(maya_glow, 64 + sin(time * 1.3) * 5.0, Color(0.91,0.67,0.39,0.07 * reveal))
	_draw_maya_sprite(Vector2(540,652), Vector2(165,224), time * 2.1, sin(time * 0.65) * 0.018, Color(1.0,0.98,0.91,reveal))
	_draw_rounded_panel(Rect2(650,286,520,342), Color("#101b2c") * Color(1,1,1,0.91), Color("#7bded7") * Color(1,1,1,0.58 * reveal), 18)
	draw_string(ThemeDB.fallback_font, Vector2(690,323), "PILIH PETUALANGAN", HORIZONTAL_ALIGNMENT_LEFT, 360, 11, Color("#b8ece5") * Color(1,1,1,reveal))
	var labels := ["MULAI PERJALANAN", "SEASON & EPISODE", "PENGATURAN", "KELUAR"]
	var menu_colors := [Color("#65d6c6"), Color("#89c6ff"), Color("#ffd278"), Color("#f29cb6")]
	for i in range(labels.size()):
		var row := Rect2(680,344 + i * 48,450,42)
		var selection_strength := clampf(1.0 - absf(menu_choice_visual - float(i)), 0.0, 1.0)
		var accent: Color = menu_colors[i]
		_draw_rounded_panel(row, accent * Color(1,1,1,(0.06 + selection_strength * 0.22) * reveal), accent * Color(1,1,1,(0.18 + selection_strength * 0.72) * reveal), 12)
		var label_color := Color("#bac8d6").lerp(Color("#fff8e6"), selection_strength) * Color(1,1,1,reveal)
		draw_circle(Vector2(704,row.position.y + 21), 4.0 + selection_strength * 1.5, accent * Color(1,1,1,(0.48 + selection_strength * 0.52) * reveal))
		draw_string(ThemeDB.fallback_font, Vector2(727,row.position.y+28), labels[i], HORIZONTAL_ALIGNMENT_LEFT, 340, 13, label_color)
	draw_string(ThemeDB.fallback_font, Vector2(690,565), "PANAH / W S   PILIH     ENTER / SENTUH   KONFIRMASI", HORIZONTAL_ALIGNMENT_LEFT, 455, 9, Color(0.68,0.62,0.55,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(690,590), "AUDIO %s  •  NARASI %s  •  DUNIA 2D" % ["ON" if audio_enabled else "OFF", "ON" if narration_enabled else "OFF"], HORIZONTAL_ALIGNMENT_LEFT, 455, 10, Color("#b7ded8") * Color(1,1,1,reveal))
	draw_line(Vector2(80,646), Vector2(1200,646), Color("#70c9cc") * Color(1,1,1,0.42 * reveal), 1)
	draw_string(ThemeDB.fallback_font, Vector2(0,675), "ECHOES OF THE ATTIC     /     SEBUAH KISAH TENTANG CAHAYA DAN INGATAN", HORIZONTAL_ALIGNMENT_CENTER, 1280, 9, Color(0.62,0.57,0.51,reveal))

func _draw_season_browser(completed: bool) -> void:
	var reveal := _ui_reveal()
	var season: Dictionary = STORY_CATALOG.season_at(season_browser_index)
	var episodes: Array = season.get("episodes", [])
	var palette: Array = season.get("palette", ["#25303d", "#637e8d", "#e8c17e"])
	var season_accent := Color(str(palette[2]))
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.008,0.007,0.012,0.76))
	var panel := Rect2(58,54,1164,612)
	_draw_rounded_panel(panel, Color(0.018,0.022,0.035,0.985), Color(season_accent.r,season_accent.g,season_accent.b,0.56*reveal), 22)
	draw_rect(Rect2(78,72,1124,4), Color(season_accent.r,season_accent.g,season_accent.b,0.74*reveal))
	draw_string(ThemeDB.fallback_font, Vector2(104,101), "JURNAL PERJALANAN", HORIZONTAL_ALIGNMENT_LEFT, 300, 10, Color(season_accent.r,season_accent.g,season_accent.b,reveal))
	var show_complete := completed and season_completed
	var finished_episode: Dictionary = STORY_CATALOG.episode_for_level(level)
	var title := "KAMPANYE SELESAI" if show_complete and level == TOTAL_CAMPAIGN_EPISODES else "SEASON %02d SELESAI" % int(finished_episode.get("season_number", 1)) if show_complete else "ARSIP SEASON & EPISODE"
	draw_string(ThemeDB.fallback_font, Vector2(104,133), title, HORIZONTAL_ALIGNMENT_LEFT, 580, 23, Color("#f4ead8", reveal))
	var previous_hovered := pointer_hover_control == "season_previous"
	var next_hovered := pointer_hover_control == "season_next"
	var previous_rect := Rect2(1068,85,48,42)
	var next_rect := Rect2(1124,85,48,42)
	_draw_rounded_panel(previous_rect, Color(0.15,0.16,0.20,0.96), Color(season_accent.r,season_accent.g,season_accent.b,(0.44+0.38*float(previous_hovered))*reveal), 10)
	_draw_rounded_panel(next_rect, Color(0.15,0.16,0.20,0.96), Color(season_accent.r,season_accent.g,season_accent.b,(0.44+0.38*float(next_hovered))*reveal), 10)
	draw_string(ThemeDB.fallback_font, Vector2(1068,114), "‹", HORIZONTAL_ALIGNMENT_CENTER, 48, 23, Color("#f5ead8", reveal))
	draw_string(ThemeDB.fallback_font, Vector2(1124,114), "›", HORIZONTAL_ALIGNMENT_CENTER, 48, 23, Color("#f5ead8", reveal))
	draw_string(ThemeDB.fallback_font, Vector2(1014,112), "%02d / %02d" % [season_browser_index + 1, STORY_CATALOG.SEASONS.size()], HORIZONTAL_ALIGNMENT_CENTER, 54, 10, Color("#c6beb2", reveal))
	var season_title := "SEASON %02d  /  %s" % [int(season["number"]), str(season["title"])]
	draw_string(ThemeDB.fallback_font, Vector2(104,166), season_title, HORIZONTAL_ALIGNMENT_LEFT, 760, 19, Color("#f0dfc3", reveal))
	draw_string(ThemeDB.fallback_font, Vector2(104,187), str(season["subtitle"]), HORIZONTAL_ALIGNMENT_LEFT, 760, 10, Color("#aeb4bc", reveal))
	if show_complete:
		draw_string(ThemeDB.fallback_font, Vector2(720,133), "PEMAHAMAN %d%%  •  WAKTU %s" % [understanding_score, _format_play_time(active_play_seconds)], HORIZONTAL_ALIGNMENT_RIGHT, 300, 10, Color(season_accent.r,season_accent.g,season_accent.b,reveal))
	draw_line(Vector2(96,199), Vector2(1184,199), Color(season_accent.r,season_accent.g,season_accent.b,0.28*reveal), 1)
	var selected_episode: Dictionary = episodes[clampi(episode_browser_index, 0, episodes.size() - 1)]
	var selected_episode_number := int(selected_episode.get("number", episode_browser_index + 1))
	var selected_environment := str(selected_episode.get("environment", "memory"))
	var cover_rect := Rect2(104,215,420,204)
	_draw_episode_cover(cover_rect, season_browser_index, selected_episode_number, selected_environment, palette)
	draw_string(ThemeDB.fallback_font, Vector2(104,442), "S%02d  /  EPISODE %02d   •   %s" % [int(season["number"]), selected_episode_number, str(selected_episode.get("level_name", ""))], HORIZONTAL_ALIGNMENT_LEFT, 420, 9, Color(season_accent.r,season_accent.g,season_accent.b,reveal))
	draw_multiline_string(ThemeDB.fallback_font, Vector2(104,464), str(selected_episode.get("summary", "")), HORIZONTAL_ALIGNMENT_LEFT, 420, 10, 14, Color("#e4dfd5", reveal))
	draw_string(ThemeDB.fallback_font, Vector2(104,520), "TUJUAN", HORIZONTAL_ALIGNMENT_LEFT, 90, 9, Color(season_accent.r,season_accent.g,season_accent.b,reveal))
	draw_multiline_string(ThemeDB.fallback_font, Vector2(104,537), str(selected_episode.get("objective", "")), HORIZONTAL_ALIGNMENT_LEFT, 420, 9, 12, Color("#b8bec6", reveal))
	draw_string(ThemeDB.fallback_font, Vector2(560,164), "DAFTAR EPISODE", HORIZONTAL_ALIGNMENT_LEFT, 300, 11, Color("#e9dfd1", reveal))
	var season_state := "SEASON SELESAI" if season_browser_index + 1 in completed_seasons else "7 BAB DAPAT DIMAINKAN"
	draw_string(ThemeDB.fallback_font, Vector2(850,164), season_state, HORIZONTAL_ALIGNMENT_RIGHT, 310, 9, Color("#9da9b3", reveal))
	for index in range(episodes.size()):
		var episode: Dictionary = episodes[index]
		var row := Rect2(560,180 + index * 50,600,46)
		var selected := index == episode_browser_index
		var row_fill := Color(0.11,0.13,0.17,0.98) if selected else Color(0.045,0.052,0.068,0.88)
		var outline_alpha := 0.84 if selected else 0.16
		_draw_rounded_panel(row, row_fill, Color(season_accent.r,season_accent.g,season_accent.b,outline_alpha*reveal), 9)
		if selected:
			draw_rect(Rect2(row.position + Vector2(1,9), Vector2(3,row.size.y-18)), Color(season_accent.r,season_accent.g,season_accent.b,0.88*reveal))
		draw_string(ThemeDB.fallback_font, row.position + Vector2(13,28), "%02d" % (index + 1), HORIZONTAL_ALIGNMENT_LEFT, 30, 12, Color(season_accent.r,season_accent.g,season_accent.b,reveal))
		draw_string(ThemeDB.fallback_font, row.position + Vector2(49,21), str(episode.get("title", "")), HORIZONTAL_ALIGNMENT_LEFT, 365, 11, Color("#f0e7d9" if selected else "#d6d1c8", reveal))
		draw_string(ThemeDB.fallback_font, row.position + Vector2(49,36), str(episode.get("level_name", "")), HORIZONTAL_ALIGNMENT_LEFT, 370, 8, Color("#aab1ba", reveal))
		var episode_level := STORY_CATALOG.global_level(season_browser_index, index)
		var episode_status := _episode_status_label(episode_level)
		var status_color := Color("#a8c9a0", reveal) if episode_status == "SELESAI" else Color(season_accent.r,season_accent.g,season_accent.b,reveal)
		var status_rect := Rect2(row.end.x-97,row.position.y+9,84,27)
		_draw_rounded_panel(status_rect, Color(status_color.r,status_color.g,status_color.b,0.10*reveal), Color(status_color.r,status_color.g,status_color.b,0.38*reveal), 8)
		draw_string(ThemeDB.fallback_font, status_rect.position + Vector2(0,18), episode_status, HORIZONTAL_ALIGNMENT_CENTER, status_rect.size.x, 8, status_color)
	draw_string(ThemeDB.fallback_font, Vector2(560,551), "PILIH BAB UNTUK MELIHAT RINGKASAN DAN TUJUAN", HORIZONTAL_ALIGNMENT_LEFT, 600, 9, Color("#8e9aa5", reveal))
	var continue_label := "MULAI  •  S%02d E%02d" % [int(season["number"]), selected_episode_number]
	var select_hovered := pointer_hover_control == "season_select"
	var select_rect := Rect2(104,578,420,48)
	_draw_rounded_panel(select_rect, Color(season_accent.r,season_accent.g,season_accent.b,(0.30 if select_hovered else 0.18)*reveal), Color(season_accent.r,season_accent.g,season_accent.b,(0.94 if select_hovered else 0.62)*reveal), 11)
	draw_string(ThemeDB.fallback_font, select_rect.position + Vector2(0,30), continue_label, HORIZONTAL_ALIGNMENT_CENTER, select_rect.size.x, 12, Color("#f3ead7", reveal))
	var back_hovered := pointer_hover_control == "season_back"
	var back_rect := Rect2(1000,578,170,42)
	_draw_rounded_panel(back_rect, Color(0.13,0.15,0.18,(0.82+0.1*float(back_hovered))*reveal), Color(0.62,0.68,0.72,(0.30+0.28*float(back_hovered))*reveal), 10)
	draw_string(ThemeDB.fallback_font, back_rect.position + Vector2(0,26), "KEMBALI", HORIZONTAL_ALIGNMENT_CENTER, back_rect.size.x, 10, Color("#d4d7d8", reveal))
	draw_string(ThemeDB.fallback_font, Vector2(560,602), "W / S PILIH BAB     •     A / D GANTI SEASON", HORIZONTAL_ALIGNMENT_LEFT, 430, 9, Color("#89949e", reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,689), "ENTER MAIN   •   ESC KEMBALI   •   PILIH BAB UNTUK MEMBACA DETAIL", HORIZONTAL_ALIGNMENT_CENTER, 1140, 9, Color("#aeb4ba", reveal))

func _draw_episode_cover(rect: Rect2, season_index: int, episode_number: int, environment: String, palette: Array) -> void:
	var deep := Color(str(palette[0]))
	var mid := Color(str(palette[1]))
	var accent := Color(str(palette[2]))
	draw_set_transform(rect.position, 0.0, rect.size / Vector2(420,204))
	draw_rect(Rect2(0,0,420,204), deep)
	draw_rect(Rect2(0,0,420,132), deep.lerp(mid,0.27))
	draw_circle(Vector2(330,55), 40, Color(accent.r,accent.g,accent.b,0.11))
	draw_circle(Vector2(330,55), 21, Color(accent.r,accent.g,accent.b,0.66))
	for star in range(24):
		var sx := 18.0 + float(posmod(star*73 + episode_number*29, 390))
		var sy := 14.0 + float(posmod(star*41 + season_index*17, 112))
		draw_circle(Vector2(sx,sy), 0.8 + float(star%3)*0.35, Color(0.92,0.91,0.82,0.18 + float(star%4)*0.035))
	draw_rect(Rect2(0,132,420,72), Color(deep.r*0.38,deep.g*0.38,deep.b*0.42))
	var environment_lower := environment.to_lower()
	if environment_lower in ["house_foyer", "memory_corridor", "attic", "family_archive", "rain_garden", "photo_gallery", "porch_dawn"]:
		for x in [28,112,280,366]:
			draw_rect(Rect2(x,40,34,112), Color(deep.r*0.43,deep.g*0.44,deep.b*0.49,0.95))
			draw_rect(Rect2(x+5,50,24,78), Color(mid.r*0.54,mid.g*0.50,mid.b*0.48,0.44))
			draw_line(Vector2(x,151),Vector2(x+34,151),Color(accent.r,accent.g,accent.b,0.62),2)
		if environment_lower == "house_foyer":
			draw_rect(Rect2(170,112,80,38),Color("#493526"))
			draw_rect(Rect2(177,105,66,10),Color(accent.r,accent.g,accent.b,0.82))
			draw_circle(Vector2(210,99),9+sin(time*2.0)*1.5,Color(0.98,0.77,0.48,0.80))
			for note in range(4):
				draw_circle(Vector2(177+note*22,75-float(note%2)*9.0),2.0,accent)
		elif environment_lower == "memory_corridor":
			for arch in range(4):
				var inset := float(arch)*22.0
				draw_arc(Vector2(210,142),120.0-inset,PI,TAU,48,Color(accent.r,accent.g,accent.b,0.42-float(arch)*0.07),3)
				draw_line(Vector2(90+inset,142),Vector2(90+inset,184),mid,2)
				draw_line(Vector2(330-inset,142),Vector2(330-inset,184),mid,2)
		elif environment_lower == "porch_dawn":
			draw_circle(Vector2(210,69),43,Color(accent.r,accent.g,accent.b,0.25))
			draw_circle(Vector2(210,69),25,Color(accent.r,accent.g,accent.b,0.78))
			for ray in range(7):
				var ray_end := Vector2(210,69)+Vector2.RIGHT.rotated(float(ray)*PI/6.0-PI*0.5)*66.0
				draw_line(Vector2(210,69),ray_end,Color(accent.r,accent.g,accent.b,0.28),2)
		elif environment_lower == "rain_garden":
			draw_line(Vector2(214,149),Vector2(214,67),Color("#43372f"),8)
			for branch in range(6):
				var tip := Vector2(214,83) + Vector2.RIGHT.rotated(float(branch)*TAU/6.0)*65.0
				draw_line(Vector2(214,83),tip,mid,4)
				draw_circle(tip,17,Color(mid.r,mid.g,mid.b,0.74))
		elif environment_lower == "photo_gallery":
			for frame_index in range(3):
				var frame := Rect2(108+frame_index*74,59,48,47)
				draw_rect(frame,Color(accent.r,accent.g,accent.b,0.72),false,3)
				draw_circle(frame.position+Vector2(24,20),7,mid)
		elif environment_lower == "attic":
			draw_colored_polygon(PackedVector2Array([Vector2(139,151),Vector2(160,77),Vector2(181,151)]),Color(0.018,0.014,0.025,0.96))
			draw_circle(Vector2(160,115),3,accent)
		elif environment_lower == "family_archive":
			for shelf in range(3):
				draw_line(Vector2(52,82+shelf*30),Vector2(368,82+shelf*30),Color(accent.r,accent.g,accent.b,0.44),3)
				for book in range(9):
					draw_rect(Rect2(59+book*34,57+shelf*30,7,23),Color(mid.r,mid.g,mid.b,0.64))
		else:
			draw_rect(Rect2(185,65,50,88),Color(mid.r*0.62,mid.g*0.56,mid.b*0.49,0.95))
			draw_rect(Rect2(196,91,28,62),Color(accent.r,accent.g,accent.b,0.42))
	elif environment_lower in ["fog_station", "old_market", "keeper_house", "water_tower", "post_office", "tidal_tunnel", "lighthouse"]:
		if environment_lower == "fog_station":
			for x in [42,142,242,342]:
				draw_rect(Rect2(x,53,13,93),Color(mid.r*0.72,mid.g*0.72,mid.b*0.72))
				draw_arc(Vector2(x+6.5,58),30,PI,TAU,32,accent,3)
			draw_line(Vector2(26,158),Vector2(394,158),accent,2)
		elif environment_lower == "old_market":
			for stall in range(3):
				var sx := 42+stall*126
				draw_rect(Rect2(sx,85,104,63),Color(deep.r*0.52,deep.g*0.52,deep.b*0.52))
				draw_colored_polygon(PackedVector2Array([Vector2(sx-8,83),Vector2(sx+112,83),Vector2(sx+98,56),Vector2(sx+4,56)]),mid)
				draw_line(Vector2(sx,105),Vector2(sx+104,105),accent,2)
		elif environment_lower == "water_tower":
			draw_rect(Rect2(130,66,160,54),Color(mid.r*0.72,mid.g*0.74,mid.b*0.75))
			draw_arc(Vector2(210,66),80,PI,TAU,48,accent,3)
			draw_line(Vector2(148,117),Vector2(130,166),accent,5)
			draw_line(Vector2(272,117),Vector2(290,166),accent,5)
		elif environment_lower == "tidal_tunnel":
			for ring in range(4):
				draw_arc(Vector2(210,150),35+ring*36,PI,TAU,48,Color(mid.r,mid.g,mid.b,0.78-float(ring)*0.11),4)
			draw_line(Vector2(22,168),Vector2(398,168),Color(accent.r,accent.g,accent.b,0.62),2)
		else:
			var roof := PackedVector2Array([Vector2(105,100),Vector2(210,42),Vector2(315,100)])
			draw_colored_polygon(roof,Color(mid.r*0.76,mid.g*0.71,mid.b*0.65))
			draw_rect(Rect2(124,98,172,62),Color(mid.r*0.53,mid.g*0.48,mid.b*0.45))
			draw_rect(Rect2(190,119,40,41),Color(accent.r,accent.g,accent.b,0.56))
			if environment_lower == "post_office":
				for mail_slot in range(5):
					draw_rect(Rect2(143+mail_slot*27,111,18,13),Color(deep.r,deep.g,deep.b,0.88))
					draw_line(Vector2(145+mail_slot*27,115),Vector2(159+mail_slot*27,115),accent,1)
				draw_rect(Rect2(320,119,24,38),Color(accent.r,accent.g,accent.b,0.76))
			if environment_lower == "lighthouse":
				draw_rect(Rect2(194,30,32,116),Color(accent.r,accent.g,accent.b,0.84))
				draw_colored_polygon(PackedVector2Array([Vector2(188,32),Vector2(210,14),Vector2(232,32)]),accent)
				draw_polygon(PackedVector2Array([Vector2(210,38),Vector2(75,4),Vector2(85,16)]),PackedColorArray([Color(accent.r,accent.g,accent.b,0.20),Color(accent.r,accent.g,accent.b,0.02),Color(accent.r,accent.g,accent.b,0.02)]))
	elif environment_lower in ["midnight_library", "snow_village", "clock_garden", "forest_ravine", "cartographer_room", "light_crossroads", "dawn_chamber"]:
		if environment_lower == "snow_village":
			for tree in range(5):
				var tx := 34+tree*84
				draw_colored_polygon(PackedVector2Array([Vector2(tx,156),Vector2(tx+28,63),Vector2(tx+57,156)]),Color(mid.r*0.62,mid.g*0.74,mid.b*0.82,0.88))
				draw_line(Vector2(tx+3,135),Vector2(tx+54,135),Color(0.90,0.94,0.97,0.52),2)
			draw_colored_polygon(PackedVector2Array([Vector2(165,126),Vector2(210,83),Vector2(255,126)]),accent)
			draw_rect(Rect2(174,125,72,35),Color(mid.r*0.78,mid.g*0.82,mid.b*0.89))
		elif environment_lower == "clock_garden":
			draw_circle(Vector2(210,104),56,Color(accent.r,accent.g,accent.b,0.20))
			draw_arc(Vector2(210,104),45,0,TAU,64,accent,5)
			draw_line(Vector2(210,104),Vector2(210,70),Color("#f5e2bc"),3)
			draw_line(Vector2(210,104),Vector2(235,116),Color("#f5e2bc"),3)
		elif environment_lower == "forest_ravine":
			draw_colored_polygon(PackedVector2Array([Vector2(0,96),Vector2(126,118),Vector2(108,204),Vector2(0,204)]),Color(deep.r*0.40,deep.g*0.46,deep.b*0.40))
			draw_colored_polygon(PackedVector2Array([Vector2(294,116),Vector2(420,92),Vector2(420,204),Vector2(318,204)]),Color(deep.r*0.44,deep.g*0.48,deep.b*0.42))
			draw_line(Vector2(88,132),Vector2(332,132),accent,5)
			for rope_x in [116,184,252,320]: draw_line(Vector2(rope_x,132),Vector2(rope_x,163),mid,2)
		elif environment_lower == "midnight_library":
			for shelf in range(3):
				draw_line(Vector2(54,73+shelf*30),Vector2(366,73+shelf*30),Color(accent.r,accent.g,accent.b,0.60),3)
				for book in range(10): draw_rect(Rect2(60+book*29,48+shelf*30,6,22),Color(mid.r,mid.g,mid.b,0.76))
			draw_circle(Vector2(210,103),25,Color(accent.r,accent.g,accent.b,0.18))
			draw_arc(Vector2(210,103),22,0,TAU,40,accent,2)
		elif environment_lower == "cartographer_room":
			draw_rect(Rect2(100,56,220,96),Color(mid.r*0.52,mid.g*0.50,mid.b*0.45))
			draw_rect(Rect2(111,65,198,78),Color(accent.r,accent.g,accent.b,0.18))
			for route in range(4):
				var route_start := Vector2(122+float(route)*41.0,126.0-float(route%2)*43.0)
				var route_end := Vector2(148+float(route)*37.0,79.0+float(route%3)*13.0)
				draw_line(route_start,route_end,Color(accent.r,accent.g,accent.b,0.72),2)
				draw_circle(route_end,3,accent)
		elif environment_lower == "light_crossroads":
			draw_line(Vector2(210,68),Vector2(210,191),accent,7)
			draw_line(Vector2(66,132),Vector2(354,132),accent,7)
			draw_circle(Vector2(210,132),22,Color(accent.r,accent.g,accent.b,0.34))
		else:
			draw_circle(Vector2(210,102),55,Color(accent.r,accent.g,accent.b,0.18))
			draw_arc(Vector2(210,102),48,0,TAU,64,accent,3)
			draw_line(Vector2(210,52),Vector2(210,151),Color("#f6e8c6",0.52),1)
			draw_line(Vector2(160,102),Vector2(260,102),Color("#f6e8c6",0.52),1)
	else:
		draw_circle(Vector2(210,104),54,Color(accent.r,accent.g,accent.b,0.15))
		draw_arc(Vector2(210,104),48,0,TAU,64,accent,3)
	for shimmer in range(6):
		var px := fposmod(float(shimmer*79)+time*(8.0+shimmer),390.0)+15.0
		var py := 32.0+float(posmod(shimmer*37+episode_number*11,105))
		draw_circle(Vector2(px,py),1.1,Color(accent.r,accent.g,accent.b,0.44))
	draw_rect(Rect2(0,174,420,30),Color(0.012,0.016,0.025,0.78))
	draw_string(ThemeDB.fallback_font, Vector2(14,194), "SEASON %02d  /  EPISODE %02d" % [season_index+1, episode_number], HORIZONTAL_ALIGNMENT_LEFT, 270, 9, Color("#f3ead7"))
	draw_string(ThemeDB.fallback_font, Vector2(285,194), "2D  •  DIILUSTRASIKAN" , HORIZONTAL_ALIGNMENT_RIGHT, 120, 8, Color(accent.r,accent.g,accent.b,0.88))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _draw_memory_frame_corners(rect: Rect2, tint: Color, alpha: float, size: float = 20.0) -> void:
	var origins := [rect.position, Vector2(rect.end.x, rect.position.y), rect.end, Vector2(rect.position.x, rect.end.y)]
	var x_directions := [1.0, -1.0, -1.0, 1.0]
	var y_directions := [1.0, 1.0, -1.0, -1.0]
	var line_color := Color(tint.r, tint.g, tint.b, alpha)
	for corner in range(4):
		var origin: Vector2 = origins[corner]
		var x_dir: float = x_directions[corner]
		var y_dir: float = y_directions[corner]
		draw_line(origin + Vector2(x_dir * 4.0, y_dir * 2.0), origin + Vector2(x_dir * size, y_dir * 2.0), line_color, 1.2)
		draw_line(origin + Vector2(x_dir * 2.0, y_dir * 4.0), origin + Vector2(x_dir * 2.0, y_dir * size), line_color, 1.2)
		var jewel := origin + Vector2(x_dir * (size + 3.0), y_dir * (size + 3.0))
		draw_arc(jewel, 5.0, 0.0, TAU, 20, Color(line_color.r, line_color.g, line_color.b, alpha * 0.62), 1.0)
		draw_circle(jewel, 1.6, line_color)

func _draw_memory_echo(center: Vector2, phase: float, alpha: float) -> void:
	var bob := sin(phase) * 2.0
	var echo_color := Color(0.69, 0.79, 0.83, alpha)
	for halo in range(4, 0, -1):
		draw_circle(center + Vector2(0, bob - 18), 7.0 + halo * 6.0, Color(0.58, 0.74, 0.83, alpha * 0.025))
	draw_ellipse_shadow(center + Vector2(0, 8), 14, 4, alpha * 0.18)
	draw_colored_polygon(PackedVector2Array([center + Vector2(-11,bob-13),center + Vector2(-8,bob-32),center + Vector2(0,bob-38),center + Vector2(9,bob-30),center + Vector2(12,bob+5),center + Vector2(7,bob+9),center + Vector2(1,bob+2),center + Vector2(-5,bob+10),center + Vector2(-12,bob+5)]), Color(echo_color.r,echo_color.g,echo_color.b,alpha*0.32))
	draw_circle(center + Vector2(0,bob-29), 8.0, Color(echo_color.r,echo_color.g,echo_color.b,alpha*0.44))
	draw_arc(center + Vector2(0,bob-18), 18.0 + sin(phase*0.8)*1.4, 0.15, TAU-0.15, 32, Color(echo_color.r,echo_color.g,echo_color.b,alpha*0.4), 1.0)

func _draw_memory_maya(preview_rect: Rect2, index: int, selected: bool, reveal: float) -> void:
	var phase := time * 1.65 + float(index) * 1.27
	var foot := Vector2(preview_rect.end.x - 34.0, preview_rect.end.y - 5.0 + sin(phase) * 2.0)
	var glow_center := foot + Vector2(-14.0,-40.0)
	var glow_alpha := (0.11 if selected else 0.075) * reveal
	for halo in range(5, 0, -1):
		draw_circle(glow_center, 7.0 + float(halo) * 9.0 + sin(phase)*1.5, Color(1.0,0.72,0.42,glow_alpha * 0.12))
	if selected:
		_draw_memory_echo(Vector2(preview_rect.position.x + 41.0, preview_rect.end.y - 18.0), phase + PI, reveal)
	_draw_maya_sprite(foot, Vector2(58,78) if selected else Vector2(48,66), phase, sin(phase*0.55)*0.035, Color(1,1,1,reveal * (1.0 if selected else 0.82)), 1.0)
	for mote in range(4):
		var angle := phase * 0.7 + float(mote) * TAU / 4.0
		var mote_position := glow_center + Vector2.RIGHT.rotated(angle) * (17.0 + sin(phase+float(mote))*2.0)
		draw_circle(mote_position, 1.1 + float(mote % 2) * 0.6, Color(1.0,0.88,0.67,0.6*reveal))

func _draw_save_slots() -> void:
	var reveal := _ui_reveal()
	var shimmer := 0.55 + 0.45 * sin(time * 1.25)
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.008,0.007,0.012,0.48))
	for ring in range(8):
		var radius := 206.0 + float(ring) * 35.0 + sin(time*0.35+ring)*5.0
		draw_arc(Vector2(640,365), radius, 0.15, TAU-0.15, 84, Color(0.78,0.58,0.36,0.024), 1.0)
	for mote in range(36):
		var mote_x := 28.0 + fposmod(float(mote*127) + time*(3.0+float(mote%4)), 1224.0)
		var mote_y := 42.0 + fposmod(float(mote*67) - time*(5.0+float(mote%3)), 628.0)
		draw_circle(Vector2(mote_x,mote_y), 0.8+float(mote%3)*0.35, Color(0.89,0.75,0.56,0.16*reveal))
	var outer_frame := Rect2(34,30,1212,660)
	_draw_rounded_panel(outer_frame, Color(0.015,0.018,0.029,0.28), Color(0.78,0.60,0.39,0.32*reveal), 28)
	_draw_memory_frame_corners(outer_frame.grow(-10), Color(0.91,0.73,0.48), 0.50*reveal, 26)
	_draw_rounded_panel(Rect2(48,52,1184,616), Color(0.014,0.019,0.031,0.91), Color(0.87,0.70,0.45,(0.48+shimmer*0.12)*reveal), 22)
	_draw_memory_frame_corners(Rect2(58,62,1164,596), Color(0.91,0.73,0.48), 0.46*reveal, 22)
	draw_line(Vector2(90,78),Vector2(595,78),Color(0.82,0.65,0.42,0.62*reveal),1)
	draw_line(Vector2(685,78),Vector2(1190,78),Color(0.82,0.65,0.42,0.62*reveal),1)
	draw_circle(Vector2(640,78),12,Color(0.88,0.67,0.39,0.12*reveal))
	draw_arc(Vector2(640,78),9,0,TAU,40,Color(0.91,0.74,0.49,0.82*reveal),1.2)
	draw_circle(Vector2(640,78),2.4,Color(1.0,0.83,0.57,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,116), "ARSIP MEMORI", HORIZONTAL_ALIGNMENT_CENTER, 1280, 25, Color(0.98,0.89,0.72,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,145), "Tiga jejak perjalanan tersimpan di sini. Pilih satu memori untuk melanjutkan kisah.", HORIZONTAL_ALIGNMENT_CENTER, 1280, 11, Color(0.76,0.78,0.80,reveal))
	draw_line(Vector2(98,163),Vector2(1182,163),Color(0.77,0.58,0.37,0.22*reveal),1)
	for index in range(SAVE_SLOT_COUNT):
		var card := Rect2(65.0 + index * 390.0, 184.0, 370.0, 416.0)
		var selected := index == selected_save_slot
		var pulse := 0.5 + 0.5 * sin(time * 2.0 + float(index))
		var outline := Color(0.93,0.72,0.45,(0.80+pulse*0.15)*reveal) if selected else Color(0.72,0.58,0.39,0.43*reveal)
		_draw_rounded_panel(card.grow(3), Color(0.49,0.34,0.20,0.10*reveal) if selected else Color(0.0,0.0,0.0,0.0), Color(0.91,0.69,0.42,(0.17+pulse*0.08)*reveal), 18)
		_draw_rounded_panel(card, Color(0.027,0.027,0.038,0.96), outline, 16)
		_draw_memory_frame_corners(card.grow(-5), Color(0.87,0.69,0.45), (0.58 if selected else 0.32)*reveal, 15)
		var data: Dictionary = save_slots[index]
		var occupied := bool(data.get("occupied", false))
		var valid := bool(data.get("valid", true))
		var cover_level := clampi(int(data.get("level", 1)), 1, TOTAL_CAMPAIGN_EPISODES) if occupied and valid else 1
		var cover_episode: Dictionary = STORY_CATALOG.episode_for_level(cover_level)
		var cover_season: Dictionary = STORY_CATALOG.season_at(int(cover_episode.get("season_index", 0)))
		draw_string(ThemeDB.fallback_font, card.position + Vector2(18,30), "MEMORI %02d" % (index + 1), HORIZONTAL_ALIGNMENT_LEFT, 240, 15, Color(0.97,0.84,0.63,reveal))
		draw_string(ThemeDB.fallback_font, card.position + Vector2(276,27), "DIPILIH" if selected else "", HORIZONTAL_ALIGNMENT_RIGHT, 76, 8, Color(0.96,0.78,0.53,reveal))
		var preview_rect := Rect2(card.position + Vector2(18,42), Vector2(334,188))
		_draw_rounded_panel(preview_rect.grow(4), Color(0.05,0.045,0.048,0.98), Color(0.82,0.63,0.41,(0.62 if selected else 0.40)*reveal), 8)
		var preview: Texture2D = save_previews[index]
		if preview != null:
			draw_texture_rect(preview, preview_rect, false)
		else:
			var cover_palette: Array = cover_season.get("palette", ["#283047", "#a97d58", "#d5b988"])
			_draw_episode_cover(preview_rect, int(cover_episode.get("season_index",0)), int(cover_episode.get("number",1)), str(cover_episode.get("environment","house_foyer")), cover_palette)
			if not occupied:
				draw_rect(Rect2(preview_rect.position.x,preview_rect.position.y+preview_rect.size.y-28,preview_rect.size.x,28),Color(0.01,0.012,0.02,0.76))
				draw_string(ThemeDB.fallback_font, Vector2(preview_rect.position.x,preview_rect.end.y-9), "KISAH BARU MENUNGGU", HORIZONTAL_ALIGNMENT_CENTER, preview_rect.size.x, 9, Color("#f0dfc3",reveal))
			elif not valid:
				draw_rect(preview_rect,Color(0.06,0.025,0.03,0.82))
				draw_string(ThemeDB.fallback_font, Vector2(preview_rect.position.x,preview_rect.get_center().y+4), "DATA TIDAK DAPAT DIBACA", HORIZONTAL_ALIGNMENT_CENTER, preview_rect.size.x, 10, Color("#e6a39b",reveal))
		draw_rect(preview_rect, Color(0.84,0.68,0.46,(0.72 if selected else 0.52)*reveal), false, 1)
		_draw_memory_maya(preview_rect, index, selected, reveal)
		if not occupied:
			draw_string(ThemeDB.fallback_font, card.position + Vector2(18,253), "MEMORI KOSONG", HORIZONTAL_ALIGNMENT_LEFT, 320, 13, Color(0.83,0.73,0.58,reveal))
			draw_string(ThemeDB.fallback_font, card.position + Vector2(18,273), "Pilih untuk memulai perjalanan baru.", HORIZONTAL_ALIGNMENT_LEFT, 330, 10, Color(0.65,0.61,0.55,reveal))
		elif not valid:
			draw_string(ThemeDB.fallback_font, card.position + Vector2(18,253), "DATA MEMORI BERMASALAH", HORIZONTAL_ALIGNMENT_LEFT, 330, 12, Color("#d28c80",reveal))
			draw_string(ThemeDB.fallback_font, card.position + Vector2(18,273), str(data.get("error", "Tidak dapat membaca progress.")), HORIZONTAL_ALIGNMENT_LEFT, 330, 9, Color(0.73,0.62,0.57,reveal))
		else:
			var saved_level := clampi(int(data.get("level", 1)), 1, TOTAL_CAMPAIGN_EPISODES)
			var episode: Dictionary = STORY_CATALOG.episode_for_level(saved_level)
			draw_string(ThemeDB.fallback_font, card.position + Vector2(18,253), "S%02d E%02d  |  %s" % [int(episode["season_number"]), int(episode["number"]), str(episode["title"])], HORIZONTAL_ALIGNMENT_LEFT, 334, 11, Color(0.93,0.79,0.58,reveal))
			var understanding_text := "%d%%" % int(data.get("understanding", 0)) if bool(data.get("season_completed", false)) else "BELUM SELESAI"
			draw_string(ThemeDB.fallback_font, card.position + Vector2(18,273), "DIARI  %02d / 07   •   PEMAHAMAN  %s" % [int(data.get("diary_count", 0)), understanding_text], HORIZONTAL_ALIGNMENT_LEFT, 334, 9, Color(0.78,0.73,0.64,reveal))
			draw_string(ThemeDB.fallback_font, card.position + Vector2(18,293), str(data.get("saved_at", "Waktu tidak tersedia")), HORIZONTAL_ALIGNMENT_LEFT, 338, 9, Color(0.69,0.67,0.62,reveal))
		var select_rect := Rect2(card.position + Vector2(18,316), Vector2(334,42))
		var select_hovered := pointer_hover_index == index and pointer_hover_control == "slot_select"
		_draw_rounded_panel(select_rect, Color(0.69,0.48,0.29,(0.20 + 0.20 * float(select_hovered) + float(selected)*0.06) * reveal), Color(0.91,0.70,0.44,(0.57 + 0.28 * float(select_hovered)) * reveal), 10)
		var select_label := "LANJUTKAN KISAH" if occupied and valid else "MULAI PERJALANAN" if not occupied else "MEMORI TAK TERBACA"
		draw_string(ThemeDB.fallback_font, select_rect.position + Vector2(0,27), select_label, HORIZONTAL_ALIGNMENT_CENTER, select_rect.size.x, 11, Color(0.98,0.88,0.70,reveal))
		if occupied:
			var delete_rect := Rect2(card.position + Vector2(18,366), Vector2(334,34))
			var delete_hovered := pointer_hover_index == index and pointer_hover_control == "slot_delete"
			_draw_rounded_panel(delete_rect, Color(0.30,0.09,0.10,(0.20 + 0.22 * float(delete_hovered)) * reveal), Color(0.74,0.36,0.31,(0.48 + 0.32 * float(delete_hovered)) * reveal), 8)
			draw_string(ThemeDB.fallback_font, delete_rect.position + Vector2(0,22), "HAPUS MEMORI", HORIZONTAL_ALIGNMENT_CENTER, delete_rect.size.x, 10, Color(0.92,0.69,0.61,reveal))
	if not slot_notice.is_empty():
		draw_string(ThemeDB.fallback_font, Vector2(0,616), slot_notice, HORIZONTAL_ALIGNMENT_CENTER, 1000, 11, Color(0.98,0.77,0.61,reveal))
	var back_hovered := pointer_hover_control == "slots_back"
	_draw_rounded_panel(Rect2(550,626,180,36), Color(0.20,0.17,0.15,0.78 + 0.12 * float(back_hovered)), Color(0.86,0.69,0.46,(0.56 + 0.28 * float(back_hovered)) * reveal), 10)
	draw_string(ThemeDB.fallback_font, Vector2(550,650), "KEMBALI", HORIZONTAL_ALIGNMENT_CENTER, 180, 11, Color(0.94,0.84,0.68,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,687), "PANAH / SENTUH PILIH    ENTER / KETUK BUKA    DELETE / HAPUS MEMORI    ESC / KEMBALI", HORIZONTAL_ALIGNMENT_CENTER, 1160, 10, Color(0.75,0.69,0.60,reveal))

func _draw_delete_confirmation() -> void:
	var reveal := _ui_reveal()
	var panel := Rect2(330,214,620,330)
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.004,0.003,0.006,0.72*reveal))
	for mote in range(28):
		var angle := time*0.18 + TAU*float(mote)/28.0
		var center := Vector2(640,375) + Vector2.RIGHT.rotated(angle)* (250.0 + float(mote%4)*22.0)
		draw_circle(center,1.0+float(mote%2)*0.55,Color(0.95,0.75,0.52,0.34*reveal))
	_draw_rounded_panel(panel.grow(7), Color(0.56,0.36,0.20,0.10*reveal), Color(0.84,0.62,0.39,0.38*reveal), 24)
	_draw_rounded_panel(panel, Color(0.021,0.022,0.033,0.99), Color(0.89,0.69,0.44,0.86*reveal), 22)
	_draw_memory_frame_corners(panel.grow(-10), Color(0.93,0.73,0.48), 0.62*reveal, 24)
	var maya_foot := Vector2(640,285+sin(time*1.6)*2.0)
	for halo in range(5,0,-1):
		draw_circle(maya_foot+Vector2(-10,-38),8.0+float(halo)*10.0,Color(1.0,0.72,0.40,0.025*reveal))
	_draw_maya_sprite(maya_foot,Vector2(50,68),time*1.5,sin(time*0.7)*0.025,Color(1,1,1,reveal),1.0)
	draw_line(Vector2(414,304),Vector2(866,304),Color(0.79,0.59,0.37,0.26*reveal),1)
	draw_string(ThemeDB.fallback_font, Vector2(0,337), "HAPUS MEMORI %02d?" % (pending_delete_slot + 1), HORIZONTAL_ALIGNMENT_CENTER, 1280, 20, Color(0.98,0.80,0.68,reveal))
	draw_multiline_string(ThemeDB.fallback_font, Vector2(405,365), "Perjalanan dan gambar kenangan di memori ini akan dihapus permanen.\nTindakan ini tidak dapat dibatalkan.", HORIZONTAL_ALIGNMENT_CENTER, 470, 12, 20, Color(0.82,0.76,0.70,reveal))
	var yes_rect := Rect2(408,408,210,56)
	var no_rect := Rect2(662,408,210,56)
	var yes_active := delete_confirmation_choice == 0
	var no_active := delete_confirmation_choice == 1
	_draw_rounded_panel(yes_rect, Color(0.46,0.16,0.14,(0.22+float(yes_active)*0.16)*reveal), Color(0.88,0.49,0.40,(0.52+float(yes_active)*0.32)*reveal), 12)
	_draw_rounded_panel(no_rect, Color(0.24,0.21,0.18,(0.18+float(no_active)*0.14)*reveal), Color(0.86,0.69,0.46,(0.52+float(no_active)*0.32)*reveal), 12)
	draw_string(ThemeDB.fallback_font, yes_rect.position + Vector2(0,34), "YA, HAPUS MEMORI", HORIZONTAL_ALIGNMENT_CENTER, yes_rect.size.x, 11, Color("#efb7aa",reveal))
	draw_string(ThemeDB.fallback_font, no_rect.position + Vector2(0,34), "BATAL", HORIZONTAL_ALIGNMENT_CENTER, no_rect.size.x, 13, Color("#f0ddba",reveal))

func _draw_quit_confirmation() -> void:
	var reveal := _ui_reveal()
	var pulse := 0.5 + 0.5 * sin(time * 2.2)
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.006,0.008,0.016,0.72 * reveal))
	var panel := Rect2(334,204,612,332)
	_draw_rounded_panel(panel, Color(0.025,0.030,0.055,0.995), Color(0.73,0.86,0.96,0.62 * reveal), 24)
	draw_circle(Vector2(640,246), 23.0 + pulse * 1.5, Color(0.82,0.91,0.96,0.08 * reveal))
	draw_arc(Vector2(640,246), 19.0 + pulse * 1.5, 0.0, TAU, 48, Color(0.82,0.91,0.96,0.72 * reveal), 2)
	draw_string(ThemeDB.fallback_font, Vector2(0,291), "KELUAR DARI PERJALANAN?", HORIZONTAL_ALIGNMENT_CENTER, 1280, 20, Color("#f4f0df") * Color(1,1,1,reveal))
	draw_multiline_string(ThemeDB.fallback_font, Vector2(398,320), "Progress aktif akan disimpan.\nApakah kamu ingin menutup Echoes of the Attic?", HORIZONTAL_ALIGNMENT_CENTER, 484, 12, 21, Color(0.78,0.84,0.88,reveal))
	var yes_rect := Rect2(408,405,210,58)
	var no_rect := Rect2(662,405,210,58)
	var yes_active := quit_confirmation_choice == 0
	var no_active := quit_confirmation_choice == 1
	_draw_rounded_panel(yes_rect, Color(0.82,0.45,0.48,(0.16 + float(yes_active) * 0.20) * reveal), Color(0.96,0.67,0.70,(0.42 + float(yes_active) * 0.48) * reveal), 14)
	_draw_rounded_panel(no_rect, Color(0.34,0.65,0.71,(0.14 + float(no_active) * 0.20) * reveal), Color(0.69,0.88,0.90,(0.42 + float(no_active) * 0.48) * reveal), 14)
	draw_string(ThemeDB.fallback_font, yes_rect.position + Vector2(0,36), "YA, KELUAR", HORIZONTAL_ALIGNMENT_CENTER, yes_rect.size.x, 13, Color("#ffdce0") * Color(1,1,1,reveal))
	draw_string(ThemeDB.fallback_font, no_rect.position + Vector2(0,36), "TIDAK", HORIZONTAL_ALIGNMENT_CENTER, no_rect.size.x, 13, Color("#effffd") * Color(1,1,1,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,497), "PANAH KIRI / KANAN  PILIH   •   ENTER  KONFIRMASI   •   ESC  BATAL", HORIZONTAL_ALIGNMENT_CENTER, 1280, 9, Color(0.67,0.76,0.80,0.82 * reveal))

func _draw_settings() -> void:
	var reveal := _ui_reveal()
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.01,0.008,0.016,0.32))
	var panel := Rect2(300,80 + (1.0 - reveal) * 10.0,680,560)
	_draw_rounded_panel(panel, Color("#111925") * Color(1,1,1,0.985), Color("#79c7c7") * Color(1,1,1,0.82 * reveal), 22)
	draw_rect(Rect2(panel.position.x+20,panel.position.y+16,panel.size.x-40,3),Color("#79c7c7",0.68*reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,145), "PENGATURAN", HORIZONTAL_ALIGNMENT_CENTER, 1280, 25, Color("#fff1d2") * Color(1,1,1,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,172), "ATUR SUARA DAN KENYAMANAN BERMAIN", HORIZONTAL_ALIGNMENT_CENTER, 1280, 10, Color("#b8d6da") * Color(1,1,1,reveal))
	var rows := ["VOLUME UTAMA", "AUDIO PERMAINAN", "NARASI CERITA", "MODE TENANG", "TENTANG & PANDUAN", "KEMBALI"]
	var accents := [Color("#80d6d2"), Color("#91c8ff"), Color("#d5a5ff"), Color("#a7e5a0"), Color("#ffcc86"), Color("#b8c5d6")]
	for i in range(rows.size()):
		var y: float = SETTINGS_ROW_Y[i]
		var selection_strength := clampf(1.0 - absf(settings_choice_visual - float(i)), 0.0, 1.0)
		var accent: Color = accents[i]
		_draw_rounded_panel(Rect2(344,y-22,592,44), accent * Color(1,1,1,(0.045 + selection_strength * 0.17) * reveal), accent * Color(1,1,1,(0.15 + selection_strength * 0.62) * reveal), 11)
		var row_color := Color("#bac8d6").lerp(Color("#fff8e6"), selection_strength) * Color(1,1,1,reveal)
		draw_circle(Vector2(368,y), 3.2 + selection_strength, accent * Color(1,1,1,(0.6 + selection_strength * 0.4) * reveal))
		draw_string(ThemeDB.fallback_font, Vector2(385,y+5), rows[i], HORIZONTAL_ALIGNMENT_LEFT, 245, 11, row_color)
		if i == 0:
			var slider_alpha := reveal * (0.68 + selection_strength * 0.32)
			draw_rect(Rect2(645,y-4,190,8), Color("#354253") * Color(1,1,1,slider_alpha))
			draw_rect(Rect2(645,y-4,190.0*master_volume_visual,8), accent * Color(1,1,1,slider_alpha))
			draw_circle(Vector2(645.0 + 190.0 * master_volume_visual,y), 7 + selection_strength, Color("#fff4d8") * Color(1,1,1,slider_alpha))
			draw_string(ThemeDB.fallback_font, Vector2(850,y+5), "%d%%" % int(master_volume_visual*100.0), HORIZONTAL_ALIGNMENT_LEFT, 60, 11, Color("#fff1d2") * Color(1,1,1,slider_alpha))
		elif i == 1:
			draw_string(ThemeDB.fallback_font, Vector2(755,y+5), "AKTIF" if audio_enabled else "MATI", HORIZONTAL_ALIGNMENT_LEFT, 120, 11, accent * Color(1,1,1,reveal))
		elif i == 2:
			draw_string(ThemeDB.fallback_font, Vector2(755,y+5), "AKTIF" if narration_enabled else "MATI", HORIZONTAL_ALIGNMENT_LEFT, 120, 11, accent * Color(1,1,1,reveal))
		elif i == 3:
			draw_string(ThemeDB.fallback_font, Vector2(755,y+5), "AKTIF" if gentle_mode else "NORMAL", HORIZONTAL_ALIGNMENT_LEFT, 120, 11, accent * Color(1,1,1,reveal))
		elif i == 4:
			draw_string(ThemeDB.fallback_font, Vector2(755,y+5), "CERITA / KONTROL / KREDIT", HORIZONTAL_ALIGNMENT_LEFT, 210, 9, accent * Color(1,1,1,reveal))
	var voice_setup_hint := "NARASI CERITA MEMAKAI ASET WAV BAHASA INDONESIA DAN DAPAT DIPUTAR OFFLINE."
	draw_string(ThemeDB.fallback_font, Vector2(0,574), voice_setup_hint, HORIZONTAL_ALIGNMENT_CENTER, 1280, 9, Color("#c4d5e0") * Color(1,1,1,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,602), "PANAH / SENTUH PILIH    ENTER / TAP UBAH    ESC KEMBALI", HORIZONTAL_ALIGNMENT_CENTER, 1280, 9, Color("#abc4d3") * Color(1,1,1,reveal))

func _draw_about() -> void:
	var reveal := _ui_reveal()
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.008,0.009,0.017,0.58))
	for mote in range(32):
		var mote_x := 38.0 + fposmod(float(mote * 137) + time * (2.0 + float(mote % 4)), 1204.0)
		var mote_y := 34.0 + fposmod(float(mote * 71) - time * (3.0 + float(mote % 3)), 646.0)
		draw_circle(Vector2(mote_x,mote_y),0.8+float(mote%3)*0.35,Color(0.91,0.77,0.57,0.15*reveal))
	for i in range(5):
		var radius := 92.0 + float(i) * 24.0 + sin(time * 0.5 + float(i)) * 3.0
		draw_arc(Vector2(1110,104), radius, 0.2, TAU - 0.2, 72, Color(0.87,0.68,0.43,0.05 * reveal), 1.0)
	var panel := Rect2(72,36 + (1.0 - reveal) * 8.0,1136,644)
	_draw_rounded_panel(panel, Color(0.018,0.019,0.029,0.975), Color(0.84,0.67,0.43,0.72 * reveal), 24)
	draw_line(Vector2(104,70),Vector2(526,70),Color(0.84,0.66,0.43,0.48*reveal),1)
	draw_line(Vector2(754,70),Vector2(1176,70),Color(0.84,0.66,0.43,0.48*reveal),1)
	for ring in range(3):
		draw_arc(Vector2(640,70),7.0+float(ring)*5.0,0.1,TAU-0.1,40,Color(0.93,0.75,0.48,(0.52-float(ring)*0.12)*reveal),1.0)
	draw_circle(Vector2(640,70),2.0,Color(1.0,0.84,0.59,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,102), "ECHOES OF THE ATTIC", HORIZONTAL_ALIGNMENT_CENTER, 1280, 25, Color(0.98,0.89,0.73,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,126), "GEMA DI LOTENG     •     PETUALANGAN CAHAYA DAN INGATAN", HORIZONTAL_ALIGNMENT_CENTER, 1280, 10, Color(0.73,0.66,0.55,reveal))
	var tab_x := [158.0, 490.0, 822.0]
	for i in range(ABOUT_TABS.size()):
		var tab_delta := float(i) - about_tab_visual
		if tab_delta > 1.5:
			tab_delta -= float(ABOUT_TABS.size())
		elif tab_delta < -1.5:
			tab_delta += float(ABOUT_TABS.size())
		var active := clampf(1.0 - absf(tab_delta), 0.0, 1.0)
		var hovered := pointer_hover_control == "about_tab" and pointer_hover_index == i
		var rect := Rect2(tab_x[i],174,300,50)
		_draw_rounded_panel(rect, Color(0.31,0.23,0.16,(0.12 + active * 0.17 + float(hovered)*0.08) * reveal), Color(0.80,0.63,0.41,(0.30 + active * 0.52 + float(hovered)*0.18) * reveal), 12)
		draw_string(ThemeDB.fallback_font, Vector2(tab_x[i],204), ABOUT_TABS[i], HORIZONTAL_ALIGNMENT_CENTER, 300, 12, Color(0.72,0.67,0.59,reveal).lerp(Color(1.0,0.90,0.73,reveal), active))
		if active > 0.0:
			draw_line(Vector2(tab_x[i]+62,216),Vector2(tab_x[i]+238,216),Color(0.98,0.77,0.46,active*reveal),2.0+active)
	for i in range(ABOUT_TABS.size()):
		var page_delta := float(i) - about_tab_visual
		if page_delta > 1.5:
			page_delta -= float(ABOUT_TABS.size())
		elif page_delta < -1.5:
			page_delta += float(ABOUT_TABS.size())
		var page_alpha := clampf(1.0 - absf(page_delta),0.0,1.0)
		if page_alpha <= 0.01:
			continue
		draw_set_transform(Vector2(page_delta*20.0,absf(page_delta)*2.0),0.0,Vector2.ONE)
		match i:
			0:
				_draw_about_story(reveal*page_alpha)
			1:
				_draw_about_guide(reveal*page_alpha)
			_:
				_draw_about_team(reveal*page_alpha)
		draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	var about_back_hovered := pointer_hover_control == "about_back"
	_draw_rounded_panel(Rect2(500,594,280,44), Color(0.27,0.22,0.17,(0.30 + 0.16 * float(about_back_hovered)) * reveal), Color(0.86,0.69,0.46,(0.55 + 0.30 * float(about_back_hovered)) * reveal), 12)
	draw_string(ThemeDB.fallback_font, Vector2(500,622), "KEMBALI KE PENGATURAN", HORIZONTAL_ALIGNMENT_CENTER, 280, 10, Color(0.98,0.88,0.70,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,666), "A / D ATAU PANAH KIRI / KANAN, ATAU SENTUH TAB UNTUK PINDAH HALAMAN     •     ESC / BACKSPACE KEMBALI", HORIZONTAL_ALIGNMENT_CENTER, 1280, 9, Color(0.72,0.68,0.60,reveal))

func _draw_about_story(reveal: float) -> void:
	var hero := Rect2(150,244,210,330)
	_draw_rounded_panel(hero,Color(0.035,0.041,0.057,0.98),Color(0.82,0.65,0.42,0.52*reveal),18)
	for ring in range(5):
		draw_arc(Vector2(255,392),40.0+float(ring)*17.0+sin(time*0.7+ring)*2.0,0.0,TAU,56,Color(0.96,0.70,0.37,(0.045-float(ring)*0.006)*reveal),1.0)
	var maya_bob := sin(time*1.35)*3.0
	draw_texture_rect(MAYA_TEXTURE,Rect2(Vector2(198,306+maya_bob),Vector2(114,152)),false,Color(1,1,1,reveal))
	for mote in range(5):
		var orbit := time*0.7+float(mote)*TAU/5.0
		var sparkle := Vector2(255,382)+Vector2.RIGHT.rotated(orbit)*52.0
		draw_circle(sparkle,1.2+float(mote%2)*0.7,Color(1.0,0.84,0.57,0.62*reveal))
	draw_line(Vector2(172,486),Vector2(338,486),Color(0.85,0.65,0.41,0.30*reveal),1)
	draw_string(ThemeDB.fallback_font,Vector2(160,513),"MAYA MENJAGA CAHAYA",HORIZONTAL_ALIGNMENT_CENTER,190,10,Color(0.98,0.86,0.66,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(160,538),"3 SEASON  •  21 EPISODE",HORIZONTAL_ALIGNMENT_CENTER,190,9,Color(0.72,0.76,0.78,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(386,265), "MAYA PULANG KE RUMAH YANG MENYIMPAN GEMA", HORIZONTAL_ALIGNMENT_LEFT, 730, 14, Color(0.98,0.85,0.63,reveal))
	draw_multiline_string(ThemeDB.fallback_font, Vector2(386,290), "Maya mencari Raka lewat kotak musik, halaman diari, dan cerita keluarganya. Jelajahi tempat baru, ajak para gema bicara, nyalakan lentera, lalu temukan jalan menuju akhir kisah.", HORIZONTAL_ALIGNMENT_LEFT, 730, 10, 15, Color(0.81,0.77,0.70,reveal))
	var journey_tags := ["JELAJAHI", "TEMUKAN HALAMAN", "PECAHKAN TEKA-TEKI"]
	var tag_widths := [126.0,170.0,185.0]
	var tag_x := 386.0
	for i in range(journey_tags.size()):
		var tag_rect := Rect2(tag_x,326,tag_widths[i],22)
		_draw_rounded_panel(tag_rect,Color(0.12,0.12,0.12,0.8),Color(0.65,0.66,0.58,0.28*reveal),11)
		draw_string(ThemeDB.fallback_font,Vector2(tag_x,341),journey_tags[i],HORIZONTAL_ALIGNMENT_CENTER,tag_widths[i],9,Color(0.82,0.82,0.75,reveal))
		tag_x += tag_widths[i]+9.0
	var chapter_titles := ["01  NADA YANG TERTINGGAL", "02  LORONG YANG MENGULANG", "03  NAMA DI BALIK BAYANGAN"]
	var chapter_notes := ["Dengar kotak musik dan temukan halaman pertama.","Temui gema keluarga dan ikuti cahaya.","Temukan Raka dan susun kepingan ingatan."]
	for i in range(3):
		var x := 386.0+float(i)*248.0
		var chapter := Rect2(x,358,232,84)
		_draw_rounded_panel(chapter,Color(0.064,0.058,0.052,0.96),Color(0.79,0.61,0.39,0.38*reveal),12)
		draw_circle(Vector2(x+20,chapter.position.y+20),11,Color(0.77,0.54,0.30,0.20*reveal))
		draw_arc(Vector2(x+20,chapter.position.y+20),8,0.0,TAU,28,Color(0.95,0.77,0.51,0.65*reveal),1)
		draw_string(ThemeDB.fallback_font,Vector2(x+37,chapter.position.y+24),chapter_titles[i],HORIZONTAL_ALIGNMENT_LEFT,185,9,Color(0.95,0.78,0.55,reveal))
		draw_multiline_string(ThemeDB.fallback_font,Vector2(x+14,chapter.position.y+49),chapter_notes[i],HORIZONTAL_ALIGNMENT_LEFT,204,9,13,Color(0.78,0.73,0.66,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(386,466), "KUMPULKAN TUJUH HALAMAN DIARI", HORIZONTAL_ALIGNMENT_LEFT, 520, 10, Color(0.92,0.77,0.55,reveal))
	draw_line(Vector2(386,474),Vector2(1112,474),Color(0.75,0.59,0.39,0.25*reveal),1)
	for i in range(DIARY_SUMMARIES.size()):
		var column := 0 if i < 4 else 1
		var row := i if i < 4 else i - 4
		var x := 394.0 + float(column) * 360.0
		var y := 493.0 + float(row) * 19.0
		draw_circle(Vector2(x,y-3),2.5,Color(0.94,0.70,0.41,0.76*reveal))
		draw_string(ThemeDB.fallback_font, Vector2(x+10,y), "%02d  %s" % [i+1, DIARY_SUMMARIES[i]], HORIZONTAL_ALIGNMENT_LEFT, 345, 9, Color(0.77,0.73,0.67,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(386,571),"Setiap season membawa tempat, tokoh, dan teka-teki baru.",HORIZONTAL_ALIGNMENT_LEFT,720,9,Color(0.84,0.76,0.62,reveal))

func _draw_about_guide(reveal: float) -> void:
	draw_string(ThemeDB.fallback_font,Vector2(154,250),"MULAI MUDAH  •  IKUTI PETUNJUK DI LAYAR  •  BERMAIN DENGAN TENANG",HORIZONTAL_ALIGNMENT_LEFT,970,11,Color(0.95,0.82,0.61,reveal))
	var steps := ["PILIH MEMORI", "JELAJAHI RUMAH", "TEMUKAN GEMA"]
	var step_notes := ["Memori kosong memulai kisah baru.","Berjalanlah dan periksa benda.","Kumpulkan halaman diari."]
	for i in range(3):
		var x := 150.0+float(i)*326.0
		var card := Rect2(x,264,310,58)
		_draw_rounded_panel(card,Color(0.045,0.052,0.065,0.96),Color(0.73,0.62,0.45,0.30*reveal),12)
		draw_circle(Vector2(x+24,card.position.y+29),13,Color(0.75,0.52,0.29,0.22*reveal))
		draw_arc(Vector2(x+24,card.position.y+29),10,0.0,TAU,32,Color(0.94,0.77,0.51,0.62*reveal),1)
		draw_string(ThemeDB.fallback_font,Vector2(x+45,card.position.y+25),steps[i],HORIZONTAL_ALIGNMENT_LEFT,246,9,Color(0.97,0.84,0.64,reveal))
		draw_string(ThemeDB.fallback_font,Vector2(x+45,card.position.y+43),step_notes[i],HORIZONTAL_ALIGNMENT_LEFT,246,8,Color(0.75,0.76,0.75,reveal))
	var desktop_card := Rect2(150,338,470,214)
	var mobile_card := Rect2(660,338,470,214)
	_draw_rounded_panel(desktop_card,Color(0.047,0.046,0.058,0.97),Color(0.83,0.66,0.43,0.48*reveal),15)
	_draw_rounded_panel(mobile_card,Color(0.047,0.052,0.060,0.97),Color(0.55,0.75,0.73,0.42*reveal),15)
	draw_circle(Vector2(180,365),11,Color(0.87,0.65,0.37,0.22*reveal))
	draw_rect(Rect2(176,360,8,10),Color(0.95,0.81,0.58,0.8*reveal),false,1)
	draw_string(ThemeDB.fallback_font,Vector2(199,369),"PC • LAPTOP • MACINTOSH",HORIZONTAL_ALIGNMENT_LEFT,395,12,Color(0.99,0.84,0.61,reveal))
	var desktop_rows := [
		["WASD / PANAH", "Berjalan"],
		["E / KLIK KIRI", "Bicara, periksa, ambil, buka"],
		["F / KLIK KANAN", "Nyalakan atau padamkan lentera"],
		["Q / R   •   H", "Putar lentera   •   bersembunyi"],
		["SPACE / ESC / M", "Bernapas   •   jeda   •   audio"],
		["1–3 / 1–7", "Pilih nada atau ingatan saat diminta"]
	]
	for i in range(desktop_rows.size()):
		_draw_about_control_row(Vector2(174,392.0+float(i)*21.0),str(desktop_rows[i][0]),str(desktop_rows[i][1]),Color(0.78,0.57,0.34),reveal)
	draw_string(ThemeDB.fallback_font,Vector2(174,523),"Buka game. Dari project: buka project.godot di Godot, klik Run ▶ atau tekan F5.",HORIZONTAL_ALIGNMENT_LEFT,420,8,Color(0.72,0.74,0.75,reveal))
	draw_circle(Vector2(690,365),11,Color(0.43,0.70,0.68,0.22*reveal))
	draw_arc(Vector2(690,365),7,0.0,TAU,24,Color(0.70,0.88,0.82,0.82*reveal),1.3)
	draw_string(ThemeDB.fallback_font,Vector2(709,369),"ANDROID • iPhone / iPad",HORIZONTAL_ALIGNMENT_LEFT,395,12,Color(0.83,0.94,0.86,reveal))
	var mobile_rows := [
		["JOYSTICK", "Berjalan"],
		["TOMBOL AKSI", "Bicara, periksa, ambil, buka"],
		["LENTERA", "Nyalakan dan arahkan cahaya"],
		["SEMBUNYI / JEDA", "Berlindung atau berhenti sejenak"],
		["TAHAN NAPAS", "Tenangkan Maya saat diam"],
		["PUZZLE", "Tombol angka muncul saat dibutuhkan"]
	]
	for i in range(mobile_rows.size()):
		_draw_about_control_row(Vector2(684,392.0+float(i)*21.0),str(mobile_rows[i][0]),str(mobile_rows[i][1]),Color(0.39,0.67,0.63),reveal)
	draw_string(ThemeDB.fallback_font,Vector2(684,523),"Mulai: buka game → MULAI PERJALANAN → MEMORI.",HORIZONTAL_ALIGNMENT_LEFT,420,8,Color(0.72,0.76,0.74,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(160,566),"TUJUAN MUDAH: jelajahi ruangan, bicara dengan para gema, dan ikuti halaman diari.",HORIZONTAL_ALIGNMENT_LEFT,970,9,Color(0.91,0.81,0.65,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(160,582),"Windows: project.godot + Godot 4.7.2 • Android: APK • macOS / iOS: perlu build khusus. Kontrol sentuh aktif otomatis.",HORIZONTAL_ALIGNMENT_LEFT,970,8,Color(0.70,0.73,0.74,reveal))

func _draw_about_control_row(origin: Vector2, key_label: String, action_label: String, tint: Color, reveal: float) -> void:
	var key_rect := Rect2(origin,Vector2(116,18))
	_draw_rounded_panel(key_rect,Color(tint.r,tint.g,tint.b,0.12*reveal),Color(tint.r,tint.g,tint.b,0.35*reveal),8)
	draw_string(ThemeDB.fallback_font,origin+Vector2(3,13),key_label,HORIZONTAL_ALIGNMENT_CENTER,110,9,Color(0.95,0.88,0.74,reveal))
	draw_string(ThemeDB.fallback_font,origin+Vector2(126,13),action_label,HORIZONTAL_ALIGNMENT_LEFT,286,10,Color(0.83,0.80,0.75,reveal))

func _draw_about_team(reveal: float) -> void:
	draw_string(ThemeDB.fallback_font,Vector2(154,253),"TIM DI BALIK GEMA DI LOTENG",HORIZONTAL_ALIGNMENT_LEFT,500,12,Color(0.96,0.81,0.59,reveal))
	var team_card := Rect2(154,270,972,308)
	_draw_rounded_panel(team_card,Color(0.038,0.045,0.060,0.98),Color(0.85,0.67,0.43,0.56*reveal),18)
	var photo_frame := Rect2(178,279,230,290)
	_draw_rounded_panel(photo_frame,Color(0.035,0.040,0.051,0.96),Color(0.87,0.69,0.44,0.55*reveal),12)
	draw_texture_rect(CREATOR_TEAM_TEXTURE,Rect2(188,284,210,280),false,Color(1,1,1,reveal))
	var team_badge := Rect2(444,292,190,25)
	_draw_rounded_panel(team_badge,Color(0.71,0.49,0.28,0.18*reveal),Color(0.88,0.68,0.41,0.48*reveal),12)
	draw_string(ThemeDB.fallback_font,Vector2(team_badge.position.x,team_badge.position.y+17),"TIM PENGEMBANG",HORIZONTAL_ALIGNMENT_CENTER,team_badge.size.x,9,Color(0.97,0.81,0.58,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(444,353),"M. JAMIL SALAM ALFARIS &",HORIZONTAL_ALIGNMENT_LEFT,650,17,Color(0.99,0.88,0.70,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(444,380),"M. ENDRIENDSA IRFAN ALFARA",HORIZONTAL_ALIGNMENT_LEFT,650,17,Color(0.99,0.88,0.70,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(444,406),"KOLABORASI CERITA DAN PENGEMBANGAN GAME",HORIZONTAL_ALIGNMENT_LEFT,650,10,Color(0.72,0.83,0.83,reveal))
	draw_line(Vector2(444,420),Vector2(1090,420),Color(0.79,0.61,0.39,0.30*reveal),1)
	draw_multiline_string(ThemeDB.fallback_font,Vector2(444,448),"Bersama menghadirkan dunia 2D, karakter, cerita, dan teka-teki\ntentang cahaya serta kenangan.",HORIZONTAL_ALIGNMENT_LEFT,650,11,18,Color(0.83,0.79,0.72,reveal))
	var first_id := Rect2(444,476,278,43)
	var second_id := Rect2(736,476,280,43)
	_draw_rounded_panel(first_id,Color(0.71,0.49,0.28,0.12*reveal),Color(0.88,0.68,0.41,0.32*reveal),10)
	_draw_rounded_panel(second_id,Color(0.39,0.65,0.61,0.10*reveal),Color(0.64,0.81,0.75,0.30*reveal),10)
	draw_string(ThemeDB.fallback_font,Vector2(first_id.position.x,first_id.position.y+27),"NIM  2495114041",HORIZONTAL_ALIGNMENT_CENTER,first_id.size.x,10,Color(0.87,0.80,0.68,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(second_id.position.x,second_id.position.y+27),"NIM  2495114024",HORIZONTAL_ALIGNMENT_CENTER,second_id.size.x,10,Color(0.82,0.88,0.81,reveal))
	draw_string(ThemeDB.fallback_font,Vector2(444,549),"Terima kasih telah ikut menjelajahi kisah Maya dan Raka.",HORIZONTAL_ALIGNMENT_LEFT,650,10,Color(0.78,0.78,0.73,reveal))

func _draw_pause() -> void:
	var reveal := _ui_reveal()
	draw_rect(Rect2(Vector2.ZERO, SCREEN), Color(0.008,0.006,0.012,0.68))
	var panel := Rect2(410,148 + (1.0 - reveal) * 12.0,460,438)
	_draw_rounded_panel(panel, Color(0.035,0.03,0.043,0.96), Color(0.82,0.66,0.43,0.64 * reveal), 20)
	draw_string(ThemeDB.fallback_font, Vector2(0,232), "JEDA SEJENAK", HORIZONTAL_ALIGNMENT_CENTER, 1280, 22, Color(0.93,0.85,0.70,reveal))
	draw_string(ThemeDB.fallback_font, Vector2(0,258), "Tarik napas. Rumah ini akan menunggu.", HORIZONTAL_ALIGNMENT_CENTER, 1280, 11, Color(0.68,0.61,0.51,reveal))
	var labels := ["LANJUTKAN", "PENGATURAN", "ULANGI PERJALANAN", "KEMBALI KE JUDUL"]
	for i in range(labels.size()):
		var y := 375 + i * 57
		var selection_strength := clampf(1.0 - absf(menu_choice_visual - float(i)), 0.0, 1.0)
		_draw_rounded_panel(Rect2(500,y-28,280,45), Color(0.72,0.53,0.32,(0.035 + selection_strength * 0.14) * reveal), Color(0.85,0.68,0.43,selection_strength * 0.45 * reveal), 9)
		var label_color := Color(0.66,0.61,0.54,0.9 * reveal).lerp(Color(0.96,0.87,0.70,reveal), selection_strength)
		draw_string(ThemeDB.fallback_font, Vector2(530,y), labels[i], HORIZONTAL_ALIGNMENT_LEFT, 260, 12, label_color)

func _draw_ending() -> void:
	draw_rect(Rect2(0,0,1280,720), Color("#18140f"))
	for i in range(18):
		var r := 40+i*30+sin(time+i)*8
		draw_circle(Vector2(640,300), r, Color(0.95,0.68,0.34,0.012))
	draw_circle(Vector2(640,300), 42, Color(1.0,0.78,0.46,0.18))
	draw_string(ThemeDB.fallback_font, Vector2(0,190), "THE WHISPERING SHADOW", HORIZONTAL_ALIGNMENT_CENTER, 1280, 20, Color("#bda17c"))
	draw_string(ThemeDB.fallback_font, Vector2(0,285), "MEMORI TIDAK LAGI MENGHANTUI.", HORIZONTAL_ALIGNMENT_CENTER, 1280, 28, Color("#f0d6a6"))
	draw_string(ThemeDB.fallback_font, Vector2(0,345), "Kenangan tentang Raka tetap tinggal; rasa bersalah tidak harus ikut tinggal.", HORIZONTAL_ALIGNMENT_CENTER, 1280, 15, Color("#c6b49b"))
	draw_string(ThemeDB.fallback_font, Vector2(0,390), "Maya menyimpan tawanya dan memberi dirinya izin untuk melanjutkan hidup.", HORIZONTAL_ALIGNMENT_CENTER, 1280, 15, Color("#a99883"))
	draw_string(ThemeDB.fallback_font, Vector2(0,520), "TERIMA KASIH TELAH BERMAIN", HORIZONTAL_ALIGNMENT_CENTER, 1280, 18, Color("#d8bc8c"))
	draw_string(ThemeDB.fallback_font, Vector2(0,570), "ENTER / SENTUH UNTUK MEMULAI KEMBALI", HORIZONTAL_ALIGNMENT_CENTER, 1280, 13, Color("#8d7e6d"))
