extends Node

func _ready():
	var image = Image.load_from_file("res://assets/linear-color-palette-basic-1x.png")
	var palette = ColorPalette.new()
	var colors := PackedColorArray()
	var seen := {}

	for y in image.get_height():
		for x in image.get_width():
			var c = image.get_pixel(x, y)
			var key = c.to_html()
			if c.a > 0.0 and not seen.has(key):
				seen[key] = true
				colors.append(c)

	palette.colors = colors
	ResourceSaver.save(palette, "res://meine_palette.tres")
