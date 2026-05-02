class_name ObjectUtil
extends RefCounted


static func value(source, key: String, fallback = null):
	if source == null:
		return fallback

	if source is Object:
		var value = source.get(key)
		return fallback if value == null else value

	if source is Dictionary:
		return source.get(key, fallback)

	return fallback
