extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")

var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run_checks")

func _run_checks() -> void:
	var game: Node = MAIN_SCENE.instantiate()
	root.add_child(game)
	await process_frame
	game.ui_state = "game"
	game.menu = false
	game.ending = false
	game.intro_timer = 0.0
	game.touch_ui = true

	_send_touch(game, 0, Vector2(145, 565), true)
	_check(game.touch_active, "Joystick harus aktif saat jari pertama menyentuh area joystick.")
	var drag := InputEventScreenDrag.new()
	drag.index = 0
	drag.position = Vector2(180, 565)
	game._game_input(drag)
	_check(not game.touch_vector.is_zero_approx(), "Gerakan joystick harus diperbarui oleh jari yang memulainya.")

	_send_touch(game, 1, game.TOUCH_ACTION_CENTERS["breath"], true)
	_check(game.touch_breath_active, "Tombol napas harus aktif saat ditekan.")
	_send_touch(game, 2, game.TOUCH_ACTION_CENTERS["lantern"], true)
	_send_touch(game, 2, game.TOUCH_ACTION_CENTERS["lantern"], false)
	_check(game.touch_active, "Lepas jari tombol lentera tidak boleh melepas joystick yang masih ditahan.")
	_check(game.touch_breath_active, "Lepas jari tombol lentera tidak boleh melepas tombol napas yang masih ditahan.")
	_check(not game.touch_vector.is_zero_approx(), "Joystick harus tetap bergerak setelah sentuhan tombol lain dilepas.")

	_send_touch(game, 1, game.TOUCH_ACTION_CENTERS["breath"], false)
	_check(not game.touch_breath_active, "Tombol napas harus berhenti saat jari napas dilepas.")
	_check(game.touch_active, "Melepas napas tidak boleh menghentikan joystick yang masih ditahan.")
	_send_touch(game, 0, Vector2(180, 565), false)
	_check(not game.touch_active and game.touch_vector.is_zero_approx(), "Joystick harus berhenti saat jari joystick dilepas.")

	game.active_save_slot = 0
	if failures.is_empty():
		print("Mobile multitouch smoke test passed.")
		game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
		return
	for failure in failures:
		push_error(failure)
	game._release_audio_players()
	quit(1)

func _send_touch(game: Node, index: int, position: Vector2, pressed: bool) -> void:
	var event := InputEventScreenTouch.new()
	event.index = index
	event.position = position
	event.pressed = pressed
	game._game_input(event)

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)
