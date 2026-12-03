extends Node3D

@onready var anim_player: AnimationPlayer = $AnimationPlayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#anim_player.play("flamme_intro")
	#anim_player.play("rocktop_intro")
	#anim_player.queue("flamme_run")
	anim_player.play("pan_up")
	#pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
