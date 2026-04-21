extends Node3D

class_name UFO

@onready var lights = $ufo/Lights


func set_light_energy(number: int, energy: float):
	var light = lights.get_children()[number]
	if light:
		light.light_energy = energy
