extends Node3D

const START_TIME = 20

@onready var scene_base : XRToolsSceneBase = XRTools.find_xr_ancestor(self, "*", "XRToolsSceneBase")
@onready var web_fade: ColorRect = $"../WebFade"

@export var rain: GPUParticles3D
@export var rain2: GPUParticles3D
@export var drops: GPUParticles3D
@export var rain_audio: AudioStreamPlayer

@export var env: WorldEnvironment
@export var light: DirectionalLight3D

@export var fade: MeshInstance3D
@export var door: Node3D
@export var follow: PathFollow3D
@export var anim: AnimationPlayer
@export var teacher_anim: AnimationPlayer
@export var children2: Node3D

@export var old_board: Node3D
@export var new_board: Node3D

@export var old_table: Node3D
@export var new_table: Node3D

@export var old_walls: Node3D
@export var new_walls: Node3D

@export var tables: Node3D

@export var audio: AudioStreamPlayer
const group = preload("uid://cd1nsfnweynvd")
const rep_audio = preload("uid://dju4xmdxofqlf")
const knock = preload("uid://bsn0xs3cmlfe2")
const end = preload("uid://cunvj0dpwyd4u")
const music = preload("uid://k0hpcn6qfwnb")

const rep_audio_english = preload("uid://b3emj8pdmr6yw")
const end_english = preload("uid://cwrwvx5i4dqgj")
const group_english = preload("uid://dmu1xm6nxhhx8")


@export var children: Node3D

@export var subtitles: Node3D

signal next

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	prepare_materials([old_board, old_table, old_walls, new_board, new_table, tables, new_walls, children, children2, follow, teacher_anim.get_parent()])
	
	var childs = children2.find_children("*", "MeshInstance3D", true, true)
	for c: MeshInstance3D in childs:
		var mat: StandardMaterial3D = c.get_active_material(0)
		mat.albedo_color.a = 0
	children2.visible = false
	
	
	new_board.visible = false
	new_walls.visible = false
	new_table.visible = false
	
	follow.progress_ratio = 0
	
	var mat = fade.get_active_material(0)
	mat.set_shader_parameter("alpha", 1)
	var tween: Tween = create_tween()
	tween.tween_property(mat, "shader_parameter/alpha", 0, 1)
	
	await get_tree().create_timer(START_TIME).timeout
	
	audio.stream = knock
	audio.play()
	
	await audio.finished
	teacher_anim.play("Idle_Listening", 0.4)
	tween = create_tween()
	tween.tween_property(door, "rotation_degrees:y", 75, 1).set_ease(Tween.EASE_OUT)
	tween.tween_property(follow, "progress_ratio", 1, 3)
	await tween.finished
	anim.play("wave", .4)
	if !Global.language: 
		subtitles.first_subtitles() 
	else: 
		subtitles.first_subtitles_english()
	audio.stream = rep_audio if Global.language == false else rep_audio_english
	audio.play()
	await get_tree().create_timer(2 if !Global.language else 1.3).timeout
	anim.play("looking", .4)
	audio.stream = group if Global.language == false else group_english
	audio.play()
	await audio.finished
	audio.stream = rep_audio if Global.language == false else rep_audio_english
	audio.play(2 if !Global.language else 1.3)
	await audio.finished
	
	fade_out_people()
	tween = create_tween()
	rain.emitting = false
	rain2.emitting = false
	drops.emitting = false
	tween.set_parallel()
	tween.tween_property(light, "light_energy", .8, 3)
	var sky: PanoramaSkyMaterial = env.environment.sky.sky_material
	#tween.tween_property(sky, "energy_multiplier", 1, 3)
	tween.tween_property(rain_audio, "volume_db", -30, 3)
	await tween.finished
	rain_audio.stream = music
	tween = create_tween()
	tween.tween_property(rain_audio, "volume_db", 0, 3)
	rain_audio.play()
	
	add_tables()
	await next
	replace(old_table, new_table)
	await next
	replace(old_walls, new_walls)
	await next
	replace(old_board, new_board)
	await next
	bring_people_back()
	await get_tree().create_timer(2).timeout
	tween = create_tween()
	tween.tween_property(rain_audio, "volume_db", -50, 1.5)
	audio.stream = end if Global.language == false else end_english
	if !Global.language:
		subtitles.second_subtitles()
	else:
		subtitles.second_subtitles_english()
	audio.play()
	await audio.finished
	await get_tree().create_timer(3).timeout
	if scene_base:
		scene_base.load_scene("res://Scenes/menu.tscn")
	else:
		web_fade.fade()
		await web_fade.tween.finished
		get_tree().change_scene_to_file("res://Scenes/menu_ui.tscn")

