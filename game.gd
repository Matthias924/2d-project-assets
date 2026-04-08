extends Node2D

var mobs_count : int = 0
var mobs_dead : int = 0

func _ready():
	pass
	
	
	# Auflösung ändern
	#DisplayServer.window_set_size(Vector2i(1366, 768))
	## Optional: Fenster zentrieren
	#var screen_center = DisplayServer.screen_get_position() + DisplayServer.screen_get_size() / 2
	#var window_size = DisplayServer.window_get_size()
	#DisplayServer.window_set_position(screen_center - window_size / 2)

func _process(delta: float) -> void:
	#print("Mobs Count: " + str(mobs_count) + " , Mob Death: " + str(mobs_dead))
	pass
	
func _on_timer_timeout() -> void:
	pass


func _on_player_health_depleted() -> void:
	%GameOverScreen.show()
	get_tree().paused = true
	


func _on_mob_spawner_mobspawnsignal() -> void:
	mobs_count += 1
	


func _on_mob_spawner_mob_death_signal() -> void:
	mobs_dead += 1
	


func _on_mob_spawner_mobspawner_kill() -> void:
	print("Der Mobspawner wurde gerade getötet")
	
