extends StaticBody3D



var interactable = true
var opened = false

func enemy_interact():
	if opened == false and get_parent().get_parent().locked == false:
		opened = true
		$"open_&_close".pitch_scale = randf_range(0.80, 1.00)
		$"open_&_close".play()
		interactable = false
		$AnimationPlayer.play("open")


func interact():
	if get_parent().get_parent().locked == true and get_parent().get_parent().key == null:
		get_parent().get_parent().locked = false
	if interactable == true and get_parent().get_parent().locked == false:
		interactable = false
		opened = !opened
		randomize()
		if opened == false:
			$"open_&_close".pitch_scale = randf_range(0.80, 1.00)
			$"open_&_close".play()
			$AnimationPlayer.play("close")
		if opened == true:
			$"open_&_close".pitch_scale = randf_range(1.00, 1.20)
			$"open_&_close".play()
			$AnimationPlayer.play("open")
	
	if interactable == true and get_parent().get_parent().locked == true:
		$locked.pitch_scale = randf_range(0.80, 1.20)
		$locked.play()
		interactable = false
		$AnimationPlayer.play("locked")




func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	interactable = true
