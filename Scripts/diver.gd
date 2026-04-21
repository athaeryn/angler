extends Node3D
#
#@export var lookAtDepthsTarget: Node3D
#@export var lookAtMachineScreenTarget: Node3D
#
#@onready var head = $Head
#@onready var eyes = $Head/Eyes
#
#var look_target: Node3D
#
#const smooth_speed = .9
#
#func _ready():
	#look_target = lookAtDepthsTarget
	#Events.set_look_at_target.connect(_on_set_look_at_target)
#
#func _on_set_look_at_target(node: Node3D):
	#if node:
		#look_target = node
	#else:
		#look_target = lookAtDepthsTarget
#
#func _process(delta):
	#pass
	##if look_target:
		### 1. Calculate the target transform (where we want to look)
		### We use looking_at() instead of look_at() because it returns a Transform3D 
		### without immediately applying it to the node.
		##var target_pos = look_target.global_position
		##var new_transform = head.global_transform.looking_at(target_pos, Vector3(0, 0, -1))
		##
		### 2. Interpolate the current transform towards the target transform
		### The weight (delta * smooth_speed) controls the "laziness" of the rotation.
		##var t = head.global_transform.interpolate_with(new_transform, delta * smooth_speed)
		##head.global_transform = t
		##print(head.global_transform)
		##head.rotation.x = 0
		##head.rotation.z = 0
		##var eye_tr = eyes.global_transform.looking_at(target_pos, Vector3(0, 0, -1))
		##var eye_t = eyes.global_transform.interpolate_with(new_transform, delta * smooth_speed)
		##eyes.global_transform = eye_t
		###eyes.global_transform = t
		##eyes.rotation.y = 0
		##eyes.rotation.z = 0
