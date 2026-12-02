#@tool
extends GPUParticles3D
#@export_tool_button("Run My Function") var spawn = func(): spawn_circle(5, 1.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func spawn_circle(count: int, radius: float) -> void:

	if count <= 0:
		return
	var angle_step := TAU / count
	one_shot = true
	emitting = true
	await get_tree().process_frame
	var base_xform := Transform3D(Basis.IDENTITY, global_position)
	for i in range(count):
		var angle = i * angle_step
		var offset = Vector3(cos(angle) * radius, 0.0, sin(angle) * radius)
		var xform = base_xform.translated(offset)
		print("Spawning particle at world pos: ", xform.origin, " | local_coords: ", Vector3(sin(angle),1,cos(angle)))
		emit_particle(xform,  Vector3(cos(angle),3,sin(angle)), Color.WHITE, Color.WHITE, GPUParticles3D.EMIT_FLAG_POSITION | GPUParticles3D.EMIT_FLAG_VELOCITY)
