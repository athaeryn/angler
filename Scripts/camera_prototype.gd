extends Node3D

# Used approach and some code from here:
# https://github.com/nealholt/TurretGodot/blob/3cd1a8cc2da51f54c09a0a782337b57657238c66/scripts/Turret.gd

@onready var animation_player = $"../Target/AnimationPlayer"

@onready var horizontal: Node3D = $Horizontal
@onready var vertical: Node3D = $Horizontal/Vertical

@onready var target = $"../Target/TargetMesh"

# higher speed value is slower
#@export var horizontal_rotation_speed: float = 0.5
#@export var vertical_rotation_speed: float = 0.5


@export var rotation_speed_deg: float = 100.0
@export var elevation_speed_deg: float = 100.0
@export var min_elevation_deg: float = 80.0
@export var max_elevation_deg: float = 80.0
@export var min_rotation_deg: float = 80.0
@export var max_rotation_deg: float = 80.0

@onready var rotation_speed: float = deg_to_rad(rotation_speed_deg)
@onready var elevation_speed: float = deg_to_rad(elevation_speed_deg)
@onready var min_elevation: float = deg_to_rad(min_elevation_deg)
@onready var max_elevation: float = deg_to_rad(max_elevation_deg)
@onready var min_rotation: float = deg_to_rad(min_rotation_deg)
@onready var max_rotation: float = deg_to_rad(max_rotation_deg)

func _ready():
	animation_player.play("move")

func _process(delta):
	#_rotate_horizontal(delta)
	#_rotate_vertical(delta)
	var target_position = target.global_position
	#var origin_position = global_position # CameraRig's position
	var rotation_targ:Vector3 = get_projected(target_position - horizontal.global_position, horizontal.global_basis.y)
	rotation_targ = rotation_targ + horizontal.global_position
	
	var y_angle = get_angle_to_target(horizontal.global_position, rotation_targ, horizontal.global_basis.z)
	
	var rotation_sign = sign(horizontal.to_local(target_position).x)
	var final_y = rotation_sign * min(rotation_speed * delta, y_angle)
	#horizontal.rotate_y(lerp(horizontal.rotation.y, final_y, delta / 15.0))

	horizontal.rotate_y(final_y)
	#horizontal.rotation.y = clamp(horizontal.rotation.y, -min_rotation, max_rotation)
	
	var elevation_targ:Vector3 = get_projected(target_position - vertical.global_position, vertical.global_basis.x)
	elevation_targ = elevation_targ + vertical.global_position
	
	var x_angle:float = get_angle_to_target(vertical.global_position, elevation_targ, vertical.global_basis.z)
	var elevation_sign:float = -sign(vertical.to_local(target_position).y)
	var final_x:float = elevation_sign * min(elevation_speed * delta, x_angle)
	
	#vertical.rotation.x += (lerp(vertical.rotation.x, final_x, delta / 3.0))
	vertical.rotate_x(final_x)
	vertical.rotation.x = clamp(vertical.rotation.x, -max_elevation, min_elevation)


func get_angle_to_target(seeker_pos:Vector3, target_pos:Vector3, facing_dir:Vector3) -> float:
	# Pre: target_pos is a Vector3 representing x,y,z
	# coordinates in space.
	# seeker_pos is a Vector3 representing x,y,z
	# coordinates in space.
	# facing_dir is a Vector3 representing the direction
	# we want to find the angle with respect to.
	# Post: Uses Law of Cosines to calculate and
	# return the difference between heading angle
	# (facing_dir) and global angle to target
	# (dir_to) in radians.
	# Typically, facing_dir will be -seeker.global_transform.basis.z
	# but it can be useful to ask about 
	# seeker.global_transform.basis.y to see if target
	# is above or below, or use seeker.global_transform.basis.x
	# to see if target is to the left or right.
	# Return value guaranteed to be between 0 and pi
	var dir_to = seeker_pos.direction_to(target_pos)
	# Normalizing IS necessary under certain circumstances.
	facing_dir = facing_dir.normalized()
	dir_to = dir_to.normalized()
	return acos(facing_dir.dot(dir_to))

func get_projected(pos:Vector3, normal:Vector3) -> Vector3:
	# Project position "pos" onto the plane with the given normal vector.
	# https://math.stackexchange.com/questions/728481/3d-projection-onto-a-plane
	# "projected" is the vector indicating how far above/below
	# the target is from the plane of rotation.
	normal = normal.normalized()
	var projection:Vector3 = (pos.dot(normal) / normal.dot(normal)) * normal
	# By subtracting projection from position, we get the
	# projected point.
	return pos - projection




# OLD

#func _rotate_horizontal(delta):
	#var target_position = target.global_position
	#var origin_position = global_position
	#
	#var origin_2d = Vector2(origin_position.x, origin_position.z)
	#var target_2d = Vector2(target_position.x, target_position.z)
	#
	#var direction = (target_2d - origin_2d).normalized()
	#var angle = atan2(direction.x, direction.y)
	#
	#horizontal.rotation.y = lerp_angle(
		#horizontal.rotation.y,
		#angle,
		#delta / horizontal_rotation_speed
	#)
	#
#func _rotate_vertical(delta):
	#var target_position = target.global_position
	#var origin_position = global_position
	#
	#var origin_2d = Vector2(origin_position.x, origin_position.y)
	#var target_2d = Vector2(target_position.x, target_position.y)
#
	#var direction = (target_2d - origin_2d).normalized()
	#var angle = atan2(direction.x, direction.y)
	#
	#vertical.rotation.x = lerp_angle(
		#vertical.rotation.x,
		#angle,
		#delta / horizontal_rotation_speed
	#)
