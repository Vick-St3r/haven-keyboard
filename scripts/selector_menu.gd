extends Node2D

@onready var hardcore = $hardcore
@onready var normal = $normal
@onready var tutorial = $tutorial

const time = 0.3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#hardcore
func _on_area_2d_mouse_shape_entered(shape_idx: int) -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(hardcore, "position", Vector2(243, 365), time)

func _on_area_2d_mouse_shape_exited(shape_idx: int) -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(hardcore, "position", Vector2(243, 496), time)

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		TransitionManager.go_to_scene("res://scenes/hardcore_game.tscn")

#normal
func _on_normal_mouse_shape_entered(shape_idx: int) -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(normal, "position", Vector2(577, 373), time)

func _on_normal_mouse_shape_exited(shape_idx: int) -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(normal, "position", Vector2(577, 554), time)

func _on_normal_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		TransitionManager.go_to_scene("res://scenes/main_game.tscn")

#tutorial
func _on_tutorial_mouse_shape_entered(shape_idx: int) -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(tutorial, "position", Vector2(910, 365), time)

func _on_tutorial_mouse_shape_exited(shape_idx: int) -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(tutorial, "position", Vector2(910, 496), time)

func _on_tutorial_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		# reset comic to beginning
		Global.comic_frame = 0
		TransitionManager.go_to_scene("res://scenes/comic.tscn")

func _on_back_pressed() -> void:
	TransitionManager.go_to_scene("res://scenes/background.tscn")
