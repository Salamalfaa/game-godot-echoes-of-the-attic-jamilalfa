extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")

var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run_checks")

func _run_checks() -> void:
	var game: Node = MAIN_SCENE.instantiate()
	root.add_child(game)
	await process_frame

	game.ui_state = "seasons"
	game.season_browser_return_state = "menu"
	_tap_touch(game, Vector2(640, 645))
	_check(game.ui_state == "menu" and game.menu, "Sentuh KEMBALI pada arsip harus kembali ke menu utama.")
	_check(game.pointer_hover_control.is_empty(), "Hover lama harus dibersihkan setelah kembali.")

	game.ui_state = "season_complete"
	game.ending = true
	game.menu = false
	_tap_touch(game, Vector2(640, 645))
	_check(game.ui_state == "menu" and game.menu and not game.ending, "KEMBALI pada layar season selesai harus menuju menu, bukan arsip yang tampak sama.")

	game.ui_state = "season_complete"
	game.ending = true
	game.menu = false
	game.season_browser_index = 0
	game.episode_browser_index = 2
	_tap_touch(game, Vector2(640, 590))
	_check(game.ui_state == "slots", "Tombol pilih episode pada layar selesai harus membuka pemilihan slot.")
	_check(game.selected_start_level == 3, "Episode terpilih harus tetap sesuai baris yang dipilih.")
	_check(game.save_slots_return_state == "season_complete", "Kembali dari slot harus mengembalikan layar asal.")
	_tap_touch(game, Vector2(640, 644))
	_check(game.ui_state == "season_complete", "KEMBALI dari slot harus mengembalikan layar season selesai.")

	game.ui_state = "settings"
	game.settings_return_state = "pause"
	game.menu = true
	_tap_mouse(game, Vector2(640, 494))
	_check(game.ui_state == "pause" and game.menu, "KEMBALI dari pengaturan harus kembali ke layar jeda asal.")

	game.ui_state = "about"
	game.about_return_state = "settings"
	game.menu = true
	_tap_touch(game, Vector2(640, 616))
	_check(game.ui_state == "settings", "KEMBALI dari panduan dan kredit harus kembali ke pengaturan.")

	game.ui_state = "settings"
	game.settings_return_state = "menu"
	game.menu = true
	_tap_touch(game, Vector2(640, 494))
	_check(game.ui_state == "menu", "KEMBALI dari pengaturan harus kembali ke menu utama.")

	game.ui_state = "season_complete"
	game.ending = true
	game.menu = false
	var escape := InputEventKey.new()
	escape.keycode = KEY_ESCAPE
	escape.pressed = true
	game._input(escape)
	_check(game.ui_state == "menu" and not game.ending, "Escape pada layar season selesai harus mengikuti jalur KEMBALI.")

	if failures.is_empty():
		print("Back navigation smoke test passed: touch, mouse, return targets, and completed-season controls.")	
		game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
		return
	for failure in failures:
		push_error(failure)
	game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	quit(1)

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

func _tap_mouse(game: Node, position: Vector2) -> void:
	var press := InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.position = position
	press.pressed = true
	game._input(press)

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)
