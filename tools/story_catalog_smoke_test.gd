extends SceneTree

const STORY_CATALOG = preload("res://scripts/story_catalog.gd")

func _initialize() -> void:
	assert(STORY_CATALOG.SEASONS.size() == 3, "Katalog harus memiliki tiga season.")
	var total_episodes := 0
	for season_index in range(STORY_CATALOG.SEASONS.size()):
		var season: Dictionary = STORY_CATALOG.season_at(season_index)
		var episodes: Array = STORY_CATALOG.episodes_for_season(season_index)
		assert(episodes.size() == 7, "Setiap season harus memiliki tujuh episode.")
		assert(str(season.get("status", "")) == "PLAYABLE", "Semua season harus dapat dipilih.")
		for episode_index in range(episodes.size()):
			var episode: Dictionary = episodes[episode_index]
			assert(bool(episode.get("playable", false)), "Setiap episode harus aktif.")
			assert(not str(episode.get("objective", "")).is_empty(), "Episode harus memiliki objektif.")
			assert(not str(episode.get("summary", "")).is_empty(), "Episode harus memiliki ringkasan cerita.")
			var global_level := STORY_CATALOG.global_level(season_index, episode_index)
			var mapped: Dictionary = STORY_CATALOG.episode_for_level(global_level)
			assert(int(mapped["season_index"]) == season_index, "Pemetaan season global keliru.")
			assert(int(mapped["number"]) == episode_index + 1, "Pemetaan episode global keliru.")
			if global_level >= 4:
				assert(str(mapped.get("environment", "")).length() > 0, "Episode lanjutan harus punya lingkungan.")
				assert((mapped.get("clues", []) as Array).size() == 3, "Tiap episode lanjutan harus punya tiga petunjuk.")
				assert((mapped.get("npc_lines", []) as Array).size() >= 2, "Tiap episode lanjutan harus punya dialog NPC.")
				var mechanic := str(mapped.get("mechanic", ""))
				assert(mechanic in ["sequence", "route", "align", "delivery", "choice", "timing"], "Jenis puzzle tidak dikenali.")
				if mechanic == "choice":
					assert((mapped.get("choice_outcomes", []) as Array).size() == 3, "Pilihan harus memiliki tiga akibat cerita.")
				assert(not str(mapped.get("intro", "")).is_empty() and not str(mapped.get("outro", "")).is_empty(), "Episode harus punya pembuka dan penutup.")
			total_episodes += 1
	assert(total_episodes == 21, "Kampanye harus berisi 21 episode.")
	assert(STORY_CATALOG.episode_for_level(3)["title"] == "Nama di Balik Bayangan")
	var found_neighbor := false
	for echo in STORY_CATALOG.echoes_for_level(1, 1):
		found_neighbor = found_neighbor or str(echo["id"]) == "neighbor_foyer"
	assert(found_neighbor, "NPC Bu Sari harus muncul setelah halaman pertama.")
	assert(STORY_CATALOG.echoes_for_campaign_level(4, 0).size() == 1, "Episode 4 harus punya NPC interaktif.")
	print("Story catalog smoke test passed: 3 seasons, 21 playable episodes, story data and NPC links.")
	quit(0)
