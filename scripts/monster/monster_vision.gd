extends RayCast3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if is_colliding():
		var hit = get_collider()
		if hit.name == "Player" and get_parent().get_parent().chasing == false:
			get_parent().get_parent().chasing = true
			
