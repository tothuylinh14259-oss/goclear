extends Node

func _ready() -> void:
    if has_node("Button"):
        var button: Button = $Button
        button.pressed.connect(_on_button_pressed)

func _on_button_pressed() -> void:
    print("Button pressed")
