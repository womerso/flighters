extends Node3D
signal plane_entered

@onready var p1_health: Label3D = $cam/p2_health
@onready var p2_health: Label3D = $cam/p1_health
@onready var cam: Camera3D = $cam
@export var p1: CharacterBody3D
@export var p2: CharacterBody3D
@export var death_view: PackedScene

var ko: GPUParticles3D

const SPEED = 1
# Called when. the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#position.y = move_toward(position.y, 100, SPEED * delta)
	var p1_stock = "" 
	for i in range(p1.lives):
		p1_stock += "o"
	var p2_stock = "" 
	for i in range(p2.lives):
		p2_stock += "o"
	p1_health.text = "%.2f %%\n%s" % [p1.total_damage , p1_stock]
	p2_health.text = "%.2f %%\n%s" % [p2.total_damage , p2_stock]
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
	print("tets")
	plane_entered.emit(body, cam.position)
	#ko = death_view.instantiate()
	#ko.position = body.position
	#ko.transform.basis = ko.transform.basis.rotated(transform.basis.z.normalized(), body.rotation.y)
	#for p: GPUParticles3D in ko.get_children():
		#var mat: ParticleProcessMaterial = p.process_material 
		#mat.gravity = Vector3.DOWN * ko.transform.basis *  5.0
	#var mat = ko.process_material
	#mat.gravity = Vector3.DOWN * ko.transform.basis * 50.0
	#add_child(ko)
	#
	


	pass # Replace with function body.
