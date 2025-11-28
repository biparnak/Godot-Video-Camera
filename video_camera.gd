extends Node3D

@onready var anim_player = $AnimationPlayer
@onready var cam = $Camera3D
@onready var audio_player = $AudioStreamPlayer   # <-- optional audio

func _ready():
	# Activate this camera
	if cam:
		cam.current = true
	else:
		print("Camera3D not found!")

	# Play animation
	if anim_player:
		anim_player.play("test") # Replace with your animation name
	else:
		print("No AnimationPlayer found!")

	# Handle audio during rendering
	if audio_player and audio_player.stream:
		print("Audio stream detected. Rendering video WITH music...")
		audio_player.play()
	else:
		print("No active audio found. Rendering video WITHOUT music...")
