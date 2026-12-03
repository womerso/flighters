extends Area3D

@export var death_view: PackedScene

var ko
var timer = 0
var stage_offset = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ko and timer > 0:
		timer -=1;
	if ko and timer <= 0:
		print("HUHHHHHH")
		remove_child(ko)
		ko.queue_free()
	pass


func _on_body_shape_entered(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if ko:
		return
	var body_owner_id = body.shape_find_owner(body_shape_index)
	var body_shape_node = body.shape_owner_get_owner(body_owner_id) as CollisionShape3D

	var local_owner_id = shape_find_owner(local_shape_index)
	var local_shape_node = shape_owner_get_owner(local_owner_id) as CollisionShape3D
	
	var a_name = local_shape_node.name

	var rotation_deg: int
	var grav: Vector3
	if a_name == "Floor":
		rotation_deg = 0.0
		grav = Vector3(0,1,0)
	elif a_name == "RightWall":
		print(body.position)
		if body.position.y < 0:
			rotation_deg = 185.0
			grav = Vector3(-1,1,0)
		else:
			rotation_deg = 90.0
			grav = Vector3(-1,0,0)
	elif a_name == "LeftWall":
		rotation_deg = -90.0
		grav= Vector3(1,0,0)
	
	ko = death_view.instantiate()
	ko.position = body.position
	ko.position.x += grav.x * 10
	print(rotation_deg)
	ko.rotation.z = deg_to_rad(rotation_deg)
	for p: GPUParticles3D in ko.get_children():
		var mat: ParticleProcessMaterial = p.process_material 
		mat.gravity = grav * 5
	var mat = ko.process_material
	mat.gravity = grav * 50
	add_child(ko)
	
	timer = 30
	pass # Replace with function body.
