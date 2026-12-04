extends Node2D

@onready var on = $on
@onready var off = $off

@onready var oncircle = $on2
@onready var offcircle = $off2

var onclicked = true
var numclicked = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#visual effects: on
func _on_on_mouse_entered() -> void:
	#Global.visualeffects = true
	oncircle.visible = true

func _on_on_mouse_exited() -> void:
	if onclicked == false:
		oncircle.visible = false

func _on_on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		numclicked +=1
		Global.visualeffects = true
		oncircle.visible = true
		onclicked = true
		print("love visual stimuli")

func _on_off_mouse_entered() -> void:
	oncircle.visible = false

func _on_off_mouse_exited() -> void:
	offcircle.visible = false

func _on_off_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	pass # Replace with function body.
