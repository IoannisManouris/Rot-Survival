extends Node

var enemies = null
var weapon = null

func FetchClosestEnemy():
	var gunPosition = weapon.position
	var closestEnemy = null
	var closestDistance = null
	for enemy in enemies.get_children():
		var distance = gunPosition.distance_to(enemy.position)
		if closestDistance == null or distance < closestDistance:
			closestEnemy = enemy
			closestDistance = distance
	return closestEnemy

func _ready():
	weapon = get_parent()
	enemies = weapon.get_parent().get_parent().get_parent().find_child("Enemies")

func _physics_process(delta):
	if enemies == null or weapon == null: return
	
	var target = FetchClosestEnemy()
	if target == null: return

	var direction = weapon.global_position - target.global_position
	weapon.rotation = direction.angle()
	var angle_degrees = rad_to_deg(weapon.rotation)
	if angle_degrees > 90 or angle_degrees < -90:
		weapon.flip_h = true
		weapon.rotation += PI
	else:
		weapon.flip_h = false
