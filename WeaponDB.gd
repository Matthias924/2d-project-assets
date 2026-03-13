class_name WeaponDB
extends Node

#erstellt Dictonary 
var weapons: Dictionary = {}

weapons = { }




static func _static_init():
	weapons = _create_defaults()

static func _create_defaults() -> Dictionary:
	return {
		"sword": _make("Sword", 25, 1.0, 0.8),
		"bow":   _make("Bow",   15, 2.0, 0.4),
		"staff": _make("Staff", 40, 0.5, 1.5),
	}

static func get_weapon(id: String) -> WeaponData:
	return weapons[id]

static func add_weapon(id: String, data: WeaponData):
	weapons[id] = data

static func _make(name, damage, speed, fire_rate) -> WeaponData:
	var w = WeaponData.new()
	w.weapon_name = name
	w.damage      = damage
	w.speed       = speed
	w.fire_rate   = fire_rate
	return w
