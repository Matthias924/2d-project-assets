class_name MobSpawner
extends Node2D

enum enemytype {GREEN, RED, BIG}

const GREEN_MOB = preload("res://mob.tscn")
#const RED_MOB = preload("")


@export var spawn_intervall : int
@export var spawn_amount : int

@export var mob_speed : float
#ist das eine float?
@export var mob_damage : float

@onready var path_follow_2d: PathFollow2D = %PathFollow2D
@onready var timer: Timer = $Timer
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var kill_by_contact: Area2D = $Kill_by_contact

#@onready var kill_by_contact: Area2D = $Kill_by_contact


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mob_trigger_body_entered(body: Node2D) -> void:
	#wenn der timer nicht gestoppt wurde einfach return 
	if not $Timer.is_stopped():
		return
	timer.start()


func _mob_spawn():
	path_follow_2d.progress_ratio = 0.0
	for n in spawn_amount:
		var mob = GREEN_MOB.instantiate()
		path_follow_2d.progress_ratio = (float(n) + 1.0) / spawn_amount
		mob.global_position = path_follow_2d.global_position
		#der mob spwant im game tree 
		get_parent().add_child(mob)
		


func _on_timer_timeout() -> void:
	_mob_spawn()
	pass # Replace with function body.


func _on_kill_by_contact_body_entered(body: Node2D) -> void:
	timer.stop()
	animated_sprite_2d.play("kill")
	$Kill_by_contact.disconnect(_on_kill_by_contact_body_entered)
	pass # Replace with function body.
