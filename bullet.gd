extends Area2D

var travelled_distance = 0

func _physics_process(delta: float) -> void:
	const SPEED = 1000
	const RANGE = 1200
	
	#nach recht um die aktuelle rotation rotiert  
	var direction = Vector2.RIGHT.rotated(rotation)
	#wir müssen delta nutzen da bei 
	# delta macht die bewegung frameunabhängig es berechnet wieviel sekunden seit den letzten frame vergangen ist 
	# somit ist speed 1000 pixel pro sekunde (delta ist bei 60FPS zb 0,0166 Sekunden)
	position += direction * SPEED * delta 
	
	# Nach 1,2 Sekunden kill das object
	travelled_distance  += SPEED * delta
	if travelled_distance > RANGE:
		queue_free()
	


func _on_body_entered(body: Node2D) -> void:
	#queue_free killt erst ab nächsten frame
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage()
