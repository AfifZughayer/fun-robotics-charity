extends Node

const DIST = 6

@export var handle1: Node3D
@export var handle2: Node3D

@export var player: Node3D
@export var rep: Node3D
@export var follow: PathFollow3D

var prog: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#handle1.turned_on.connect(bring_rep)
	#handle2.turned_on.connect(bring_rep)
	start_walk()

func bring_rep() -> void:
	#play rep intro anim
	pass

func _process(delta: float) -> void:
	follow.progress_ratio = lerp(follow.progress_ratio, prog, 0.05)

func start_walk() -> void:
	while true:
		await get_tree().create_timer(0.15).timeout
		if player.global_position.distance_to(rep.global_position) > DIST: continue
		prog += 0.01
		if follow.progress_ratio >= 1:
			break
		continue_cutscene()

func continue_cutscene() -> void:
	pass
