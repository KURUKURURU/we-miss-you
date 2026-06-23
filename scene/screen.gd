extends Node2D
@onready var circle: TextureRect = $screen2/circle
@onready var square: TextureRect = $screen2/square
@onready var triangle: TextureRect = $screen2/triangle
@onready var baseline: TextureRect = $screen2/Parallax2D/baseline
@onready var animation: AnimationPlayer = $screen2/progress/animation
@onready var progress: TextureProgressBar = $screen2/progress
@onready var pickup: AudioStreamPlayer = $"../pickup"
@onready var interference: AudioStreamPlayer = $"../interference"
@onready var textbox: Node2D = $"../textbox"
@onready var phone: TextureButton = $"../phone"
@onready var dial: AudioStreamPlayer = $"../dial"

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
signal _pickup

func _process(delta: float) -> void:
	
	if textbox.talking:
		phone.disabled = true
	else:
		phone.disabled = false
	
	match lives:
		1:
			baseline.self_modulate = bad
		2:
			baseline.self_modulate = meh
		3:
			baseline.self_modulate = great
	
	finish_progress = progress.value >= 100

func _ready() -> void:
	match Global.level:
		1:
			level_1()
		2:
			level_2()
		3:
			level_3()

func level_1():
	await _pickup
	await game_1()
	
	await dial.finished
	await wait(1.0)
	await textbox.talk("Hi.")
	await textbox.talk("Just wanted to reach out. Didn't think you'd pick up.")
	await textbox.talk("I know how you are and everything, and that's me trying not to be rude.")
	await textbox.talk("I know you can hear me. You have to say something, being alone won't fix what's wrong with your life.")
	await textbox.talk("Since middle school you've been like this. Victimizing yourself and acting like everyone did this to you.")
	await textbox.talk("You can very easily walk away from this mess.")
	await textbox.talk("Just leave")
	
	phone.button_pressed = false
	await wait(1.5)
	get_tree().change_scene_to_file("res://scene/world_view.tscn")

func level_2():
	await _pickup
	await game_2()
	
	await dial.finished
	await wait(1.0)
	await textbox.talk("..")
	await textbox.talk("Mom thinks you're selfish for causing all this trouble.")
	await textbox.talk("Haven't even seen Dad.")
	await textbox.talk("I don't want to say she's right, but you are acting pretty stupid.")
	await textbox.talk("I think you read too much of The Little Prince.")
	await textbox.talk("You're not talking. Kinda expected it though, from what I heard from your school friend.")
	await textbox.talk("Well. Call me when you're finished.")
	await textbox.talk("Don't do anything stupid.")
	
	phone.button_pressed = false
	await wait(1.5)
	get_tree().change_scene_to_file("res://scene/world_view.tscn")
	
func level_3():
	await _pickup
	await game_3()
	
	await dial.finished
	await wait(1.0)
	await textbox.talk("Hi.")
	await textbox.talk("It's Dad.")
	await textbox.talk("...Sometimes you're on your own planet.")
	await textbox.talk("It's just so hard to talk to you.")
	await textbox.talk("But I'm going to forgive you for doing this, and it's okay if you don't say anything.")
	await textbox.talk("I just want you to come back to Earth, live out the rest of your life.")
	await textbox.talk("At least as long as I'm still on it.")
	await textbox.talk("Don't float away. Come back.")
	
	phone.button_pressed = false
	await wait(3.0)
	get_tree().change_scene_to_file("res://scene/should_i.tscn")
	
	
func game_1():
	interference.play()
	textbox.talking = true
	await _turn()
	await _turn()
	await _turn()
	await _turn()
	
	if take_life:
		lives -= 1
		take_life = false
		await game_1()
	else:
		interference.stop()
		await wait(1.0)
		dial.play()
		
	print(lives)

func game_2():
	progress.max_value = 70
	interference.play()
	textbox.talking = true
	await _turn()
	await _turn()
	await _turn()
	await _turn()
	
	if take_life:
		lives -= 1
		take_life = false
		await game_1()
	else:
		interference.stop()
		await wait(1.0)
		dial.play()
		
	print(lives)

func game_3():
	progress.max_value = 40
	interference.play()
	textbox.talking = true
	await _turn()
	await _turn()
	await _turn()
	await _turn()
	
	if take_life:
		lives -= 1
		take_life = false
		await game_1()
	else:
		interference.stop()
		await wait(1.0)
		dial.play()
		
	print(lives)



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
	animation.stop()
	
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
	triangle.hide()
	square.hide()
	circle.hide()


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


func _on_phone_toggled(toggled_on: bool) -> void:
	pickup.play()
	#await pickup.finished
	_pickup.emit()
	
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
