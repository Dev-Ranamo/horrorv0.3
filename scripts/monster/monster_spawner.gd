extends Area3D

@export var monster : CharacterBody3D
@export var jump_scare_audio : AudioStreamPlayer3D
var token = 0



func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and token == 0:
		jump_scare_audio.play()
		monster.visible = true
		token = 1
