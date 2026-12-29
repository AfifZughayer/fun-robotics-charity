extends Control

@onready var check_button: CheckButton = $CheckButton
@onready var web_fade: ColorRect = $WebFade

# Find the XRToolsSceneBase ancestor of the current node
@onready var scene_base : XRToolsSceneBase = XRTools.find_xr_ancestor(self, "*", "XRToolsSceneBase")

func _ready() -> void:
	check_button.button_pressed = Global.language
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_pressed() -> void:
	if not scene_base:
		web_fade.fade()
		await web_fade.tween.finished
		get_tree().change_scene_to_file("res://Scenes/exp1_web.tscn")
		return

	scene_base.load_scene("res://Scenes/exp1.tscn")

func _on_button_2_pressed() -> void:
	if not scene_base:
		web_fade.fade()
		await web_fade.tween.finished
		get_tree().change_scene_to_file("res://Scenes/exp2_web.tscn")
		return

	scene_base.load_scene("res://Scenes/exp2.tscn")

func _on_button_3_pressed() -> void:
	if not scene_base:
		web_fade.fade()
		await web_fade.tween.finished
		get_tree().change_scene_to_file("res://Scenes/exp3_web.tscn")
		return

	scene_base.load_scene("res://Scenes/exp3.tscn")

func _on_check_button_toggled(toggled_on: bool) -> void:
	check_button.text = "English" if toggled_on else "عربي"
	Global.language = toggled_on
