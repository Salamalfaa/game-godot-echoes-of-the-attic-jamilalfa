extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")
const MANIFEST_PATH := "res://.godot/story_narration_manifest.json"

var entries: Array[Dictionary] = []

func _initialize() -> void:
	call_deferred("_export_manifest")

func _export_manifest() -> void:
	var game: Node = MAIN_SCENE.instantiate()
	game.restoring_save = true
	for sequence in game.STORY_SEQUENCES:
		var cards: Array = game.STORY_SEQUENCES[sequence]
		for index in range(cards.size()):
			_add_entry("%s_%02d" % [sequence, index + 1], str(cards[index].get("body", "")))

	for page in range(1, game.DIARY_TEXT.size() + 1):
		game._begin_story("diary", "game", page)
		_add_current_card("diary_%02d" % page, game)

	for level in range(1, game.TOTAL_CAMPAIGN_EPISODES + 1):
		game.level = level
		game.campaign_choice = 0
		game._begin_story("episode_intro", "game")
		_add_current_card("episode_%02d_intro" % level, game)
		game._begin_story("episode_outro", "game")
		_add_current_card("episode_%02d_outro" % level, game)
		var episode: Dictionary = game.STORY_CATALOG.episode_for_level(level)
		var outcomes: Array = episode.get("choice_outcomes", [])
		if str(episode.get("mechanic", "")) == "choice" and outcomes.size() == 3:
			for choice in range(1, 4):
				game.campaign_choice = choice
				game._begin_story("episode_outro", "game")
				_add_current_card("episode_%02d_outro_choice_%d" % [level, choice], game)

	game._begin_story("campaign_finale", "game")
	_add_current_card("campaign_finale", game)

	var file := FileAccess.open(MANIFEST_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Manifest narasi gagal dibuat: %s" % error_string(FileAccess.get_open_error()))
		game.free()
		quit(1)
		return
	file.store_string(JSON.stringify(entries, "\t"))
	file.close()
	print("Exported %d story voice lines to %s" % [entries.size(), MANIFEST_PATH])
	game.free()
	quit()

func _add_current_card(asset_id: String, game: Node) -> void:
	if not game.story_cards.is_empty():
		_add_entry(asset_id, str(game.story_cards[game.story_index].get("body", "")))

func _add_entry(asset_id: String, text: String) -> void:
	if text.strip_edges().is_empty():
		push_error("Teks narasi kosong untuk aset %s." % asset_id)
		return
	entries.append({"id": asset_id, "text": text})
