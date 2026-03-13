class_name Weapon

extends Area2D

@export var weapon_name : String = "Weapon_default"
@export var damage : float = 20 
@export var speed : int = 120
@export var range : int = 200
@export var equiped : bool = false

@onready var animated_sprite_2d: AnimatedSprite2D = $WeaponPivot/AnimatedSprite2D

var weapon_starting_rot



func _ready() -> void:
	weapon_starting_rot = rotation

func _process(delta: float) -> void:
	if equiped == true:
		var enemies_in_range = get_overlapping_bodies()
		if enemies_in_range.size() > 0:
			var target_enemy = enemies_in_range.front()
			look_at(target_enemy.global_position)
		else:
			rotation = weapon_starting_rot
			
		
func shoot():
	const BULLET = preload("res://bullet.tscn")
	var new_bullet = BULLET.instantiate()
	new_bullet.global_position = %Bulletstartingpoint.global_position
	new_bullet.global_rotation = %Bulletstartingpoint.global_rotation
	
	#übergibt texture, speed und range
	new_bullet.bullet_texture = animated_sprite_2d.sprite_frames.get_frame_texture("shoot",2)
	new_bullet.speed = speed
	new_bullet.range = range
	
	#wird jetzt erst sichtbar
	#add child heißt füge hinzu als child 
	#da es nun immer ein child ist muss es bei visibility top level markiert bekommen, damit es nicht immer seine position vererbt
	%Bulletstartingpoint.add_child(new_bullet)
	animated_sprite_2d.play("shoot")

 


func _on_timer_timeout() -> void:
	if equiped == true:
		#shoot()
		pass
