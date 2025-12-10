extends SpotLight3D

var picked_up = false
var flashlight_ui
var flashlight_energy
var drain_rate = 0.01
@onready var flashlight_mesh: Node3D = $"../flashlight_mesh"

func _ready() -> void:
	flashlight_ui = get_node("/root/" + get_tree().current_scene.name + "/UI/UI/flashlight_ui")
	flashlight_energy = get_node("/root/" + get_tree().current_scene.name + "/UI/UI/flashlight_ui/flashlight_slider")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("flashlight") and picked_up == true and flashlight_energy.value > 0:
		flashlight_mesh.visible = true
		visible = !visible
		flashlight_ui.visible = visible
		$toggle_sound.pitch_scale = randf_range(0.80, 1.20)
		$toggle_sound.play()
	if visible:
		flashlight_energy.value -= drain_rate * delta
	if flashlight_energy.value == 0 and visible == true and flashlight_ui.visible == true:
		visible = false
		flashlight_ui.visible = false
