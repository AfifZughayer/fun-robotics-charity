extends Node3D

const START_TIME = 20
const MONOLGUE_TIME = 10

@export var rain: GPUParticles3D
@export var rain2: GPUParticles3D
@export var drops: GPUParticles3D

@export var env: WorldEnvironment
@export var light: DirectionalLight3D
@export var audio: AudioStreamPlayer

@export var fade: MeshInstance3D
@export var door: Node3D
@export var follow: PathFollow3D
@export var anim: AnimationPlayer

@export var old_board: Node3D
@export var new_board: Node3D

@export var old_table: Node3D
@export var new_table: Node3D

@export var old_walls: Node3D
@export var new_walls: Node3D

@export var trash_can: Node3D

@export var tables: Node3D

signal next

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	prepare_materials([old_board, old_table, old_walls, new_board, new_table, new_walls])
	
	new_board.visible = false
	new_walls.visible = false
	new_table.visible = false
	
	follow.progress_ratio = 0
	
	var mat = fade.get_active_material(0)
	mat.set_shader_parameter("alpha", 1)
	var tween: Tween = create_tween()
	tween.tween_property(mat, "shader_parameter/alpha", 0, 1)
	
	await get_tree().create_timer(START_TIME).timeout
	
	tween = create_tween()
	tween.tween_property(door, "rotation_degrees:y", 75, 1).set_ease(Tween.EASE_OUT)
	tween.tween_property(follow, "progress_ratio", 1, 3)
	await tween.finished
	anim.play("wave")
	await anim.animation_finished
	anim.play("idle")
	
	await get_tree().create_timer(MONOLGUE_TIME).timeout
	
	tween = create_tween()
	rain.emitting = false
	rain2.emitting = false
	drops.emitting = false
	tween.set_parallel()
	tween.tween_property(light, "light_energy", 1, 3)
	var sky: PanoramaSkyMaterial = env.environment.sky.sky_material
	tween.tween_property(sky, "energy_multiplier", 1, 3)
	tween.tween_property(audio, "volume_db", -30, 3)
	await tween.finished
	audio.stop()
	
	add_tables()
	await next
	replace(old_board, new_board)
	await next
	replace(old_table, new_table)
	await next
	replace(old_walls, new_walls)

func prepare_materials(objs) -> void:
	for obj in objs:
		var meshes = obj.find_children("*", "MeshInstance3D")
		for m: MeshInstance3D in meshes:
			var mat: StandardMaterial3D = m.get_active_material(0)
			mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_ALWAYS

func replace(first, second) -> void:
	var first_meshes = first.find_children("*", "MeshInstance3D")
	var second_meshes = second.find_children("*", "MeshInstance3D")

	second.visible = true
	var end_pos = second.position.y
	second.position.y += 1
	
	var tween: Tween = create_tween()
	tween.set_parallel()
	for mesh: MeshInstance3D in first_meshes:
		tween.tween_property(mesh, "transparency", 1, 1)
	for mesh: MeshInstance3D in second_meshes:
		if mesh.visible == false or mesh.transparency == 1: continue
		mesh.transparency = 1
		tween.tween_property(mesh, "transparency", 0, 1)
	tween.tween_property(second, "position:y", end_pos, 1).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)
	
	await tween.finished
	next.emit()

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
			m.transparency = 1
			tween.tween_property(m, "transparency", 0, 0.5).set_ease(Tween.EASE_OUT).set_delay(delay)
		tween.tween_property(t, "position:y", end_pos, 0.5).set_ease(Tween.EASE_OUT).set_delay(delay)
		delay += 0.25
	
	await tween.finished
	next.emit()
