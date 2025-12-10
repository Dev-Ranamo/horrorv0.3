extends StaticBody3D


@onready var player: CharacterBody3D = $"../../../../CharacterBodys/Player"

@onready var ui: Control = $"../../../../UI/UI"


func interact():
	ui.get_node("objective").visible = true
	player.get_node("Head").get_node("fuel_tank_mesh").visible = true
	$picking_up_sound.play()
	queue_free()
