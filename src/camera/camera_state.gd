class_name CameraState
extends RefCounted

const DEFAULT_HEIGHT_FEET := 15.0
const DEFAULT_PITCH_DEGREES := 45.0
const DEFAULT_YAW_DEGREES := 45.0
const MIN_HEIGHT_FEET := 1.0
const MIN_PITCH_DEGREES := 15.0
const MAX_PITCH_DEGREES := 80.0

var position := Vector3.ZERO
var height_feet := DEFAULT_HEIGHT_FEET
var pitch_degrees := DEFAULT_PITCH_DEGREES
var yaw_degrees := DEFAULT_YAW_DEGREES


func nudge_height(delta_feet: float) -> void:
	height_feet = max(MIN_HEIGHT_FEET, height_feet + delta_feet)


func nudge_pitch(delta_degrees: float) -> void:
	pitch_degrees = clamp(pitch_degrees + delta_degrees, MIN_PITCH_DEGREES, MAX_PITCH_DEGREES)


func nudge_yaw(delta_degrees: float) -> void:
	yaw_degrees = wrapf(yaw_degrees + delta_degrees, 0.0, 360.0)


func pan(world_delta: Vector3) -> void:
	position += world_delta


func snapshot(camera_position: Vector3) -> Dictionary:
	return {
		"camera_position": camera_position,
		"rig_position": position,
		"height_feet": height_feet,
		"pitch_degrees": pitch_degrees,
		"yaw_degrees": yaw_degrees,
	}
