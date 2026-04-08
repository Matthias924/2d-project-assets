extends StaticBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var collision_open_left: CollisionPolygon2D = $CollisionOpenLeft
@onready var collision_open_right: CollisionPolygon2D = $CollisionOpenRight
@onready var collision_closed: CollisionShape2D = $CollisionClosed
@onready var game: Node2D = $".."

var door_open := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	door_is_closed()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


	
func door_is_open():
	#door is open
	collision_open_left.set_deferred("disabled",false)
	collision_open_right.set_deferred("disabled",false)
	collision_closed.set_deferred("disabled",true)
	animated_sprite_2d.play("open")
	door_open = true
	
func door_is_closed():
	#door is closed
	collision_open_left.set_deferred("disabled",true)
	collision_open_right.set_deferred("disabled",true)
	collision_closed.set_deferred("disabled",false)
	#print("disabled: " + str(collision_closed.disabled))
	animated_sprite_2d.play("closed")
	door_open = false


func _on_mob_spawner_all_mobs_dead() -> void:
	if door_is_closed:
		door_is_open()
