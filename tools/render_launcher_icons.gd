extends SceneTree

const ICONS := "res://assets/icons/"

func _initialize() -> void:
	var background := _load_svg(ICONS + "launcher_background.svg")
	var foreground := _load_svg(ICONS + "launcher_foreground.svg")
	var monochrome := _load_svg(ICONS + "launcher_monochrome.svg")
	if background == null or foreground == null or monochrome == null:
		quit(1)
		return

	var app_icon := background.duplicate()
	app_icon.blend_rect(foreground, Rect2i(Vector2i.ZERO, foreground.get_size()), Vector2i.ZERO)
	if not _save_png(app_icon, ICONS + "echoes_of_the_attic.png", 512):
		quit(1)
		return
	if not _save_png(app_icon, ICONS + "launcher_main_192.png", 192):
		quit(1)
		return
	if not _save_png(foreground, ICONS + "launcher_adaptive_foreground_432.png", 432):
		quit(1)
		return
	if not _save_png(background, ICONS + "launcher_adaptive_background_432.png", 432):
		quit(1)
		return
	if not _save_png(monochrome, ICONS + "launcher_adaptive_monochrome_432.png", 432):
		quit(1)
		return
	print("Generated Echoes of the Attic launcher icons.")
	quit()

func _load_svg(path: String) -> Image:
	var image := Image.new()
	var error: int = image.load_svg_from_buffer(FileAccess.get_file_as_bytes(path))
	if error != OK:
		push_error("Could not render icon source: " + path)
		return null
	return image

func _save_png(source: Image, path: String, size: int) -> bool:
	var image := source.duplicate()
	image.resize(size, size, Image.INTERPOLATE_LANCZOS)
	var error: int = image.save_png(ProjectSettings.globalize_path(path))
	if error != OK:
		push_error("Could not save icon: " + path)
		return false
	return true
