extends Path3D
 
@onready var follow1: PathFollow3D = $PathFollow3D
@onready var follow2: PathFollow3D = $PathFollow3D2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	follow1.progress_ratio += .2 * delta
	follow2.progress_ratio += .2 * delta
