extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")

func _initialize() -> void:
	call_deferred("_run_shutdown_check")

func _run_shutdown_check() -> void:
	var game: Node = MAIN_SCENE.instantiate()
	root.add_child(game)
	await create_timer(5.5).timeout
	var failures: Array[String] = []
	if game.ui_state != "menu":
		failures.append("Game harus menyelesaikan boot dan mencapai menu utama (state: %s)." % game.ui_state)
	var active_audio := false
	for child in game.get_children():
		if child is AudioStreamPlayer and child.stream != null:
			active_audio = true
	game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	if game.ui_state != "quit_confirm":
		failures.append("Permintaan tutup harus menampilkan popup konfirmasi dulu.")
	game.quit_confirmation_choice = 0
	game._confirm_quit()
	if not game.close_in_progress:
		failures.append("Permintaan tutup harus memulai penutupan bertahap.")
	if active_audio and not game.audio_streams.is_empty():
		failures.append("Stream audio harus dilepas sebelum aplikasi berhenti.")
	for child in game.get_children():
		if child is AudioStreamPlayer:
			if child.stream != null:
				failures.append("Audio player harus melepaskan stream sebelum aplikasi berhenti.")
	if not failures.is_empty():
		for failure in failures:
			push_error(failure)
		await process_frame
		quit(1)
		return
	print("Graceful shutdown smoke test passed: close request releases active audio before exit.")
