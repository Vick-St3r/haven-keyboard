extends Node2D

@onready var on = $on
@onready var off = $off

@onready var oncircle = $on2
@onready var offcircle = $off2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# load last value for visual effects option
	if Global.visualeffects:
		oncircle.visible = true
		offcircle.visible = false
	else:
		oncircle.visible = false
		offcircle.visible = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#visual effects: on

func _on_on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Global.visualeffects = true
		oncircle.visible = true
		offcircle.visible = false

#visual effects: off
func _on_off_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Global.visualeffects = false
		oncircle.visible = false
		offcircle.visible = true
