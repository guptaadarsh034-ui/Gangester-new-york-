extends CharacterBody3D
class_name TrafficCar
var speed := 7.0
var direction := 1.0
var start_z := -58.0
var end_z := 58.0
func configure(lane_x: float, z: float, cruise: float, travel: float, tint: Color) -> void:
	position=Vector3(lane_x,0,z); speed=cruise; direction=travel
	var body=MeshInstance3D.new()
	var mesh=BoxMesh.new(); mesh.size=Vector3(1.9,0.72,3.6)
	var mat=StandardMaterial3D.new(); mat.albedo_color=tint; mat.roughness=0.45; mesh.material=mat
	body.mesh=mesh; body.position.y=0.72; add_child(body)
	var cabin=MeshInstance3D.new(); var cm=BoxMesh.new(); cm.size=Vector3(1.45,0.62,1.65)
	var glass=StandardMaterial3D.new(); glass.albedo_color=Color(0.06,0.13,0.19); cm.material=glass
	cabin.mesh=cm; cabin.position=Vector3(0,1.35,-0.12); add_child(cabin)
	var col=CollisionShape3D.new(); var shape=BoxShape3D.new(); shape.size=Vector3(1.9,1.45,3.6)
	col.shape=shape; col.position.y=0.76; add_child(col)
func _physics_process(_delta: float) -> void:
	velocity=Vector3(0,-18,speed*direction); move_and_slide()
	if global_position.z>end_z: global_position.z=start_z
	elif global_position.z<start_z: global_position.z=end_z
