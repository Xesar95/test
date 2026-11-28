extends Node2D
## Procedural placeholder character for the Godot 4 starter project.
## No image slices are required. Replace the drawing with art attached to
## Bone2D nodes when separate character artwork is available.

@export var bob_height: float = 4.0
@export var bob_speed: float = 2.0

var elapsed := 0.0
var is_talking := true
var gesture_enabled := true
var _blink := 0.0

const INK := Color("302b37")
const HAIR := Color("542e35")
const HAIR_LIGHT := Color("79434a")
const SKIN := Color("ffe0d2")
const BLUE := Color("9bc5e4")
const DARK := Color("282b2a")
const GOLD := Color("d5ad61")

func _process(delta: float) -> void:
	elapsed += delta
	_blink = fposmod(_blink + delta, 3.2)
	queue_redraw()

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_SPACE:
				is_talking = not is_talking
			KEY_G:
				gesture_enabled = not gesture_enabled

func _draw() -> void:
	var bob := sin(elapsed * bob_speed) * bob_height
	var center := Vector2(360, 435 + bob)

	# Hat ribbons and long hair behind the body.
	_draw_hair(center)
	_draw_legs(center)
	_draw_skirt(center)
	_draw_torso(center)
	_draw_arms(center)
	_draw_head(center)
	_draw_hat(center)

	# Simple on-screen controls.
	draw_string(ThemeDB.fallback_font, Vector2(26, 34), "SPACE: toggle talking    G: toggle gestures", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color("46515f"))
	draw_string(ThemeDB.fallback_font, Vector2(26, 60), "Procedural placeholder — replace shapes with character artwork", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("6b7785"))

func _draw_hair(c: Vector2) -> void:
	# Long wavy hair silhouette and side locks.
	draw_colored_polygon(PackedVector2Array([
		c + Vector2(-85, -145), c + Vector2(-127, -80), c + Vector2(-115, 40),
		c + Vector2(-150, 100), c + Vector2(-106, 170), c + Vector2(-86, 85),
		c + Vector2(95, 165), c + Vector2(130, 105), c + Vector2(108, 40),
		c + Vector2(125, -75), c + Vector2(68, -150)
	]), HAIR)
	for i in range(5):
		var x := -92.0 + i * 44.0
		draw_line(c + Vector2(x, -112), c + Vector2(x + (12 if i % 2 == 0 else -12), 92), HAIR_LIGHT, 4.0, true)

func _draw_legs(c: Vector2) -> void:
	for side in [-1, 1]:
		var x := side * 42.0
		draw_colored_polygon(PackedVector2Array([
			c + Vector2(x - 25, 176), c + Vector2(x + 24, 176),
			c + Vector2(x + 21, 300), c + Vector2(x + 12, 405),
			c + Vector2(x - 19, 405), c + Vector2(x - 29, 300)
		]), SKIN)
		# Dark stockings and boots.
		draw_colored_polygon(PackedVector2Array([
			c + Vector2(x - 20, 276), c + Vector2(x + 20, 276),
			c + Vector2(x + 12, 401), c + Vector2(x - 19, 401)
		]), DARK)
		draw_colored_polygon(PackedVector2Array([
			c + Vector2(x - 24, 388), c + Vector2(x + 17, 388),
			c + Vector2(x + 28, 428), c + Vector2(x - 27, 428)
		]), INK)
		draw_line(c + Vector2(x - 18, 365), c + Vector2(x + 17, 365), BLUE, 5.0, true)
		draw_line(c + Vector2(x - 16, 377), c + Vector2(x + 17, 397), BLUE, 4.0, true)
		draw_line(c + Vector2(x + 16, 377), c + Vector2(x - 17, 397), BLUE, 4.0, true)

func _draw_skirt(c: Vector2) -> void:
	draw_colored_polygon(PackedVector2Array([
		c + Vector2(-64, 107), c + Vector2(64, 107), c + Vector2(88, 203),
		c + Vector2(-83, 203)
	]), DARK)
	draw_rect(Rect2(c + Vector2(-62, 92), Vector2(124, 28)), INK)
	for i in range(5):
		var x := -48.0 + i * 24.0
		draw_line(c + Vector2(x, 96), c + Vector2(x, 117), Color("76736b"), 2.0)
	draw_arc(c + Vector2(-30, 152), 13, 0, TAU, 32, GOLD, 4.0, true)
	draw_line(c + Vector2(43, 119), c + Vector2(58, 210), Color("555650"), 5.0, true)

func _draw_torso(c: Vector2) -> void:
	# Blue sleeveless top.
	draw_colored_polygon(PackedVector2Array([
		c + Vector2(-24, -45), c + Vector2(24, -45), c + Vector2(62, 113),
		c + Vector2(-62, 113)
	]), BLUE)
	draw_colored_polygon(PackedVector2Array([
		c + Vector2(-21, -47), c + Vector2(21, -47), c + Vector2(13, -22),
		c + Vector2(-13, -22)
	]), SKIN)
	draw_line(c + Vector2(-50, 20), c + Vector2(50, 20), Color("b8d7ed"), 3.0, true)

