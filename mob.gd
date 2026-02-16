extends CharacterBody2D

var health = 3
#@export var ENEMY_SPEED = 300.0
const ENEMY_SPEED = 300.0

#@onready brauche ich weil der Player erst instasiert wird, nachdem dieses script hier gelaufen ist 
#kann auch geschrieben werden als 

#var player
#func _ready() -> void:
	#player = get_node("/root/Game/Player")

@onready var player = get_node("/root/Game/Player")

func _ready() -> void:
	%Slime.play_walk()

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	#velocity ist eine methode die ich aus CharakterBody2D abrufen kann
	velocity = direction * ENEMY_SPEED
	move_and_slide()
	 
func take_damage():
	#health = health - 1
	health -= 1
	$%Slime.play_hurt()
	if health == 0:
		#bitte in der queue freisetzen, also wenn alles abgelaufen ist 
		queue_free()
		# in den ram laden 
		const SMOKE_EXPOLSION = preload("res://smoke_explosion/smoke_explosion.tscn")
		# in hiearchie anlegen
		var smoke = SMOKE_EXPOLSION.instantiate()
		#get_parent(mob) und füge dort als child hinzu also bruder von mob damit er nicht gleich vernichtet wird
		get_parent().add_child(smoke)
		smoke.global_position = global_position
