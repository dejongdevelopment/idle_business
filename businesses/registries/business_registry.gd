extends Node

class_name BusinessRegistry

@export var data: BusinessRegistryDefinition

var _lookup: Dictionary[String, BusinessDefinition]

func _ready() -> void:
	initialize()

func initialize() -> void:
	for def in data.definitions:
		_lookup[def.id] = def

func get_definition(id: String) -> BusinessDefinition:
	return _lookup.get(id)

func get_all() -> Array[BusinessDefinition]:
	return _lookup.values()
