class_name Target
extends Node3D

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Bullet:
		var tw: Tween = create_tween()
		await tw.tween_property(self, "rotation_degrees:y", 359.0, 0.3).finished
		rotation_degrees.y = 0.0
