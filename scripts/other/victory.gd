extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.play()
	await get_tree().create_timer(3.0, false).timeout
	$prologue.visible = true
	await get_tree().create_timer(3.0, false).timeout
	$prologue2.visible = true
	await get_tree().create_timer(3.0, false).timeout
	$prologue3.visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
