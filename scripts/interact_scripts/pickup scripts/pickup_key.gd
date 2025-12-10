extends StaticBody3D


func interact():
	get_node("/root/" + get_tree().current_scene.name + "/Environment/Audio/item_pickup").pitch_scale = randf_range(0.80, 1.20)
	get_node("/root/" + get_tree().current_scene.name + "/Environment/Audio/item_pickup").play()
	queue_free()
