extends Node2D

@onready var _mobspawnpoint = %MobSpawners.global_position

func _ready():
	pass
	
	
	# Auflösung ändern
	#DisplayServer.window_set_size(Vector2i(1366, 768))
	## Optional: Fenster zentrieren
	#var screen_center = DisplayServer.screen_get_position() + DisplayServer.screen_get_size() / 2
	#var window_size = DisplayServer.window_get_size()
	#DisplayServer.window_set_position(screen_center - window_size / 2)

func _on_timer_timeout() -> void:
	#mob_spawn()
	pass

func mob_spawn():
	const MOB = preload("res://mob.tscn")
	var new_mob = MOB.instantiate()
	
	new_mob.global_position = _mobspawnpoint
	add_child(new_mob)
	
	
	##random punkt auf der linie
	#%PathFollow2D.progress_ratio = randfn(0.0, 1.0)
	#var spawn_point = %PathFollow2D.global_position
	#
	##Spawn Mob
	#
	##auch var new_mob = preload("res://mob.tscn").instantiate()
	#const MOB = preload("res://mob.tscn")
	#var new_mob = MOB.instantiate()
	#
	#new_mob.global_position = spawn_point
	#add_child(new_mob)


func _on_player_health_depleted() -> void:
	%GameOverScreen.show()
	get_tree().paused = true
	
