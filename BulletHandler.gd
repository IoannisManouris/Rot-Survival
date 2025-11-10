extends Area2D

@export var speed = 1000
var direction = Vector2.ZERO
var target = null

var triggered = false

func _physics_process(delta):	
	if triggered: return
	if target != null and target.is_inside_tree():
		direction = (target.global_position - global_position).normalized()
		
		position += direction * speed * delta
		rotation = direction.angle()

		if position.distance_to(target.global_position) < 10:
			triggered = true
			$Sprite2D.queue_free()
			$HitSFX.play()
			target.set_meta("Health", target.get_meta("Health")-self.get_meta("Damage"))
			if target.get_meta("Health") <= 0:
				target.queue_free()
				$KillSFX.play()
				Globals.Kills += 1
				await get_tree().create_timer(1).timeout
			else:
				var targetCharacter = null
				if target != null: 
					targetCharacter = target.find_child("Sprite2D")
					targetCharacter.modulate = Color(1, 0, 0)
				await get_tree().create_timer(0.1).timeout
				if target != null: 
					targetCharacter.modulate = Color(1, 1, 1, 1)
				await get_tree().create_timer(0.9).timeout
			queue_free()
	else:
		queue_free()
