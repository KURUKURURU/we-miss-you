extends Node2D
@onready var circle: TextureRect = $screen2/circle
@onready var square: TextureRect = $screen2/square
@onready var triangle: TextureRect = $screen2/triangle

var great = Color.from_string("ff0000", Color.WHITE) 
var meh = Color.from_string("ff0000", Color.WHITE) 
var bad = Color.from_string("ff0000", Color.WHITE) 

var shapes = ["TRIANGLE", "SQUARE", "CIRCLE"]

signal triangle_pressed
signal square_pressed
signal circle_pressed
signal _hide

func _ready() -> void:
	await _turn()

func _turn():
	randomize()
	var random = randi_range(0,2)
	var shape = shapes[random]
	
	_show(shape)
	print("start debug")
	
	match shape:
		"TRIANGLE":
			await triangle_pressed
		"SQUARE":
			await square_pressed
		"CIRCLE":
			await circle_pressed
			
	emit_signal("_hide")
	
	return


func _show(shape):
	triangle.hide()
	square.hide()
	circle.hide()
	
	match shape:
		"TRIANGLE":
			triangle.show()
		"SQUARE":
			square.show()
		"CIRCLE":
			circle.show()
		
	await _hide
	
	triangle.hide()
	square.hide()
	circle.hide()


func _on_circle_pressed() -> void:
	print_debug()
	emit_signal("circle_pressed")

func _on_triangle_pressed() -> void:
	print_debug()
	emit_signal("triangle_pressed")

func _on_square_pressed() -> void:
	print_debug()
	emit_signal("square_pressed")
