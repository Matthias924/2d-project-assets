extends Area2D

@onready var sprite_2d: Sprite2D = $Sprite2D

var bullet_texture : Texture
var speed : int
var range : int
var travelled_distance = 0

func _ready() -> void:
	sprite_2d.texture = bullet_texture
	
	

func _physics_process(delta: float) -> void:
	
	
	#nach recht um die aktuelle rotation rotiert  
	var direction = Vector2.RIGHT.rotated(rotation)
	#wir müssen delta nutzen da bei 
	# delta macht die bewegung frameunabhängig es berechnet wieviel sekunden seit den letzten frame vergangen ist 
	# somit ist speed 1000 pixel pro sekunde (delta ist bei 60FPS zb 0,0166 Sekunden)
	position += direction * speed * delta 

	
	# Nach 1,2 Sekunden kill das object
	travelled_distance  += speed * delta
	if travelled_distance > range:
		queue_free()
	

func _on_body_entered(body: Node2D) -> void:
	#queue_free killt erst ab nächsten frame
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage()
