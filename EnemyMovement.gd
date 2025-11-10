extends CharacterBody2D

var speed = 200
var player = null

func _ready():
	player = get_parent().get_parent().find_child("Player")

func update_velocity():
	if player == null: return

	var playerPosition = player.position
	var direction = (playerPosition - position).normalized()
	
	velocity = direction * speed

func _physics_process(delta):
	update_velocity()
	move_and_slide()
