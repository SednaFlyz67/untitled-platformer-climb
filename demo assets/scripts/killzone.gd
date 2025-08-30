extends Area2D
var has_triggered = false
@onready var collision_shape = $CollisionShape2D
@onready var timer = $Timer
var has_died = false
func _on_body_entered(body: Node2D) -> void:
	if has_triggered:
		return

	has_triggered = true
	print("Triggered by:", body.name)
	Engine.time_scale = 0.2
	timer.start()
	body.play_death_animation()
	body.disable_input()
	collision_shape.disabled = true

	if body.has_method("play_death_animation"):
		body.play_death_animation()

		# Disable input on death
		if body.has_method("disable_input"):
			body.disable_input()
			
func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
