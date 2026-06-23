extends Node2D
@onready var label: RichTextLabel = $RichTextLabel
@onready var animation: AnimationPlayer = $animation
@onready var arrow: TextureRect = $arrow
@onready var ping: AudioStreamPlayer2D = $ping

var talking = false

signal advance

func _ready() -> void:
	hide()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		advance.emit()

func talk(message: String):
	ping.play()
	talking = true
	show()
	label.text = message
	
	animation.play("type")
	await animation.animation_finished
	
	arrow.show()
	await advance
	arrow.hide()
	talking = false
	hide()
	
