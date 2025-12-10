extends Area3D

@export var animation_player: AnimationPlayer
@export var anim_name : String
@export var jump_scare_audio : AudioStreamPlayer3D
@onready var player: CharacterBody3D =  $"../../../CharacterBodys/Player"
@onready var running: AudioStreamPlayer3D = $"../../../Environment/Audio/running"
var token = 0

func trigger_entered(body):
	if body == player and token == 0:
		animation_player.play(anim_name)
		if jump_scare_audio != null:
			jump_scare_audio.play()
		token = 1
