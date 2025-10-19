extends Node2D

const BULLET_SCENE := preload("res://Bullet.tscn")

func shoot() -> void:
    var b := BULLET_SCENE.instantiate()
    add_child(b)
    b.global_position = global_position