func prepare_materials(objs) -> void:
	for obj in objs:
		var meshes = obj.find_children("*", "MeshInstance3D", true, true)
		for m: MeshInstance3D in meshes:
			for i in m.get_surface_override_material_count():
				var mat: StandardMaterial3D = m.get_active_material(i).duplicate()
				mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_ALWAYS
				mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
				mat.cull_mode = BaseMaterial3D.CULL_BACK
				m.set_surface_override_material(i, mat)

func bring_people_back() -> void:
	children2.visible = true
	follow.visible = true
	teacher_anim.get_parent().visible = true
	var tween: Tween = create_tween()
	tween.set_parallel()
	var rep = follow.find_children("*", "MeshInstance3D")
	for m: MeshInstance3D in rep:
		var mat: StandardMaterial3D = m.get_active_material(0)
		tween.tween_property(mat, "albedo_color:a", 1, 1)
	var teach = teacher_anim.get_parent().find_children("*", "MeshInstance3D")
	for t: MeshInstance3D in teach:
		var mat: StandardMaterial3D = t.get_active_material(0)
		tween.tween_property(mat, "albedo_color:a", 1, 1)
	var childs = children2.find_children("*", "MeshInstance3D")
	for c: MeshInstance3D in childs:
		var mat: StandardMaterial3D = c.get_active_material(0)
		tween.tween_property(mat, "albedo_color:a", 1, 1)
	var anims = children2.find_children("*", "AnimationPlayer")
	for a: AnimationPlayer in anims:
		a.play("stand_to_sit")
		a.pause()
	await tween.finished
	for c: MeshInstance3D in childs:
		pass
	for a: AnimationPlayer in anims:
		a.play()

func replace(first, second) -> void:
	var first_meshes = first.find_children("*", "MeshInstance3D")
	var second_meshes = second.find_children("*", "MeshInstance3D")

	second.visible = true
	var end_pos = second.position.y
	second.position.y += 1
	
	var tween: Tween = create_tween()
	tween.set_parallel()
	for mesh: MeshInstance3D in first_meshes:
		var mat: StandardMaterial3D = mesh.get_active_material(0)
		tween.tween_property(mat, "albedo_color:a", 0, 1)
	for mesh: MeshInstance3D in second_meshes:
		var mat: StandardMaterial3D = mesh.get_active_material(0)
		if mesh.visible == false or mat.albedo_color.a == 0: continue
		tween.tween_property(mat, "albedo_color:a", 1, 1)
	tween.tween_property(second, "position:y", end_pos, 1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)
	
	await tween.finished
	first.visible = false
	await get_tree().create_timer(2).timeout
	next.emit()

func fade_out_people() -> void:
	var tween: Tween = create_tween()
	tween.set_parallel()
	var childs = children.find_children("*", "MeshInstance3D")
	for c: MeshInstance3D in childs:
		for i in c.get_surface_override_material_count():
			var mat: StandardMaterial3D = c.get_active_material(i)
			tween.tween_property(mat, "albedo_color:a", 0, 1)
	var rep = follow.find_children("*", "MeshInstance3D")
	for m: MeshInstance3D in rep:
		for i in m.get_surface_override_material_count():
			var mat: StandardMaterial3D = m.get_active_material(i)
			tween.tween_property(mat, "albedo_color:a", 0, 1)
	var teach = teacher_anim.get_parent().find_children("*", "MeshInstance3D")
	for t: MeshInstance3D in teach:
		for i in t.get_surface_override_material_count():
			var mat: StandardMaterial3D = t.get_active_material(i)
			tween.tween_property(mat, "albedo_color:a", 0, 1)
	await tween.finished
	children.visible = false
	follow.visible = false
	teacher_anim.get_parent().visible = false

func add_tables() -> void:
	tables.visible = true
	var children = tables.get_children()
	var tween: Tween = create_tween()
	tween.set_parallel()
	
	var delay = 0
	for t in children:
		var meshes = t.find_children("*", "MeshInstance3D")
		var end_pos = t.position.y
		t.position.y += 1
		for m: MeshInstance3D in meshes:
			for i in m.get_surface_override_material_count():
				var mat: StandardMaterial3D = m.get_active_material(i)
				mat.albedo_color.a = 0
				tween.tween_property(mat, "albedo_color:a", 1, 0.5).set_ease(Tween.EASE_OUT).set_delay(delay)
		tween.tween_property(t, "position:y", end_pos, 0.5).set_ease(Tween.EASE_OUT).set_delay(delay)
		delay += 0.5
	
	await tween.finished
	next.emit()
