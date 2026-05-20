extends CharacterBody3D
class_name Bullet

var speed: float = 12

func _physics_process(_delta: float) -> void:
	velocity = -speed * get_global_transform().basis.z
	move_and_slide()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Target:
		print("Ding")
	queue_free()
