extends Area2D

# abfrage viereck so groß wie bildschirm 
# nur schießen wenn was sichtbar

func _process(delta: float) -> void:
	var enemies_in_range = get_overlapping_bodies()
	if enemies_in_range.size() > 0:
		var target_enemy = enemies_in_range.front()
		look_at(target_enemy.global_position)
		
func shoot():
	const BULLET = preload("res://bullet.tscn")
	var new_bullet = BULLET.instantiate()
	new_bullet.global_position = %ShootingPoint.global_position
	new_bullet.global_rotation = %ShootingPoint.global_rotation
	#wird jetzt erst sichtbar
	#add child heißt füge hinzu als child 
	#da es nun immer ein child ist muss es bei visibility top level markiert bekommen, damit es nicht immer seine position vererbt
	%ShootingPoint.add_child(new_bullet)

 


func _on_timer_timeout() -> void:
	shoot()
