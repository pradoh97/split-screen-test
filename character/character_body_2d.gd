extends CharacterBody2D
@export var player_n = 1

const SPEED = 300.0


func _physics_process(delta):
	match player_n:
		1:
			velocity = SPEED * Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		2:
			velocity = SPEED * Input.get_vector("left", "right", "up", "down")

	move_and_slide()
