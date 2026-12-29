extends ColorRect

var tween: Tween
var mat: ShaderMaterial = material

func _ready() -> void:
	mat.set_shader_parameter("radius", 0)

func activate_blur() -> void:
	tween = create_tween()
	tween.tween_property(mat, "shader_parameter/radius", 24, 1)
