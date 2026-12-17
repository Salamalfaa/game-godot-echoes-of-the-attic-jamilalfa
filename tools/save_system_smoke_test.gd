extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")
const TEST_DATA_DIRECTORY := "res://.godot/echoes_save_system_test"
const TEST_SAVE_PATHS := [
	"res://.godot/echoes_save_system_test/saves/slot_1.cfg",
	"res://.godot/echoes_save_system_test/saves/slot_1.png",
	"res://.godot/echoes_save_system_test/saves/slot_2.cfg",
	"res://.godot/echoes_save_system_test/saves/slot_2.png",
	"res://.godot/echoes_save_system_test/settings.cfg"
]

var failures: Array[String] = []
var original_files: Dictionary = {}

func _initialize() -> void:
	call_deferred("_run_checks")

func _run_checks() -> void:
	_clear_test_files()
	_backup_test_files()
	var first_game: Node = MAIN_SCENE.instantiate()
	first_game.user_data_directory_override = TEST_DATA_DIRECTORY
	root.add_child(first_game)
	await process_frame
	first_game.active_save_slot = 2
	first_game.ui_state = "game"
	first_game.level = 14
	first_game.player = Vector2(321, 456)
	first_game.player_dir = Vector2(0, -1)
	first_game.diary_found.clear()
	for page in [1, 2, 5]: first_game.diary_found.append(page)
	first_game.campaign_clues.clear()
	for clue in [0, 2]: first_game.campaign_clues.append(clue)
	first_game.campaign_input.clear()
	for input_value in [2, 1]: first_game.campaign_input.append(input_value)
	first_game.campaign_route_index = 1
	first_game.campaign_choice = 2
	first_game.completed_episode_levels.clear()
	for completed_level in [4, 14, 21]:
		first_game.completed_episode_levels.append(completed_level)
	first_game.npc_conversations = {"campaign_14": 2}
	first_game.master_volume = 0.31
	first_game.audio_enabled = false
	first_game.narration_enabled = false
	first_game.gentle_mode = false
	first_game._save_preferences()
	first_game._begin_story("episode_intro", "game")
	_check(FileAccess.file_exists(TEST_SAVE_PATHS[2]), "Progress harus tersimpan ke slot yang dipilih.")
	first_game.active_save_slot = 0
	first_game._release_audio_players()
	first_game.free()
	await create_timer(0.3).timeout

	var restored_game: Node = MAIN_SCENE.instantiate()
	restored_game.user_data_directory_override = TEST_DATA_DIRECTORY
	root.add_child(restored_game)
	await process_frame
	_check(is_equal_approx(restored_game.master_volume, 0.31), "Volume harus dipulihkan dari preferensi.")
	_check(not restored_game.audio_enabled, "Status audio harus dipulihkan dari preferensi.")
	_check(not restored_game.narration_enabled, "Status narasi harus dipulihkan dari preferensi.")
	_check(not restored_game.gentle_mode, "Mode lembut harus dipulihkan dari preferensi.")
	_check(restored_game.ui_state == "boot", "Game baru harus mencapai state boot.")
	_check(restored_game._save_active_slot(), "Penyimpanan ulang slot harus berhasil.")
	restored_game._refresh_save_slots()
	_check(bool(restored_game.save_slots[1].get("occupied", false)), "Slot tersimpan harus ditandai terisi.")
	_check(bool(restored_game.save_slots[1].get("valid", false)), "Slot tersimpan harus lolos validasi.")
	restored_game._select_save_slot(1)
	_check(restored_game.level == 14, "Level harus dipulihkan dengan benar.")
	_check(restored_game.player == Vector2(321, 456), "Posisi pemain harus dipulihkan.")
	_check(restored_game.player_dir == Vector2.UP, "Arah pemain harus dipulihkan dan dinormalisasi.")
	_check(restored_game.diary_found == [1, 2, 5], "Halaman diari harus dipulihkan.")
	_check(restored_game.campaign_clues == [0, 2], "Petunjuk episode harus dipulihkan.")
	_check(restored_game.campaign_input == [2, 1], "Input puzzle harus dipulihkan.")
	_check(restored_game.campaign_route_index == 1, "Posisi progres puzzle rute harus dipulihkan.")
	_check(restored_game.campaign_choice == 2, "Pilihan cerita harus dipulihkan.")
	_check(restored_game.completed_episode_levels == [4, 14, 21], "Status episode selesai harus dipulihkan dari save.")
	_check(int(restored_game.npc_conversations.get("campaign_14", 0)) == 2, "Jumlah percakapan NPC harus dipulihkan.")
	_check(restored_game.ui_state == "story", "Adegan cerita yang tersimpan harus dilanjutkan.")
	_check(restored_game.story_sequence == "episode_intro", "Jenis adegan cerita harus dipulihkan.")

	restored_game.active_save_slot = 1
	restored_game.ui_state = "game"
	restored_game.level = 7
	restored_game.season_completed = true
	restored_game.completed_seasons.clear()
	restored_game.completed_seasons.append(1)
	restored_game.completed_episode_levels.clear()
	for completed_level in range(1, 8):
		restored_game.completed_episode_levels.append(completed_level)
	_check(restored_game._save_active_slot(), "Slot 1 simulasi Season 1 selesai harus tersimpan.")
	restored_game._refresh_save_slots()
	restored_game.ui_state = "season_complete"
	restored_game.ending = true
	restored_game.menu = false
	restored_game.season_browser_index = 1
	restored_game.episode_browser_index = 0
	_tap_touch(restored_game, Vector2(600, 203))
	_tap_touch(restored_game, Vector2(200, 600))
	_check(restored_game.level == 8, "Episode pilihan Season 2 harus mengabaikan level terakhir di slot yang sudah terisi.")
	_check(restored_game.ui_state == "story" and restored_game.story_sequence == "episode_intro", "Pilih Season 2 Episode 1 lalu tekan mulai untuk membuka ceritanya dari slot aktif.")
	_check(restored_game.completed_seasons == [1] and restored_game._is_episode_completed(7), "Riwayat Season 1 harus tetap tersimpan saat memulai episode pilihan.")
	_check(not restored_game.season_completed, "Season 2 tidak boleh ikut ditandai selesai dari progres Season 1.")
	var selected_launch_save := ConfigFile.new()
	_check(selected_launch_save.load(restored_game._slot_config_path(1)) == OK, "Slot 1 harus tetap bisa dibaca setelah peluncuran episode pilihan.")
	_check(int(selected_launch_save.get_value("progress", "level", 0)) == 8, "Level terpilih harus langsung disimpan pada Slot 1.")

	restored_game.ui_state = "settings"
	_tap_touch(restored_game, Vector2(560, 352))
	_check(restored_game.narration_enabled, "Baris narasi harus dapat diubah lewat sentuhan.")
	_tap_touch(restored_game, Vector2(560, 403))
	_check(restored_game.gentle_mode, "Baris mode tenang harus dapat diubah lewat sentuhan.")
	restored_game.settings_choice = 3
	restored_game._settings_key(KEY_LEFT)
	_check(restored_game.gentle_mode, "Navigasi kiri tidak boleh mengubah mode tenang.")
	restored_game.settings_choice = 5
	restored_game._settings_key(KEY_DOWN)
	_check(restored_game.settings_choice == 0, "Navigasi pengaturan harus berputar melewati baris terakhir.")

	restored_game.active_save_slot = 0
	_restore_test_files()
	if failures.is_empty():
		print("Save system smoke test passed: preferences, slot validation, and story/progress round trip.")
		restored_game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
		return
	for failure in failures:
		push_error(failure)
	restored_game._release_audio_players()
	quit(1)

func _backup_test_files() -> void:
	for path in TEST_SAVE_PATHS:
		if FileAccess.file_exists(path):
			original_files[path] = FileAccess.get_file_as_bytes(path)

func _clear_test_files() -> void:
	for path in TEST_SAVE_PATHS:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(TEST_DATA_DIRECTORY))

func _restore_test_files() -> void:
	for path in TEST_SAVE_PATHS:
		if original_files.has(path):
			var file := FileAccess.open(path, FileAccess.WRITE)
			if file != null:
				file.store_buffer(original_files[path])
			else:
				push_error("Data uji gagal dipulihkan: %s" % path)
		elif FileAccess.file_exists(path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(path))

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func _tap_touch(game: Node, position: Vector2) -> void:
	var press := InputEventScreenTouch.new()
	press.index = 0
	press.position = position
	press.pressed = true
	game._input(press)
	var release := InputEventScreenTouch.new()
	release.index = 0
	release.position = position
	release.pressed = false
	game._input(release)
