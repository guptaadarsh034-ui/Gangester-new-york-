extends CharacterBody3D
@export var move_speed := 6.0
@export var sprint_multiplier := 1.65
@export var health := 100
var gravity := 22.0
var cooldown := 0.0
var camera: Camera3D
var camera_pivot: Node3D
var in_vehicle := false
var camera_pitch := -0.18
func _ready() -> void:
	camera_pivot = Node3D.new()
	camera_pivot.position = Vector3(0, 1.55, 0)
	add_child(camera_pivot)
	camera = Camera3D.new()
	camera.position = Vector3(0, 2.1, 6.5)
	camera.rotation_degrees.x = -13
	camera.current = true
	camera_pivot.add_child(camera)
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
			camera.position.z = maxf(3.5, camera.position.z - 0.5)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			camera.position.z = minf(9.0, camera.position.z + 0.5)
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		camera_pivot.rotation.y -= event.relative.x * 0.003
		camera_pitch = clampf(camera_pitch - event.relative.y * 0.002, -0.65, 0.2)
		camera.rotation.x = camera_pitch
	elif event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
func _physics_process(delta: float) -> void:
	if in_vehicle:
		velocity = Vector3.ZERO
		return
	cooldown = maxf(0.0, cooldown - delta)
	var v := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var d := Vector3(v.x, 0, v.y)
	if d.length() > 0.1:
		d = d.normalized()
		var speed := move_speed * (sprint_multiplier if Input.is_key_pressed(KEY_SHIFT) else 1.0)
		velocity.x = d.x * speed
		velocity.z = d.z * speed
		rotation.y = lerp_angle(rotation.y, atan2(-d.x, -d.z), 10.0 * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, move_speed * 7 * delta)
		velocity.z = move_toward(velocity.z, 0, move_speed * 7 * delta)
	velocity.y = velocity.y - gravity * delta if not is_on_floor() else 0.0
	move_and_slide()
func take_damage(amount: int) -> void:
	health = maxi(0, health - amount)
func shoot() -> void:
	if cooldown > 0: return
	cooldown = 0.35
	var origin := camera.global_position
	var query := PhysicsRayQueryParameters3D.create(origin, origin + -camera.global_transform.basis.z * 45.0)
	query.exclude = [get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if not hit.is_empty():
		if hit.collider.has_method("take_damage"):
			hit.collider.take_damage(50)
		var director := get_node_or_null("/root/OpenWorldDirector")
		if is_instance_valid(director) and director.has_method("report_crime"):
			director.report_crime(18.0)
