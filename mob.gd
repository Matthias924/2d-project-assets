extends CharacterBody2D


@onready var _animated_sprite = $AnimatedSprite2D
@onready var player = get_node("/root/Game/Player")


var health : float = 20
var income_damage

@export var ENEMY_SPEED = 300.0

#@onready brauche ich weil der Player erst instasiert wird, nachdem dieses script hier gelaufen ist 
#kann auch geschrieben werden als 

#var player
#func _ready() -> void:
	#player = get_node("/root/Game/Player")



func _ready() -> void:
	#Damage von Weapon über Player
	income_damage = player.current_weapon.damage
	pass

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	#velocity ist eine methode die ich aus CharakterBody2D abrufen kann
	velocity = direction * ENEMY_SPEED
	move_and_slide()

#Animation für rennende mobs  
	if velocity.x > 0.0 :
		_animated_sprite.flip_h = false
		_animated_sprite.play("run")
	elif velocity.x < 0.0:
		_animated_sprite.flip_h = true
		_animated_sprite.play("run")
	elif abs(velocity.y) > 0:
		_animated_sprite.play("run")
	else: 
		_animated_sprite.play("idle")
	
	
	
func take_damage():
	#health = health - 1
	health -= income_damage
#	$%Slime.play_hurt()
	if health == 0:
		#bitte in der queue freisetzen, also wenn alles abgelaufen ist 
		queue_free()
		# in den ram laden 
#		const SMOKE_EXPOLSION = preload("res://smoke_explosion/smoke_explosion.tscn")
		# in hiearchie anlegen
#		var smoke = SMOKE_EXPOLSION.instantiate()
		#get_parent(mob) und füge dort als child hinzu also bruder von mob damit er nicht gleich vernichtet wird
#		get_parent().add_child(smoke)
#		smoke.global_position = global_position
