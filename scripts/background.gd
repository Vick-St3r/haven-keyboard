extends Node

#this is "_"
@onready var mouse = $mouse

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#makes _ disappear and reappear
	var tween = create_tween().set_loops()
	tween.tween_interval(0.6)
	tween.tween_callback(func(): mouse.visible = false)
	tween.tween_interval(0.8)
	tween.tween_callback(func(): mouse.visible = true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



# showing / hiding menus
@onready var config_menu: Node2D = $ConfigMenu

const hidden_pos = Vector2(0, -600)
var menu_tween

func show_credits_menu():
	print("A")
	

func show_config_menu():
	# cancel existing tweens
	if menu_tween && menu_tween.is_valid():
		menu_tween.kill()
	menu_tween = create_tween()
	menu_tween.set_trans(Tween.TRANS_ELASTIC)
	menu_tween.set_ease(Tween.EASE_OUT)
	menu_tween.tween_property(config_menu, "position", Vector2(0,0), 1.2)
	
func hide_config_menu():
	# cancel existing tweens
	if menu_tween && menu_tween.is_valid():
		menu_tween.kill()
	menu_tween = create_tween()
	#menu_tween.set_trans(Tween.TRANS_ELASTIC)
	menu_tween.set_ease(Tween.EASE_OUT)
	menu_tween.tween_property(config_menu, "position", hidden_pos, 0.3)
