extends VBoxContainer
@onready var ping: AudioStreamPlayer2D = $ping


func mouse() -> void:
	ping.play()
