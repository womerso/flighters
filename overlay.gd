extends Node3D
signal plane_entered
#
#@onready var p1_health: Label3D = $p2_health
#@onready var p2_health: Label3D = $p1_health

@export var p1: CharacterBody3D
@export var p2: CharacterBody3D
@export var death_view: PackedScene

var ko: GPUParticles3D
var r_pos
const SPEED = 1
# Called when. the node enters the scene tree for the first time.
func _ready() -> void:
	r_pos = p1.position.y + 15.0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#position.y = move_toward(position.y, 100, SPEED * delta)
	#var p1_stock = "" 
	#for i in range(p1.lives):
		#p1_stock += "o"
	#var p2_stock = "" 
	#for i in range(p2.lives):
		#p2_stock += "o"
	#p1_health.text = "%.2f %%\n%s" % [p1.total_damage , p1_stock]
	#p2_health.text = "%.2f %%\n%s" % [p2.total_damage , p2_stock]
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
	print("tets")
	plane_entered.emit(body, Vector3(0, r_pos, 0))



	pass # Replace with function body.


func _on_background_music_finished() -> void:
	pass # Replace with function body.
