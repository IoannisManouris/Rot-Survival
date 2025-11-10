extends Node

var weapon = null
var enemies = null

func wait(seconds):
	await get_tree().create_timer(seconds).timeout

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
	
	while not await wait(self.get_meta("Cooldown")*(1-Globals.AttackSpeed/100.0)):
		var target = FetchClosestEnemy()
		if target == null: return
		$ShootSFX.play()
		var bulletScene = preload("res://Bullet.tscn")
		var bullet = bulletScene.instantiate()
		bullet.set_meta("Damage", self.get_meta("Damage"))
		bullet.global_position = weapon.global_position
		bullet.target = target
		get_tree().current_scene.add_child(bullet)
