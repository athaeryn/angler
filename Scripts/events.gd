extends Node

# Signal the intro is over
@warning_ignore("unused_signal")
signal intro_complete

# Signal the dive is over
@warning_ignore("unused_signal")
signal dive_complete

# Used to control where the camera looks during the dive scene
@warning_ignore("unused_signal")
signal set_look_at_target(node: Node3D)

@warning_ignore("unused_signal")
signal subtitle(text: String, hold: float)

# Log subtitles
func _ready():
	Events.subtitle.connect(_on_subtitle)
	Events.set_look_at_target.connect(_on_look)
func _on_subtitle(message, hold):
	print("[subtitle %.2fs] " % hold, message)
func _on_look(target):
	print("look_at: ", target)
