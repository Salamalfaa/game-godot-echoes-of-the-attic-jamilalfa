extends SceneTree

const MAIN_SCENE = preload("res://scenes/main.tscn")
const STORY_CATALOG = preload("res://scripts/story_catalog.gd")
const CLUE_POSITIONS := [Vector2(275,248), Vector2(640,520), Vector2(1035,252)]
const ROUTE_POSITIONS := [Vector2(440,335), Vector2(640,245), Vector2(840,335)]
const PUZZLE_ANCHOR := Vector2(640,360)
const EXIT_POSITION := Vector2(1130,560)

func _initialize() -> void:
	call_deferred("_run_campaign_checks")

func _run_campaign_checks() -> void:
	var game: Variant = MAIN_SCENE.instantiate()
	root.add_child(game)
	await process_frame
	game.ui_state = "seasons"
	game.season_browser_index = 0
	game.episode_browser_index = 0
	game._season_browser_key(KEY_RIGHT)
	game._season_browser_key(KEY_DOWN)
	assert(game.season_browser_index == 1 and game.episode_browser_index == 1, "Navigasi arsip season/episode harus berfungsi.")
	game._season_browser_key(KEY_ENTER)
	assert(game.selected_start_level == 9 and game.ui_state == "slots", "Pemilihan season harus membuka episode yang dipilih.")
	game.chapter_select_launch = false
	game.ui_state = "game"
	game._start_game(1)
	game.ui_state = "game"
	game.player = Vector2(640,350)
	game.npc_focus_id = ""
	game._interact()
	for note in [1,3,2,1]: game._music_note(note)
	assert(game.music_solved, "Puzzle melodi Episode 1 harus selesai.")
	game.player = Vector2(370,505)
	game.npc_focus_id = ""
	game._interact()
	assert(1 in game.diary_found, "Halaman pertama Episode 1 harus dapat dikumpulkan.")
	game.ui_state = "game"
	game.player = Vector2(1060,250)
	game.npc_focus_id = ""
	game._interact()
	assert(game.level == 2 and game.story_sequence == "chapter_two", "Episode 1 harus membuka Episode 2.")
	assert(game._is_episode_completed(1), "Episode 1 harus ditandai selesai setelah pintu loteng dibuka.")
	game.shadow_puzzle_solved = true
	game.diary_found.clear()
	for page in [1,2,3,4,5,6]: game.diary_found.append(page)
	game._collect_diary(7)
	game.ui_state = "game"
	game.player = Vector2(760,360)
	game.npc_focus_id = ""
	game._interact()
	assert(game.level == 3 and game.story_sequence == "chapter_three", "Puzzle dan diari Episode 2 harus membuka Episode 3.")
	assert(game._is_episode_completed(2), "Episode 2 harus ditandai selesai setelah teka-teki dan diari tuntas.")
	game.ui_state = "game"
	game.player = Vector2(640,345)
	for memory in range(1,8): game._music_note(memory)
	assert(game.story_sequence == "episode_outro" and game.pending_episode_level == 4, "Episode 3 harus menyambung ke Episode 4.")
	assert(game._is_episode_completed(3), "Episode 3 harus ditandai selesai setelah urutan ingatan lengkap.")
	for selected_level in [2,3]:
		game.chapter_select_launch = true
		game._start_game(selected_level)
		assert(game.story_sequence == "episode_intro", "Episode %d harus bisa diluncurkan langsung." % selected_level)
		assert(game.diary_found.size() == selected_level - 1 if selected_level == 2 else game.diary_found.size() == 7, "Konteks diari untuk episode pilihan keliru.")
		game.chapter_select_launch = false
		await process_frame
	for global_level in range(4,22):
		game._start_game(global_level)
		assert(game.level == global_level, "Episode %d gagal dimuat." % global_level)
		assert(game.story_sequence == "episode_intro", "Episode %d tidak punya adegan pembuka." % global_level)
		var episode: Dictionary = STORY_CATALOG.episode_for_level(global_level)
		assert(str(game.story_cards[0]["visual"]) == str(episode["environment"]), "Latar cerita episode %d tidak terhubung." % global_level)
		game.ui_state = "game"
		game.npc_focus_id = ""
		for clue_index in range(3):
			game.player = CLUE_POSITIONS[clue_index]
			game.npc_focus_id = ""
			game._interact_campaign_episode()
			assert(clue_index in game.campaign_clues, "Petunjuk %d episode %d tidak bisa diambil." % [clue_index + 1, global_level])
		var mechanic := str(episode["mechanic"])
		var pattern: Array = episode.get("pattern", [1,2,3])
		match mechanic:
			"sequence":
				game.player = PUZZLE_ANCHOR
				for number in pattern: game._campaign_puzzle_note(int(number))
			"choice":
				game.player = PUZZLE_ANCHOR
				game._campaign_puzzle_note(3)
				assert(game.campaign_choice == 3, "Pilihan pemain harus disimpan.")
			"timing":
				game.player = PUZZLE_ANCHOR
				game.time = 0.1
				game._campaign_puzzle_note(1)
			"route":
				for marker in pattern:
					game.player = ROUTE_POSITIONS[int(marker) - 1]
					game.npc_focus_id = ""
					game._interact_campaign_episode()
			"align", "delivery":
				game.player = PUZZLE_ANCHOR
				game.npc_focus_id = ""
				game._interact_campaign_episode()
		assert(game.campaign_puzzle_solved, "Puzzle %s episode %d tidak bisa diselesaikan." % [mechanic, global_level])
		game.player = EXIT_POSITION
		game.npc_focus_id = ""
		game._interact_campaign_episode()
		assert(game.story_sequence == "episode_outro", "Episode %d tidak memiliki transisi penutup." % global_level)
		if mechanic == "choice":
			var outcomes: Array = episode["choice_outcomes"]
			assert(str(game.story_cards[0]["body"]) == str(outcomes[2]), "Pilihan harus mengubah narasi penutup.")
		if STORY_CATALOG.episode_number_for_level(global_level) < 7:
			assert(game.pending_episode_level == global_level + 1, "Episode %d tidak menyambung ke episode berikutnya." % global_level)
			game._finish_story_transition()
			assert(game.level == global_level + 1 and game.story_sequence == "episode_intro", "Transisi dari episode %d gagal." % global_level)
		else:
			assert(game.season_completed, "Episode final season %d tidak menandai penyelesaian." % global_level)
			game._finish_story_transition()
			if global_level < 21:
				assert(game.ui_state == "season_complete", "Layar selesai season %d tidak muncul." % global_level)
				game._season_complete_key(KEY_ENTER)
				assert(game.ui_state == "seasons" and game.season_browser_index == STORY_CATALOG.season_index_for_level(global_level) + 1, "Season berikutnya tidak dapat dibuka.")
			else:
				assert(game.story_sequence == "campaign_finale", "Kampanye harus menampilkan narasi final.")
				game._finish_story_transition()
				assert(game.ui_state == "season_complete", "Layar akhir kampanye tidak muncul.")
		game.queue_redraw()
		await process_frame
	await create_timer(0.7).timeout
	game._notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
	assert(game.ui_state == "quit_confirm", "Permintaan tutup harus menampilkan konfirmasi keluar.")
	game.quit_confirmation_choice = 0
	game._confirm_quit()
	assert(game.close_in_progress, "Kampanye harus ditutup lewat jalur penutupan aplikasi yang normal.")
	print("Campaign smoke test passed: browser, original Season 1 flow, and campaign episodes 4–21.")
