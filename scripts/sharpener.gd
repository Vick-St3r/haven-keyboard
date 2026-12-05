extends Node2D

@onready var button = $button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_mouse_shape_entered(shape_idx: int) -> void:
	button.play("hover")


func _on_area_2d_mouse_shape_exited(shape_idx: int) -> void:
	button.play("default")


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		button.play("clicked")
		await get_tree().create_timer(0.3).timeout
		var path = get_tree().current_scene.scene_file_path
		TransitionManager.go_to_scene(path)
