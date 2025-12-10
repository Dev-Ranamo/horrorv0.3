extends Node3D


@export var min_time : float
@export var max_time : float
@export var min_flash_time : float
@export var max_flash_time : float
@export var loop_flashing: bool
@export var light_can_flicker: bool
var loop = true


func _process(delta: float) -> void:
	if loop == true and light_can_flicker == true:
		loop = false
		var rng = RandomNumberGenerator.new()
		var rand = rng.randf_range(min_time, max_time)
		await get_tree().create_timer(rand, false).timeout
		
		if loop_flashing == true:
			$AnimationPlayer.get_animation("flicker").loop = true
			
			
		$AnimationPlayer.play("flicker")
		$flicker_sound.pitch_scale = randf_range(0.80, 1.20)
		$flicker_sound.play()
		
		
		if loop_flashing == false:
			await get_tree().create_timer(0.5, false).timeout
			$AnimationPlayer.play("RESET")
			loop = true
		if loop_flashing == true:
			var rand2 = rng.randf_range(min_flash_time, max_flash_time)
			await get_tree().create_timer(rand2, false).timeout
			$AnimationPlayer.get_animation("flicker").loop = true
			loop = true
