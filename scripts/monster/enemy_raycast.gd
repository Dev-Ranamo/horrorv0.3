extends RayCast3D



func _process(delta: float) -> void:
	if is_colliding():
		var hit = get_collider()
		if hit != null and hit.has_method("enemy_interact"):
			print(hit)
			hit.enemy_interact()
