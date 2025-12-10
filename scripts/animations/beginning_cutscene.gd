extends Node3D



func _ready() -> void:
	$AnimationPlayer.play("beginning")
	$Camera3D.current = true
	await get_tree().create_timer(10.0, false).timeout
	get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player").movable = true
	get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player/Head").movable = true
	get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player/Head/Camera3D").current = true
	$Camera3D.current = false
	visible = true
	queue_free()
