extends Node2D
@onready var circle: TextureRect = $screen2/circle
@onready var square: TextureRect = $screen2/square
@onready var triangle: TextureRect = $screen2/triangle
@onready var baseline: TextureRect = $screen2/Parallax2D/baseline
@onready var animation: AnimationPlayer = $screen2/progress/animation
@onready var progress: TextureProgressBar = $screen2/progress

var great = Color(3.019, 3.019, 3.019)
var meh = Color.from_string("edd6b1", Color.WHITE) 
var bad = Color.from_string("f08e45", Color.WHITE) 

var lives = 3
var take_life = false
var answered = true
var shape

var shapes = ["TRIANGLE", "SQUARE", "CIRCLE"]
var finish_progress = false

signal triangle_pressed
signal square_pressed
signal circle_pressed
signal _hide

func _process(delta: float) -> void:
	
	
	match lives:
		1:
			baseline.self_modulate = bad
		2:
			baseline.self_modulate = meh
		3:
			baseline.self_modulate = great
	
	
	finish_progress = progress.value >= 100


func _ready() -> void:
	await game_1()
	

func game_1():
	await _turn()
	
	if take_life:
		lives -= 1
		take_life = false
	

func _turn():
	
	answered = false
	var random = randi_range(0,2)
	shape = shapes[random]
	
	animation.play("grow")
	_show(shape)
	print("start debug")
	
	while !answered and !finish_progress:
		await get_tree().process_frame
	
	if !answered and finish_progress:
		take_life = true

	_hide.emit()
	
	triangle.hide()
	square.hide()
	circle.hide()
	


func _show(the_shape):
	print("showing ", the_shape)

	triangle.hide()
	square.hide()
	circle.hide()
	
	match the_shape:
		"TRIANGLE":
			triangle.show()
		"SQUARE":
			square.show()
		"CIRCLE":
			circle.show()
		
	
	await _hide
	


func _on_circle_pressed() -> void:
	if shape == "CIRCLE":
		print_debug()
		answered = true
	emit_signal("circle_pressed")

func _on_triangle_pressed() -> void:
	if shape == "TRIANGLE":
		print_debug()
		answered = true
	emit_signal("triangle_pressed")

func _on_square_pressed() -> void:
	if shape == "SQUARE":
		print_debug()
		answered = true
	emit_signal("square_pressed")
