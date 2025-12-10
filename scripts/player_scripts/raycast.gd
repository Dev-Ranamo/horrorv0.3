extends RayCast3D

var int_text
var fuel_text
var fuel_slider
var player


func _ready() -> void:
	int_text = get_node("/root/" + get_tree().current_scene.name + "/UI/UI/Interact_text")
	fuel_text = get_node("/root/" + get_tree().current_scene.name + "/UI/UI/fuel_ui")
	fuel_slider = get_node("/root/" + get_tree().current_scene.name + "/UI/UI/fuel_ui/fuel_slider")
	player = get_node("/root/" + get_tree().current_scene.name + "/CharacterBodys/Player")

func _process(delta: float) -> void:
	if is_colliding():
		var hit = get_collider()
		if hit != null and hit.has_method("interact"):
			int_text.visible = true
			if Input.is_action_just_pressed("interact"):
				print("action interacted")
				print(hit)
				hit.interact()
		#escaping with fuel tank
		if hit != null and hit.has_method("escape") and player.get_node("Head").get_node("fuel_tank_mesh").visible == true:
			fuel_text.visible = true
			if Input.is_action_pressed("interact"):
				fuel_slider.value += 1 * delta
				if fuel_slider.value >= 9:
					hit.escape()
			else:
				fuel_slider.value = 0
				#fuel_text.get_node("fuel_slider").value += 1 * delta
				#hit.escape()

			
		else:
			fuel_text.visible = false
	else:
		int_text.visible = false
		fuel_text.visible = false
		
		
		
		
		
		
