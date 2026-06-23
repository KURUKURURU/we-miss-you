extends Node2D
@onready var _float: Button = $VBoxContainer/float
@onready var _stay: Button = $VBoxContainer/stay
@onready var _dad: Button = $VBoxContainer/dad
@onready var ping: AudioStreamPlayer2D = $VBoxContainer/ping
@onready var world: AnimatedSprite2D = $world
@onready var animation: AnimationPlayer = $animation
@onready var buttons: VBoxContainer = $VBoxContainer
@onready var atmosphere: AudioStreamPlayer = $atmosphere
@onready var youstayed: RichTextLabel = $youstayed



func stay() -> void:
	atmosphere.play()
	animation.play("spinning_2")
	buttons.hide()
	world.show()
	youstayed.show()


func float() -> void:
	pass # Replace with function body.


func dad() -> void:
	pass # Replace with function body.
