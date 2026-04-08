class_name Weapon

extends Area2D

@export var weapon_name : String = "Weapon_default"
@export var damage : float = 20 
@export var speed : int = 120
@export var range : float = 100.0
@export var equiped : bool = false

@onready var animated_sprite_2d: AnimatedSprite2D = $WeaponPivot/AnimatedSprite2D
@onready var weapon_pivot: Marker2D = %WeaponPivot
@onready var area_2d_collision_weapon_aim: CollisionShape2D = %"Area2D CollisionWeaponAim"

var weapon_starting_rot



func _ready() -> void:
	weapon_starting_rot = weapon_pivot.rotation
	
	var shape = area_2d_collision_weapon_aim.shape
	if shape is CircleShape2D:
		shape.radius = range

func _process(delta: float) -> void:
	if equiped == true:
		var enemies_in_range = get_overlapping_bodies()
		if enemies_in_range.size() > 0:
			var nearest = _get_nearest(enemies_in_range)
			weapon_pivot.look_at(nearest.global_position)
		else:
			weapon_pivot.rotation = weapon_starting_rot
			
		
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

func _get_nearest(enemies: Array) -> Node2D:
	var nearest = enemies[0]
	var nearest_dist = global_position.distance_to(enemies[0].global_position)

	for enemy in enemies:
		var dist = global_position.distance_to(enemy.global_position)
		if dist < nearest_dist:
			nearest_dist = dist
			nearest = enemy

	return nearest


func _on_timer_timeout() -> void:
	if equiped == true:
		var enemies_in_range = get_overlapping_bodies()
		if enemies_in_range.size() > 0:
			shoot()
