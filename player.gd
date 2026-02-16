extends CharacterBody2D

signal health_depleted

var health = 100.0

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = direction * 600
	move_and_slide()
	
	#verlinkung zu um die Funktionen aus dem Skript in der ChildNode zurufen
	#kann auch mit $HappyBoo gemacht werden 
	#get_node("HappyBoo").play_walk_animation()
	#durch %acess as unique name muss es nicht jedesmal neu berechnet werden sonder lädt es am einfach einfach in den ram
	if velocity.length() > 0.0:
		%HappyBoo.play_walk_animation()
	else: 
		%HappyBoo.play_idle_animation()
	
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
