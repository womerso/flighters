extends AudioStreamPlayer3D

var songs: Array[AudioStreamWAV] = []
var idx = 0
var current_stock = 3
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	songs.append(preload("res://Music/intro_music.wav"))
	songs.append(preload("res://Music/stock_1_loop.wav"))
	songs.append(preload("res://Music/stock_2_intro.wav"))
	songs.append(preload("res://Music/stock_2_loop.wav"))
	songs.append(preload("res://Music/stock_3_intro.wav"))
	songs.append(preload("res://Music/stock_3_loop.wav"))
	songs.append(preload("res://Music/end_music.wav"))
	idx = 1
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_finished() -> void:
	if "end" in stream.resource_path:
		return
	stream = songs[idx]
	play(0.0)
	if("intro" in stream.resource_path):
		idx+=1

	pass # Replace with function body.


func _on_rocktop_play_new(lives) -> void:
	if lives < current_stock:
		idx+=1
	pass # Replace with function body.


func _on_flamme_play_new(lives) -> void:
	pass # Replace with function body.
