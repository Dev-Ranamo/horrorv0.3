extends StaticBody3D

@export var paper_material: StandardMaterial3D
@export var paper_ui_texture = Texture2D
var toggle = false

func _ready() -> void:
	$MeshInstance3D.material_override = paper_material
	
func interact():
	toggle = !toggle
	$paper_sound.pitch_scale = randf_range(0.80, 1.20)
	$paper_sound.play()
	get_node("/root/" + get_tree().current_scene.name + "/UI/UI/paper").texture = paper_ui_texture
	get_node("/root/" + get_tree().current_scene.name + "/UI/UI/paper").visible = toggle
	get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player").movable = !toggle
	get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player/Head").movable = !toggle
