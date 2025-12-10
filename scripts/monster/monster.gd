extends CharacterBody3D

var speed = 4.0
var jumpscare_time = 2
var player
var caught = false
var distance: float
var player_distance: float
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity") # 3D gravity!
@export var scene_name : String
@export var destinations: Array[Node3D]
var rng
var chasing : bool
var able_to_pick = false
var current_destination
var chase_timer = 0.0

func _ready() -> void:
	rng = RandomNumberGenerator.new()
	player = get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player")
	$NavigationAgent3D.target_position = player.global_transform.origin
	var random_dest = rng.randi_range(0, destinations.size() - 1)
	current_destination = destinations[random_dest]


func _process(delta):
	handle_animation()
	if chasing == true and !$chase_music.playing:
		$chase_music.play()
	if chasing == false and $chase_music.playing:
		$chase_music.stop()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("fart"):
		chasing = true

func handle_animation():
	if speed == 4 and chasing == true:
		$wendigo.get_node("AnimationPlayer").play("Armature_001|mixamo_com|Layer0")
	if speed == 2 and chasing == false:
		$wendigo.get_node("AnimationPlayer").play("Armature_002|mixamo_com|Layer0")
	if chasing == false and able_to_pick == true:
		$wendigo.get_node("AnimationPlayer").play("Armature|mixamo_com|Layer0")

func pick_new_destionation():
	if chasing == false and able_to_pick == false and distance <= 1:
		able_to_pick = true
		speed = 0
		var wait_time = rng.randf_range(3.0, 9.0)
		await get_tree().create_timer(wait_time, false).timeout
		if distance <= 1 and chasing == false:
			var random_dest = rng.randi_range(1, destinations.size() - 1)
			current_destination = destinations[random_dest]
			speed = 2
			print(random_dest)
		print("dest size", + destinations.size())
		able_to_pick = false



func _physics_process(delta: float) -> void:
	if not visible:
		return
	# Apply gravity
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0

	if chasing == true:
		#footsteps sounds
		if !$footstep_audio.playing and speed > 0:
			$footstep_audio.pitch_scale = randf_range(1.10, 1.30)
			$footstep_audio
			$footstep_audio.play()
		#handling stopping chasing
		if player_distance > 5:
			if chase_timer < 2.0:
				chase_timer += 1 * delta
			else:
				chasing = false
				chase_timer = 0.0
		if player_distance <= 15:
			chase_timer = 0.0
			
		speed = 4.0
		# Update path to player
		
		$NavigationAgent3D.target_position = player.global_transform.origin
		var next_location = $NavigationAgent3D.get_next_path_position()
		var direction = (next_location - global_transform.origin).normalized()
		# Horizontal movement
		var horizontal_velocity = direction * speed
		velocity.x = horizontal_velocity.x
		velocity.z = horizontal_velocity.z
		# Move character
		move_and_slide()
		# Rotate toward movement
		if direction.length() > 0.1:
			var target_rotation = atan2(direction.x, direction.z)
			rotation.y = lerp_angle(rotation.y, target_rotation, 5 * delta)
		# Calculate distance to player
		player_distance = player.global_transform.origin.distance_to(global_transform.origin)

	if chasing == false:
		if !$footstep_audio.playing and able_to_pick == false:
			$footstep_audio.pitch_scale = randf_range(0.95, 1.05)
			$footstep_audio
			$footstep_audio.play()

		speed = 2.0
		# Update path to player
		$NavigationAgent3D.target_position = current_destination.global_transform.origin
		var next_location = $NavigationAgent3D.get_next_path_position()
		var direction = (next_location - global_transform.origin).normalized()
		# Horizontal movement
		var horizontal_velocity = direction * speed
		velocity.x = horizontal_velocity.x
		velocity.z = horizontal_velocity.z
		# Move character
		move_and_slide()
		# Rotate toward movement
		if direction.length() > 0.1:
			var target_rotation = atan2(direction.x, direction.z)
			rotation.y = lerp_angle(rotation.y, target_rotation, 5 * delta)
		# Calculate distance to player
		#distance = current_destination.global_transform.origin.distance_to(global_transform.origin)
		distance = current_destination.global_transform.origin.distance_to(global_transform.origin)

	# Trigger jumpscare
	if player_distance <= 1 and not caught and chasing == true:
		$jumpscare_animation.play("jumpscare")
		$jump_scare_audio.play()
		player.visible = false
		speed = 0
		caught = true
		$jumpscare_camera.current = true
		await get_tree().create_timer(jumpscare_time).timeout
		get_tree().change_scene_to_file("res://scenes/ui/death.tscn")




#func _process(delta):
	#if chasing == false:
		#distance = current_destination.global_transform.origin.distance_to(global_transform.origin)
		#update_target_location(current_destination.global_transform.origin)
	#if chasing == true:
		#distance = player.global_transform.origin.distance_to(global_transform.origin)
		#locatio(player.global_transform.origin)

	
