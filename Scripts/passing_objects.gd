extends Node3D

const depth_offset = 4.1 # Makes the position match

var objects: Dictionary = {}
var object_depths: Array = []

var depth: float = 0 # Copy of the current depth for calculations

func set_depth(d: float):
	depth = d
	if active_object:
		active_object.set_depth(d)

var active_depth
var active_object

func _ready():
	for child in get_children():
		if child is PassingSection:
			var d = child.depth
			child.position.y = -d + depth_offset
			objects[d] = child
	
	object_depths = objects.keys()
	object_depths.sort()
	object_depths.reverse()
	#print(objects, object_depths)

func depth_within_range():
	for d in object_depths:
		if depth >= d:
			return d
	return null
	
func _on_complete():
	var d_index = object_depths.find(active_depth)
	object_depths.remove_at(d_index)
	#print("completed ", active_object, object_depths)
	active_object = null
	active_depth = null
	
func _process(_delta):
	if active_object == null:
		var d = depth_within_range()
		if d:
			var node = objects.get(d)
			if node:
				#print("entering ", node, " at ", depth, "m")
				active_depth = d
				active_object = node
				active_object.enter()
				active_object.complete.connect(_on_complete)
