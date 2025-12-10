extends StaticBody3D


var flashlight



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	flashlight = get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player/Head/Flashlight")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func interact():
	get_node("/root/" + get_tree().current_scene.name + "/Environment/Audio/item_pickup").pitch_scale = randf_range(0.80, 1.20)
	get_node("/root/" + get_tree().current_scene.name + "/Environment/Audio/item_pickup").play()
	print(flashlight)
	flashlight.picked_up = true
	queue_free()
