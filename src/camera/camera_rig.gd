class_name CameraRig
extends Node3D

const CameraStateScript := preload("res://src/camera/camera_state.gd")

@export var pan_speed := 0.06

var state: CameraState = CameraStateScript.new()

var _camera: Camera3D


func _init() -> void:
	_ensure_camera()


func _ready() -> void:
	_ensure_camera()
	if _camera.get_parent() == null:
		add_child(_camera)
	_sync_camera()


func get_camera() -> Camera3D:
	_ensure_camera()
	return _camera


func get_snapshot() -> Dictionary:
	_ensure_camera()
	return state.snapshot(_camera.global_position)


func nudge_height(delta_feet: float) -> void:
	_ensure_camera()
	state.nudge_height(delta_feet)
	_sync_camera()


func nudge_pitch(delta_degrees: float) -> void:
	_ensure_camera()
	state.nudge_pitch(delta_degrees)
	_sync_camera()


func nudge_yaw(delta_degrees: float) -> void:
	_ensure_camera()
	state.nudge_yaw(delta_degrees)
	_sync_camera()


func pan(mouse_delta: Vector2, speed_multiplier: float = 1.0) -> void:
	_ensure_camera()
	var yaw_radians := deg_to_rad(state.yaw_degrees)
	var right := Vector3(cos(yaw_radians), 0.0, -sin(yaw_radians))
	var forward := Vector3(-sin(yaw_radians), 0.0, -cos(yaw_radians))

	if right.length() > 0.0:
		right = right.normalized()
	if forward.length() > 0.0:
		forward = forward.normalized()

	var scaled: Vector3 = (-right * mouse_delta.x + forward * mouse_delta.y) * pan_speed * max(state.height_feet, 1.0) * speed_multiplier
	state.pan(scaled)
	_sync_camera()


func _sync_camera() -> void:
	if not is_inside_tree():
		return

	_ensure_camera()
	if _camera == null:
		return

	position = state.position

	_camera.position = Vector3(0.0, state.height_feet, 0.0)
	_camera.rotation_degrees = Vector3(-state.pitch_degrees, state.yaw_degrees, 0.0)


func _ensure_camera() -> void:
	if _camera != null:
		return

	if not is_inside_tree():
		return

	_camera = Camera3D.new()
	_camera.current = true
	add_child(_camera)
