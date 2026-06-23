extends Node2D
@onready var world: AnimatedSprite2D = $world
@onready var animation: AnimationPlayer = $animation
@onready var start: AudioStreamPlayer = $start
@onready var atmosphere: AudioStreamPlayer = $atmosphere
@onready var black: ColorRect = $black

func _ready() -> void:
	if !Global.start_animation:
		start.play()
		black.show()
		
		
		await wait(4.0)
		
		start.stop()
		atmosphere.play()

		
		animation.play("spinning")
		await wait(1.0)
		black.hide()
		await animation.animation_finished
		get_tree().change_scene_to_file("res://scene/play.tscn")
	
	
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
