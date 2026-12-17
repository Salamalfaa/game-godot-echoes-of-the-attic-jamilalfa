extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")

var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run_checks")

func _run_checks() -> void:
	_check(not bool(ProjectSettings.get_setting("input_devices/pointing/emulate_mouse_from_touch", true)), "Sentuhan Android tidak boleh digandakan menjadi klik mouse.")
	var game: Node = MAIN_SCENE.instantiate()
	root.add_child(game)
	await process_frame
	game.ui_state = "game"
	game.menu = false
	game.ending = false
	game.intro_timer = 0.0
	game.touch_ui = true

	game.level = 1
	game.note_hint = true
	_check(game._touch_puzzle_button_count() == 3, "Puzzle melodi harus menampilkan tombol angka 1–3.")
	_check(game._touch_number_button_rect(1).size == Vector2(92, 56), "Tombol angka melodi harus besar dan nyaman disentuh.")
	for number in [1, 3, 2, 1]:
		_tap_number(game, number)
	_check(game.music_solved, "Tombol sentuh harus menerima urutan melodi 1–3–2–1.")
	_check(game._touch_puzzle_button_count() == 0, "Keypad melodi harus hilang setelah puzzle selesai.")

	game.level = 3
	game.level3_complete = false
	game.player = Vector2(640, 345)
	game.attic_input.clear()
	_check(game._touch_puzzle_button_count() == 7, "Puzzle ingatan harus menyediakan tombol 1–7.")
	_check(game._touch_number_button_rect(1).size == Vector2(58, 56), "Tombol puzzle 1–7 harus seragam dan nyaman disentuh.")
	for number in range(1, 8):
		_tap_number(game, number)
	_check(game.level3_complete, "Tombol sentuh 1–7 harus menyelesaikan urutan halaman.")

	game.level = 8
	game.player = Vector2(640, 360)
	game.campaign_clues.clear()
	for clue in range(3):
		game.campaign_clues.append(clue)
	game.campaign_input.clear()
	game.campaign_puzzle_solved = false
	_check(game._touch_puzzle_button_count() == 3, "Puzzle sequence episode campaign harus memakai keypad 1–3.")
	for number in [2, 1, 3]:
		_tap_number(game, number)
	_check(game.campaign_puzzle_solved, "Keypad campaign harus memasukkan pola Episode 1 Season 2.")

	if failures.is_empty():
		print("Mobile puzzle buttons smoke test passed: melodi, halaman ingatan, and campaign sequence.")
		game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
		return
	for failure in failures:
		push_error(failure)
	game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	quit(1)

func _tap_number(game: Node, number: int) -> void:
	var rect: Rect2 = game._touch_number_button_rect(number)
	var event := InputEventScreenTouch.new()
	event.index = 4
	event.position = rect.get_center()
	event.pressed = true
	game._game_input(event)
	event = InputEventScreenTouch.new()
	event.index = 4
	event.position = rect.get_center()
	event.pressed = false
	game._game_input(event)

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)
