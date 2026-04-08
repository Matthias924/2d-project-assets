extends StaticBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var collision_open_left: CollisionPolygon2D = $CollisionOpenLeft
@onready var collision_open_right: CollisionPolygon2D = $CollisionOpenRight
@onready var collision_closed: CollisionShape2D = $CollisionClosed

var door_open := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	door_is_open()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_door_trigger_body_entered(body: Node2D) -> void:
	door_is_closed()

	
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
