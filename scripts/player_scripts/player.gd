extends CharacterBody3D


#to see something in editor you need change ambient light source to color, change energy, 
#change color to gray, and change reflected light source to sky (default settings: source backround,
# energy 1, color black CHICKEN JOCKEY)
#спасибо дамир из прошлого!

# просто в перспективе включите и все


var ORIGINAL_SPEED
var SPEED = 3.5
var SPRINT_SPEED = 7.0
const JUMP_VELOCITY = 4.5
var sprint_drain_amount = 0.3
var sprint_refresh_amount = 0.4
var sprint_slider
var movable = false
var is_walking = false


func _ready() -> void:

	
	ORIGINAL_SPEED = SPEED
	sprint_slider = get_node("/root/" + get_tree().current_scene.name + "/UI/UI/sprint_slider")


func _process(delta: float) -> void:


	if SPEED == SPRINT_SPEED:
		sprint_slider.value = sprint_slider.value - sprint_drain_amount * delta
		if sprint_slider.value == sprint_slider.min_value:
			SPEED = ORIGINAL_SPEED

	if SPEED != SPRINT_SPEED:
		if sprint_slider.value < sprint_slider.max_value:
			sprint_slider.value = sprint_slider.value + sprint_refresh_amount * delta
		if sprint_slider.value == sprint_slider.max_value:
			sprint_slider.visible = false



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if movable == true:
		# Handle jump.
		#if Input.is_action_just_pressed("jump") and is_on_floor():
			#velocity.y = JUMP_VELOCITY

		var input_dir := Input.get_vector("left", "right", "forward", "backward")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
		
		if direction:
			if !$Footstep_audio.playing:
				if SPEED != SPRINT_SPEED:
					$Footstep_audio.pitch_scale = randf_range(0.80, 1.00)
					$Footstep_audio.play()
				if SPEED == SPRINT_SPEED:
					$Footstep_audio.pitch_scale = randf_range(1.10, 1.20)
					$Footstep_audio.play()

			$AnimationPlayer.play("walking")
			is_walking = true
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED


			if Input.is_action_just_pressed("sprint"):
				sprint_slider.visible = true
				SPEED = SPRINT_SPEED
			if Input.is_action_just_released("sprint"):
				SPEED = ORIGINAL_SPEED
		else:
			is_walking = false
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.z = move_toward(velocity.z, 0, SPEED)
			

		move_and_slide()

func handle_audio():
	pass



func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("fart"):
		$Important_audio.pitch_scale = randf_range(0.80, 1.20)
		$Important_audio.play()
	if Input.is_action_just_pressed("fart2"):
		$Important_audio.pitch_scale = randf_range(0.01, 0.10)
		$Important_audio.play()
		$Important_audio.pitch_scale = randf_range(0.01, 0.10)
		$Important_audio.play()
	#if Input.is_action_just_pressed("exit"):
		#get_tree().quit()
