extends Camera3D
@onready var p1_health: Label3D = $p2_health
@onready var p2_health: Label3D = $p1_health

@onready var p1: CharacterBody3D = $"../Flamme"
@onready var p2: CharacterBody3D = $"../Rocktop"

var move_speed: float = 10.0
var pos_offset: float = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pos_offset = position.y
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var mid = Vector3(p1.position.x + p2.position.x, p1.position.y + p2.position.y, position.z * 2.0) / 2.0
	mid.y += pos_offset / 2.0
	mid.y = clamp(mid.y, 5, 20)

	position = position.lerp(mid, delta * move_speed)
	
	var p1_stock = "" 
	for i in range(p1.lives):
		p1_stock += "o"
	var p2_stock = "" 
	for i in range(p2.lives):
		p2_stock += "o"
	p1_health.text = "%.2f %%" % p1.total_damage 
	p2_health.text = "%.2f %%" % p2.total_damage 
	
	if p1.lives != p1_health.get_child_count() and p1_health.get_child_count() > 0:
		p1_health.remove_child(p1_health.get_children()[0])
	if p2.lives != p2_health.get_child_count() and p2_health.get_child_count() > 0:
		p2_health.remove_child(p2_health.get_children()[0])
	
	pass
