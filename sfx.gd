extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play(fx_name, speed: float = 1.0):
	print("HJH")
	for child: AudioStreamPlayer3D in get_children():
		print(fx_name, " ", child.name)
		if fx_name == child.name:
			print("match")
			if not child.playing:
				child.playing = true
				child.pitch_scale = speed
	pass
func stop(fx_name):
	for child in get_children():
		if fx_name == child.name:
			if  child.playing:
				child.playing = false
	pass
