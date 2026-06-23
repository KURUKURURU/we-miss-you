extends Node2D
@onready var screen = $screen
@onready var music: AudioStreamPlayer = $music
@onready var button: AudioStreamPlayer = $button

#func _process(delta: float) -> void:
	#match screen.lives:
		#1:
			#


func pressed_button() -> void:
	button.play()


func _on_circle_pressed() -> void:
	screen.circle_pressed.emit()

func _on_triangle_pressed() -> void:
	screen.triangle_pressed.emit()

func _on_square_pressed() -> void:
	screen.square_pressed.emit()
