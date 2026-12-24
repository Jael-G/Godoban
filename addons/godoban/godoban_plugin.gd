@tool
extends EditorPlugin

const MainScreen = preload("res://addons/godoban/godoban_main_screen.tscn")

var screen: Control
var dock: EditorDock

func _store() -> Variant:
	return screen.get("store") if screen else null

func _enter_tree() -> void:
	screen = MainScreen.instantiate()
	
	if _supports_docking():
		dock = EditorDock.new()
		dock.add_child(screen)
		
		dock.title = "Godoban"
		dock.dock_icon = _get_plugin_icon()
		
		dock.default_slot = EditorDock.DOCK_SLOT_MAIN_SCREEN
		dock.available_layouts = EditorDock.DOCK_LAYOUT_MAIN_SCREEN | EditorDock.DOCK_LAYOUT_FLOATING
		
		add_dock(dock)
	else:
		EditorInterface.get_editor_main_screen().add_child(screen)
		_make_visible(false)

func _exit_tree() -> void:
	if dock:
		remove_dock(dock)
		dock.queue_free()
		dock = null
	if screen:
		var s = _store()
		if s:
			s.save_now()
		screen.queue_free()
		screen = null

func _has_main_screen() -> bool:
	return true

func _make_visible(visible: bool) -> void:
	if screen:
		screen.visible = visible

func _get_plugin_name() -> String:
	return "Godoban"

func _get_plugin_icon() -> Texture2D:
	return load("res://addons/godoban/icon.svg")

func _apply_changes() -> void:
	var s = _store()
	if s:
		s.save_now()

func _supports_docking() -> bool:
	var v = Engine.get_version_info()
	
	if v.major >= 4 and v.minor >= 8:
		return true
	else:
		return false
