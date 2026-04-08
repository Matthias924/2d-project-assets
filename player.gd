extends CharacterBody2D

signal health_depleted

@onready var _animated_sprite = $AnimatedSprite2D

@onready var player_collision: CollisionShape2D = %PlayerCollision

@export var push_strength: float = 300.0
@export var push_radius: float = 60.0

var WEAPON = preload("res://weapon.tscn")

var speed = 200
var health = 1000000.0

var current_weapon : Weapon 



func _ready() -> void:
	current_weapon = WEAPON.instantiate()
	add_child(current_weapon)

  
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = direction * speed
	move_and_slide()

	#heck wie es den player geht
	#print(position, visible, modulate)
	
	#verlinkung zu um die Funktionen aus dem Skript in der ChildNode zurufen
	#kann auch mit $HappyBoo gemacht werden 
	#get_node("HappyBoo").play_walk_animation()
	#durch %acess as unique name muss es nicht jedesmal neu berechnet werden sonder lädt es am einfach einfach in den ram
	if velocity.x > 0.0 :
		_animated_sprite.flip_h = false
		_animated_sprite.play("run_right")
	elif velocity.x < 0.0:
		_animated_sprite.flip_h = true
		_animated_sprite.play("run_right")
	elif abs(velocity.y) > 0:
		_animated_sprite.play("run_right")
	else: 
		_animated_sprite.play("idle")
	
#kurz als kleines verständnis zu return, man ruft einfach eine function und wenn man mit den Daten weiterarbeiten möchte muss man sie returen, parameter werden übergeben

#get_node(hier kann auch das ganze verzeichnis rein oder ich markiere die node (sowas wie public) und kann sie von überall mit % hervorrufen, das machen wir auch weil es dann nicht jedesmal die node rufen muss 
	
	#Damage von Mob:
	const DAMAGE_RATE = 20.0
	var overlapping_mobs = %HurtBox.get_overlapping_bodies()
	
	if overlapping_mobs.size() > 0:
		#bekommt 5.0 schaden pro sekunde (nicht frame darum delta) mal mob size
		health -= DAMAGE_RATE * overlapping_mobs.size() * delta
	if health <= 0:
		health_depleted.emit()	
		
	%Healthbar.value = health




func _on_cleave_body_entered(body: Node2D) -> void:
	current_weapon.queue_free()
	#muss/darf nach oben 
	var WEAPON = preload("res://cleave.tscn")
	current_weapon = WEAPON.instantiate()
	add_child(current_weapon)
	%cleave.queue_free()
	pass # Replace with function body.


func _input(event):
	if event.is_action_pressed("shoot"):
		_push_mobs()

func _push_mobs():
#	print("push mob läuft")
	# Alle Nodes in Reichweite prüfen
	var space = get_world_2d().direct_space_state
	var shape_query = PhysicsShapeQueryParameters2D.new()
	shape_query.shape = CircleShape2D.new()
	shape_query.shape.radius = push_radius  # Reichweite des Schubs
	shape_query.transform = global_transform
	shape_query.collision_mask = 4
	shape_query.exclude = [self.get_rid()]
	
	# Layer der Mobs
	var results = space.intersect_shape(shape_query)
#	print("Gefundene Objekte: " + str(results.size()))
	for result in results:
		var body = result.collider
#		print("Gefunden: " + body.name + " Gruppe mob: " + str(body.is_in_group("mob")))
		if body == self:
			continue
		if body.is_in_group("mob"):
			var direction = (body.global_position - global_position).normalized()
			body.velocity = direction * push_strength
			body.is_pushed = true
			_reset_push(body)


				
func _reset_push(body: CharacterBody2D) -> void:
	await get_tree().create_timer(0.3).timeout
	if is_instance_valid(body):
		body.is_pushed = false
