extends Control

@onready var check_button: CheckButton = $CheckButton

# Find the XRToolsSceneBase ancestor of the current node
@onready var scene_base : XRToolsSceneBase = XRTools.find_xr_ancestor(self, "*", "XRToolsSceneBase")

func _on_button_pressed() -> void:
	if not scene_base:
		return

	scene_base.load_scene("res://Scenes/exp1.tscn")

func _on_button_2_pressed() -> void:
	if not scene_base:
		return

	scene_base.load_scene("res://Scenes/exp2.tscn")

func _on_button_3_pressed() -> void:
	if not scene_base:
		return

	scene_base.load_scene("res://Scenes/exp3.tscn")

func _on_check_button_toggled(toggled_on: bool) -> void:
	check_button.text = "English" if toggled_on else "عربي"
	Global.language = toggled_on
