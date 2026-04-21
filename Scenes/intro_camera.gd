extends Node3D

@onready var camera = $TargetTrack/Camera3D
@onready var target_track = $TargetTrack
@onready var camera_target = $"../CameraTarget"

# Makes the intro camera look at the diver (technically there's a separate target node)

func _process(_delta):
	target_track.look_at(camera_target.position, Vector3.UP)
	pass
