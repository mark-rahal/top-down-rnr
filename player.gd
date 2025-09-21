extends CharacterBody2D

var speed = 300
@onready var sprite = $Sprite2D

func get_input():
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_dir * speed

func _process(delta: float) -> void:
	if velocity.x < 0:
		sprite.flip_h = true
	elif velocity.x > 0:
		sprite.flip_h = false

func _physics_process(delta):
	get_input()
	move_and_collide(velocity * delta)