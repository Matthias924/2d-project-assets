class_name MobSpawner
extends Node2D

enum enemytype {GREEN, RED, BIG}

const GREEN_MOB = preload("res://mob.tscn")
#const RED_MOB = preload("")

signal mobspawnsignal
signal mob_death_signal
signal mobspawner_kill

signal all_mobs_dead

@export var spawn_intervall : int
@export var spawn_amount : int

@export var mob_speed : float
#ist das eine float?
@export var mob_damage : float

@onready var path_follow_2d: PathFollow2D = %PathFollow2D
@onready var timer: Timer = $Timer
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var kill_by_contact: Area2D = $Kill_by_contact

#@onready var kill_by_contaScreenshot from 2026-03-13 19-12-05ct: Area2D = $Kill_by_contact
var is_dead := false


var mob_spawner_started := false
var mob_spawn_count : int = 0
var mob_kill_count : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = 3.0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	if mob_spawner_started:
		if mob_spawn_count == mob_kill_count:
			all_mobs_dead.emit()
		
	
	


func _on_mob_trigger_body_entered(body: Node2D) -> void:

	if is_dead:
		return
	#wenn der timer nicht gestoppt wurde einfach return 
	if not $Timer.is_stopped():
		return
	_mob_spawn()
	timer.start()
	mob_spawner_started = true



func _mob_spawn():
	path_follow_2d.progress_ratio = 0.0
	for n in spawn_amount:
		var mob = GREEN_MOB.instantiate()
		path_follow_2d.progress_ratio = (float(n) + 1.0) / spawn_amount
		mob.global_position = path_follow_2d.global_position
		#der mob spawnt im game tree 
		get_parent().add_child(mob)
		
		mobspawnsignal.emit() 
		mob_spawn_count += 1
		
		#verbindet sich mit mob_death signal 
		mob.mob_death.connect(_signal_on_kill)


func _on_timer_timeout() -> void:
	if is_dead:
		return
	_mob_spawn()
	
	pass # Replace with function body.


func _on_kill_by_contact_body_entered(body: Node2D) -> void:
	if is_dead:
		return
	
	is_dead = true
	timer.stop()
	animated_sprite_2d.play("kill")
	$Kill_by_contact.body_entered.disconnect(_on_kill_by_contact_body_entered )
	mobspawner_kill.emit()


func _signal_on_kill():
	mob_death_signal.emit()
	mob_kill_count += 1
	
