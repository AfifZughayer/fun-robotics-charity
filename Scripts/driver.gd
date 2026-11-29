extends Node3D

@export var player: XROrigin3D

@export var book: XRToolsPickable
@export var phone: XRToolsPickable
@export var representative: Node3D

func _ready() -> void:
	book.picked_up.connect(blur_vision)
	phone.grabbed.connect(play_voice_message)

func blur_vision(pickable) -> void:
	player.global_position = Vector3(100, 100, 100)

func play_voice_message() -> void:
	await get_tree().create_timer(10).timeout
	representative.start_walking()