func _draw_arms(c: Vector2) -> void:
	for side in [-1, 1]:
		var wave := sin(elapsed * 3.0 + side) * 0.12 if gesture_enabled else 0.0
		var shoulder := c + Vector2(side * 52, -26)
		var elbow := c + Vector2(side * (105 + wave * 20), 8 + wave * 30)
		var hand := c + Vector2(side * (115 + wave * 34), -48 + (sin(elapsed * 4.0) * 12.0 if gesture_enabled else 0.0))
		draw_line(shoulder, elbow, SKIN, 22.0, true)
		draw_line(shoulder, elbow, BLUE, 30.0, true)
		draw_line(elbow, hand, SKIN, 17.0, true)
		draw_circle(hand, 11.0, SKIN)
		draw_circle(hand, 11.0, Color(INK, 0.45), false, 2.0)
		# Puffy detached sleeves.
		draw_arc(shoulder + Vector2(side * 18, 25), 27, 0.2, 2.8, 24, Color("b9d8ed"), 13.0, true)

func _draw_head(c: Vector2) -> void:
	var head := c + Vector2(0, -104)
	# Face.
	draw_colored_polygon(PackedVector2Array([
		head + Vector2(-57, -38), head + Vector2(-43, -83), head + Vector2(0, -96),
		head + Vector2(45, -80), head + Vector2(56, -28), head + Vector2(39, 20),
		head + Vector2(0, 40), head + Vector2(-40, 20)
	]), SKIN)
	# Bangs.
	draw_colored_polygon(PackedVector2Array([
		head + Vector2(-55, -34), head + Vector2(-52, -78), head + Vector2(-13, -100),
		head + Vector2(38, -88), head + Vector2(49, -55), head + Vector2(9, -64),
		head + Vector2(-9, -23), head + Vector2(-22, -61), head + Vector2(-48, -45)
	]), HAIR)
	# Glasses, eyes and nose.
	for side in [-1, 1]:
		var eye := head + Vector2(side * 24, -24)
		draw_rect(Rect2(eye + Vector2(-19, -12), Vector2(38, 25)), Color("d8e9f4"), false, 3.5)
		if _blink < 0.13:
			draw_line(eye + Vector2(-8, 0), eye + Vector2(8, 0), INK, 3.0, true)
		else:
			draw_ellipse_placeholder(eye, Vector2(4, 7), Color("46352e"))
			draw_circle(eye + Vector2(-1, -2), 1.8, Color.WHITE)
	draw_line(head + Vector2(0, -8), head + Vector2(-2, 2), Color("d99d8e"), 2.0, true)
	# Mouth opens and closes while talking.
	var mouth_open := is_talking and sin(elapsed * 9.0) > 0.0
	if mouth_open:
		draw_circle(head + Vector2(0, 17), 7.0, Color("8e3d48"))
		draw_line(head + Vector2(-4, 14), head + Vector2(4, 14), Color.WHITE, 2.0, true)
	else:
		draw_arc(head + Vector2(0, 9), 10, 0.25, PI - 0.25, 16, Color("a8545b"), 2.5, true)

func _draw_hat(c: Vector2) -> void:
	var head := c + Vector2(0, -104)
	# Broad fantasy hat brim, crown, and gold trim.
	draw_colored_polygon(PackedVector2Array([
		head + Vector2(-176, -105), head + Vector2(-117, -133), head + Vector2(0, -145),
		head + Vector2(117, -133), head + Vector2(176, -105), head + Vector2(115, -91),
		head + Vector2(-115, -91)
	]), Color("182746"))
	draw_line(head + Vector2(-165, -108), head + Vector2(165, -108), GOLD, 7.0, true)
	draw_colored_polygon(PackedVector2Array([
		head + Vector2(-55, -111), head + Vector2(-44, -163), head + Vector2(-31, -181),
		head + Vector2(31, -181), head + Vector2(44, -163), head + Vector2(55, -111)
	]), Color("202b49"))
	draw_line(head + Vector2(-42, -157), head + Vector2(42, -157), GOLD, 8.0, true)
	draw_line(head + Vector2(-150, -109), head + Vector2(-75, -129), GOLD, 4.0, true)
	draw_line(head + Vector2(75, -129), head + Vector2(150, -109), GOLD, 4.0, true)
	draw_circle(head + Vector2(-68, -70), 8.0, GOLD)

func draw_ellipse_placeholder(at: Vector2, radius: Vector2, color: Color) -> void:
	# Draw an ellipse using a small polygon, avoiding any external assets.
	var points := PackedVector2Array()
	for i in range(16):
		var angle := TAU * float(i) / 16.0
		points.append(at + Vector2(cos(angle) * radius.x, sin(angle) * radius.y))
	draw_colored_polygon(points, color)
