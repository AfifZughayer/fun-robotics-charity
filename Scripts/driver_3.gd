extends Node

const DIST = 1

@export var handle1: Node3D
@export var handle2: Node3D

@export var player: Node3D
@export var rep: Node3D
@export var follow: PathFollow3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	handle1.turned_on.connect(bring_rep)
	handle2.turned_on.connect(bring_rep)

func bring_rep() -> void:
	#play rep intro anim
	pass

func start_walk() -> void:
	while true:
		if player.position.distance_to(rep.position) < DIST: continue
		follow.progress_ratio += 0.01
		await get_tree().create_timer(.25).timeout
		if follow.progress_ratio >= 1:
			break
		continue_cutscene()

func continue_cutscene() -> void:
	pass
