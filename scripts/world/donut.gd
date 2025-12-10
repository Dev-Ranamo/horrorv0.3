extends MeshInstance3D

@export var rotation_speed: Vector3 = Vector3(0, 1, 0) # Rotation speed per axis

func _process(delta):
	rotate(Vector3(rotation_speed.x, rotation_speed.y, rotation_speed.z).normalized(), delta)
