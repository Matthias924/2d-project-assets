extends CharacterBody2D

#@export var ENEMY_SPEED = 300.0
const ENEMY_SPEED = 300.0

#@onready brauche ich weil der Player erst instasiert wird, nachdem dieses script hier gelaufen ist 
#kann auch geschrieben werden als 

#var player
#func _ready() -> void:
	#player = get_node("/root/Game/Player")

@onready var player = get_node("/root/Game/Player")


func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	#velocity ist eine methode die ich aus CharakterBody2D abrufen kann
	velocity = direction * ENEMY_SPEED
	move_and_slide()
	 
