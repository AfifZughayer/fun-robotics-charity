extends ColorRect

var tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color.a = 1
	tween = create_tween()
	tween.tween_property(self, "color:a", 0, 1)

func fade() -> void:
	if tween: tween.kill()
	tween = create_tween()
	tween.tween_property(self, "color:a", 1, 1)
