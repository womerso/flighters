extends Node3D


signal ledge_grab
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:

	pass

func _on_ledge_grab_left_body_exited(body: Node3D) -> void:
	print("ledge?")
	ledge_grab.emit(body, global_position,1.0)
	pass # Replace with function body.


func _on_ledge_grab_right_body_exited(body: Node3D) -> void:
	print("Pos: ", position.y)
	print("GPos: ", global_position.y)
	ledge_grab.emit(body, global_position,-1.0)
	pass # Replace with function body.
