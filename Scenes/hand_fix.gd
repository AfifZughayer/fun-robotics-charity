extends Node3D

@export var tree: AnimationTree

@export var left_controller: XRController3D
@export var right_controller: XRController3D

func _physics_process(delta: float) -> void:
	if left_controller:
		tree.set("parameters/left_hand/blend_amount", left_controller.get_float("grip"))
	if right_controller:
		tree.set("parameters/right_hand/add_amount", right_controller.get_float("grip"))
