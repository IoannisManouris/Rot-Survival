extends Area2D

var player = null
var pickUpBaseSpeed = 600

func _ready():
	player = get_parent().find_child("Player")

func _physics_process(delta):
	var distance = position.distance_to(player.global_position)
	
	if distance < 10:
		Globals.TomatoGems += 1
		queue_free()
	elif position.distance_to(player.global_position) < 150:
		var direction = (player.global_position - global_position).normalized()
		position += direction * pickUpBaseSpeed * (1+Globals.Speed/100.0) * delta
