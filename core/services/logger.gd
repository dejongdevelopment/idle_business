extends RefCounted

func _get_timestamp() -> String:
	var dt = Time.get_datetime_dict_from_system()
	
	return "%04d-%02d-%02d %02d:%02d:%02d" % [
		dt.year,
		dt.month,
		dt.day,
		dt.hour,
		dt.minute,
		dt.second
	]

func info(system: String, action: String, message: String) -> void:
	print("[%s] (%s) - [%s] %s" % [_get_timestamp(), system, action, message])

func error(system: String, message: String) -> void:
	push_error("[%s] (%s) - [ERROR] %s" % [_get_timestamp(), system, message])

func warning(system: String, message: String) -> void:
	push_warning("[%s] (%s) - [WARNING] %s" % [_get_timestamp(), system, message])
