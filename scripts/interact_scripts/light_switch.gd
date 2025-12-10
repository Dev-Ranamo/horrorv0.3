extends StaticBody3D

@export var light : Node3D
var toggle = false
var interactable = true

func toggle_switch():
	if interactable == true:
		interactable = false
		toggle = !toggle
		if toggle == true:
			$AnimationPlayer.play("on")
			$AudioStreamPlayer3D.pitch_scale = randf_range(1.00, 1.20)
			$AudioStreamPlayer3D.play()
		if toggle == false:
			$AnimationPlayer.play("off")
			$AudioStreamPlayer3D.pitch_scale = randf_range(0.80, 1.00)
			$AudioStreamPlayer3D.play()
		if toggle == false:
			light.visible = false
		if toggle == true:
			light.visible = true
		light.get_node("OmniLight3D").visible = toggle


func _on_animation_finished(anim_name):
	interactable = true

func interact():
	toggle_switch()
