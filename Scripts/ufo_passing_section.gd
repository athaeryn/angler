extends PassingSection

class_name UFOPassingSection

@export var machine_screen_target: Node3D
@export var end_sequence_trigger_depth: float = 97.0

var started_end_sequence = false

func enter():
	if animation_player:
		animation_player.play("run")
		start_looking()
		Events.subtitle.emit("What the...", 5.0)
	else:
		print("UH OH")
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not started_end_sequence && current_depth > end_sequence_trigger_depth:
		started_end_sequence = true
		print("PLAY END SEQUENCE")
		animation_player.play("end_sequence")

func look_at_machine():
	Events.set_look_at_target.emit(machine_screen_target)
	
