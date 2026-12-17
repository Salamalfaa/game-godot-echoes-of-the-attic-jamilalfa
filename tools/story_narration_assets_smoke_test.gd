extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")

var failures: Array[String] = []
var checked_assets := 0

func _initialize() -> void:
	call_deferred("_run_checks")

func _run_checks() -> void:
	var game: Node = MAIN_SCENE.instantiate()
	root.add_child(game)
	await process_frame
	game.restoring_save = true

	for sequence in game.STORY_SEQUENCES:
		game._begin_story(sequence, "game")
		for index in range(game.story_cards.size()):
			game.story_index = index
			_check_asset(game)

	for page in range(1, game.DIARY_TEXT.size() + 1):
		game._begin_story("diary", "game", page)
		_check_asset(game)

	for level in range(1, game.TOTAL_CAMPAIGN_EPISODES + 1):
		game.level = level
		game.campaign_choice = 0
		game._begin_story("episode_intro", "game")
		_check_asset(game)
		game._begin_story("episode_outro", "game")
		_check_asset(game)
		var episode: Dictionary = game.STORY_CATALOG.episode_for_level(level)
		if str(episode.get("mechanic", "")) == "choice":
			for choice in range(1, 4):
				game.campaign_choice = choice
				game._begin_story("episode_outro", "game")
				_check_asset(game)

	game._begin_story("campaign_finale", "game")
	_check_asset(game)
	_check(checked_assets == 73, "Harus ada 73 aset narasi untuk semua cerita dan pilihan.")
	game._begin_story("opening", "game")
	game._start_story_card_voice()
	_check(game.story_voice_active and game.story_voice_uses_asset, "Kartu cerita harus memutar audio WAV yang sudah disimpan.")
	_check(game.story_audio_player.stream is AudioStreamWAV, "Player narasi harus memakai stream WAV.")
	_check(game.story_audio_player.playing, "Audio WAV narasi harus mulai diputar.")
	game._stop_story_voice()

	if failures.is_empty():
		print("Story narration smoke test passed: %d WAV assets map to every story card." % checked_assets)
		game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
		return
	for failure in failures:
		push_error(failure)
	game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	quit(1)

func _check_asset(game: Node) -> void:
	var path: String = game._story_voice_asset_path()
	_check(FileAccess.file_exists(path), "Aset narasi tidak ditemukan: %s" % path)
	if FileAccess.file_exists(path):
		var stream = load(path)
		_check(stream is AudioStreamWAV, "Aset narasi harus WAV: %s" % path)
		if stream is AudioStreamWAV:
			_check(stream.get_length() > 0.1, "Aset narasi kosong: %s" % path)
	checked_assets += 1

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)
