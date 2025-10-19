extends Node2D

func flash() -> void:
    modulate = Color(1, 0.5, 0.5)
    await get_tree().create_timer(0.2).timeout
    modulate = Color(1, 1, 1)
