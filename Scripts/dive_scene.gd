extends Node3D

@onready var world = $DivePhysics
@onready var passing_objects = $DivePhysics/PassingObjects

@onready var machine_distance_label = $Diver/machine/Screen/MachineSubViewport/MachineDistanceLabel

@onready var motes = $Motes
@onready var look_at_depths = $LookAtDepths
@onready var look_at_machine_screen = $Diver/machine/Screen/LookAtMachineScreen

# Controller for the dive experience

const SPEED = 0.00125

var depth: float = 0.0
var velocity: float = 0.0

const max_depth = 100
@export var stop_depth: float = 97.5

const chain_segment_length: float = 4.3
const chain_segment_offset: float = -chain_segment_length

@onready var label = $HUD/Panel/DepthLabel
@onready var world_environment = $WorldEnvironment

var length_of_chain = chain_segment_length

# TODO add chains above

func _ready():
	print("stop_depth ", stop_depth)
	var chains_to_add: int = float(max_depth) / chain_segment_length
	#print("chains_to_add ", chains_to_add)
	length_of_chain = (1 + chains_to_add) * chain_segment_length
	#print("length_of_chain ", length_of_chain)
	for i in range(1, chains_to_add + 1):
		var chain_segment = preload("res://Scenes/chain.tscn").instantiate()
		chain_segment.position.y = i * chain_segment_offset
		passing_objects.add_child(chain_segment)
	pass
	
	Events.set_look_at_target.emit(look_at_machine_screen)
	await get_tree().create_timer(2).timeout
	Events.subtitle.emit("Here goes nothing...", 4.0)
	Events.set_look_at_target.emit(null)
	
func subtitle(message: String, hold: float):
	Events.subtitle.emit(message, hold)
	
func end_dive():
	Events.dive_complete.emit()

func _process(delta):
	if depth >= stop_depth:
		depth = stop_depth
	else:
		#var speed = SPEED * 10 if (Input.is_action_pressed("test_faster")) else SPEED
		var speed = SPEED
		if Input.is_action_pressed("ui_accept"):
			velocity = lerp(velocity, speed, delta / 0.8)
		elif Input.is_action_pressed("ui_up"):
			velocity = lerp(velocity, -speed, delta / 0.5)
		else:
			velocity = lerp(velocity, 0.0, delta / 0.2)
		
		#if Input.is_action_just_pressed("test_skip_dive"):
			#depth += 10
		
		depth += velocity
	
	passing_objects.set_depth(depth)
	
	# Make the motes move upward when we're "moving down"
	motes.process_material.gravity.y = remap(velocity, 0, SPEED, 0.25, 2)
	
	# TODO move to Machine script
	machine_distance_label.text = "%.0f" % (100 - depth)


func _physics_process(_delta):
	world.position.y = depth

	# TODO find a better place to put this?
	label.text = "%.2fm" % depth
	var e = world_environment.environment
	e.background_energy_multiplier = remap(depth, 0, max_depth, 5.62, 0)
	var background_color = Color.from_hsv(0.589, 0.87, remap(depth, 0, max_depth, 0.257, 0.01), 1.0)

	e.fog_density = remap(depth, 0, max_depth, 1, 2)
	e.ambient_light_color = background_color
	e.fog_light_color = background_color
