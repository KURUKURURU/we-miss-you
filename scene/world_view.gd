extends Node2D
@onready var world: AnimatedSprite2D = $world
@onready var animation: AnimationPlayer = $animation
@onready var start: AudioStreamPlayer = $start
@onready var atmosphere: AudioStreamPlayer = $atmosphere
@onready var black: ColorRect = $black

func _ready() -> void:
	
	#Global.start_animation = true #testtttttststststtst
	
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
		Global.start_animation = true
	else:
		bedtime()
	
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout

func bedtime():
	black.show()
	atmosphere.play()
	await wait(2.0)
	
	world.rotation = 0
	black.hide()
	await wait(1.0)
	
	animation.play("bedtime")
	await animation.animation_finished
	
	atmosphere.stop()
	black.show()
	await wait(3.0)
	black.hide()
	atmosphere.play()
	
	animation.play("calltime")
	await animation.animation_finished
	atmosphere.stop()
	
	await wait(1.0)
	Global.level += 1
	get_tree().change_scene_to_file("res://scene/play.tscn")
	
	
	
