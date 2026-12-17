extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")

var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run_checks")

func _run_checks() -> void:
	var game: Node = MAIN_SCENE.instantiate()
	root.add_child(game)
	await process_frame
	game.completed_episode_levels.clear()
	for completed_level in [1, 4]:
		game.completed_episode_levels.append(completed_level)
	_check(game._episode_status_label(1) == "SELESAI", "Episode yang sudah tamat harus berlabel SELESAI.")
	_check(game._episode_status_label(2) == "MAINKAN", "Episode yang belum tamat harus tetap berlabel MAINKAN.")

	game.ui_state = "seasons"
	game.season_browser_index = 0
	game.episode_browser_index = 0
	_move_cursor(game, Vector2(400, 245 + 4 * 42 + 18))
	_check(game.episode_browser_index == 4, "Pilihan episode harus mengikuti baris yang diarahkan cursor.")
	_check(game.pointer_hover_control == "season_episode" and game.pointer_hover_index == 4, "Hover episode harus ditandai untuk efek visual.")
	_move_cursor(game, Vector2(175, 360))
	_check(game.pointer_hover_control == "season_previous", "Tombol season sebelumnya harus merespons hover.")
	_move_cursor(game, Vector2(640, 590))
	_check(game.pointer_hover_control == "season_select", "Tombol pilih episode harus merespons hover.")
	_move_cursor(game, Vector2(640, 640))
	_check(game.pointer_hover_control == "season_back", "Tombol kembali harus merespons hover.")

	game.ui_state = "season_complete"
	game.episode_browser_index = 0
	_move_cursor(game, Vector2(400, 245 + 2 * 42 + 18))
	_check(game.episode_browser_index == 2, "Hover episode juga harus berfungsi pada layar season selesai.")
	game.level = 14
	game._complete_campaign_episode()
	_check(game._episode_status_label(14) == "SELESAI", "Episode harus ditandai selesai saat outro dimulai.")

	if failures.is_empty():
		print("Season browser interaction smoke test passed: episode status and cursor hover selection.")
		game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
		return
	for failure in failures:
		push_error(failure)
	game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	quit(1)

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func _move_cursor(game: Node, position: Vector2) -> void:
	var motion := InputEventMouseMotion.new()
	motion.position = position
	game._input(motion)
