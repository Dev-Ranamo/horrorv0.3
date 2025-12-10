extends StaticBody3D

var flashlight_energy
var flashlight
var energy_add_amount = 0.5



func _ready() -> void:
	flashlight = get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player/Head/Flashlight")
	flashlight_energy = get_node("/root/" + get_tree().current_scene.name + "/UI/UI/flashlight_ui/flashlight_slider")


func interact():
	if flashlight.picked_up:
		flashlight_energy.value += energy_add_amount
		$item_pickup.pitch_scale = randf_range(0.80, 1.20)
		$item_pickup.play()
		visible = false
		await get_tree().create_timer(1.0, false).timeout
		queue_free()
