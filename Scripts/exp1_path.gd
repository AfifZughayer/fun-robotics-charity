extends Path3D

@onready var follow: PathFollow3D = $PathFollow3D
@onready var anim: AnimationPlayer = $PathFollow3D/ybot/AnimationPlayer

signal finished

func _ready() -> void:
	follow.progress_ratio = 0

func start_walking() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(follow, "progress_ratio", 1, 7).set_ease(Tween.EASE_OUT)
	await tween.finished
	anim.play("hand_reach")
	await anim.animation_finished
	finished.emit()
