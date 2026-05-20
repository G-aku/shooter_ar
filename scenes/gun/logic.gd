class_name GunLogic
extends Node

@export var gun: XRToolsPickable
@export var bullet: PackedScene

var can_shoot: bool = true

@onready var flash: CSGSphere3D = $"../Model/Flash"
@onready var laser: CSGCylinder3D = $"../Model/Laser"

func _on_gun_action_pressed(pickable: Variant) -> void:
	if can_shoot:
		fire_flash()
		fire_rate()
		print("BANG!")
		var b: Bullet = bullet.instantiate()
		b.transform = flash.global_transform
		get_tree().root.add_child(b)

func fire_rate() -> void:
	can_shoot = false
	await get_tree().create_timer(0.5).timeout
	can_shoot = true

func fire_flash() -> void:
	flash.show()
	await get_tree().create_timer(0.1).timeout
	flash.hide()

func _on_gun_grabbed(_pickable: Variant, _by: Variant) -> void:
	laser.show()

func _on_gun_dropped(_pickable: Variant) -> void:
	laser.hide()
