extends Node2D

func _ready() -> void:
    print("Hello Godot!")

func _process(delta: float) -> void:
    rotation += deg_to_rad(90) * delta
