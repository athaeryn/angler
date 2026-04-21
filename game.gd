extends Node

class_name Game

# Main script
# Loads intro, waits for intro_complete signal, then transitions to dive
# Handles displaying subtitles

@onready var world = $World
@onready var subtitle_label = $Subtitles/Panel/SubtitleLabel
@onready var subtitle_hold_timer = $Subtitles/Timer

func _ready():
	var intro_scene = preload("res://Scenes/intro_scene.tscn").instantiate()
	world.add_child(intro_scene)
	Events.intro_complete.connect(_on_intro_complete)
	Events.dive_complete.connect(_on_dive_complete)
	Events.subtitle.connect(_on_subtitle)
	subtitle_hold_timer.connect("timeout", _on_hold_timer_timeout)

func _on_hold_timer_timeout():
	subtitle_label.text = ""

func _on_intro_complete():
	Events.subtitle.emit("", 1.0)
	var current_world_node = world.get_child(0)
	current_world_node.queue_free()
	var dive_scene = preload("res://Scenes/dive_scene.tscn").instantiate()
	world.add_child(dive_scene)
	
func _on_dive_complete():
	Events.subtitle.emit("", 1.0)
	var current_world_node = world.get_child(0)
	current_world_node.queue_free()
	var outro_scene = preload("res://Scenes/outro_scene.tscn").instantiate()
	world.add_child(outro_scene)

func _on_subtitle(message: String, hold: float):
	if hold == null:
		hold = 3.0
	subtitle_hold_timer.stop()
	subtitle_label.text = message
	subtitle_hold_timer.wait_time = hold
	subtitle_hold_timer.start()
	
