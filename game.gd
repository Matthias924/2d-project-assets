extends Node2D



func _ready():
	# Auflösung ändern
	DisplayServer.window_set_size(Vector2i(1366, 768))
	
	# Optional: Fenster zentrieren
	var screen_center = DisplayServer.screen_get_position() + DisplayServer.screen_get_size() / 2
	var window_size = DisplayServer.window_get_size()
	DisplayServer.window_set_position(screen_center - window_size / 2)
