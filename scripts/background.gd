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
	
	# set menus to be hidden above the camera
	config_menu.position = hidden_pos
	config_menu.position = hidden_pos

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



# showing / hiding menus
@onready var config_menu: Node2D = $ConfigMenu
@onready var credits_menu: Node2D = $CreditsMenu

const hidden_pos = Vector2(0, -600)
var menu_tween
var is_menu_active = false

func show_menu(menu):
	menu_tween = create_tween()
	menu_tween.set_trans(Tween.TRANS_ELASTIC)
	menu_tween.set_ease(Tween.EASE_OUT)
	menu_tween.tween_property(menu, "position", Vector2(0,0), 1.2)
	is_menu_active = true
	
func hide_menus():
	# cancel existing tweens
	if menu_tween && menu_tween.is_valid():
		menu_tween.kill()
	menu_tween = create_tween()
	menu_tween.set_ease(Tween.EASE_OUT)
	menu_tween.tween_property(config_menu, "position", hidden_pos, 0.3)
	menu_tween.tween_property(credits_menu, "position", hidden_pos, 0.3)
	menu_tween.tween_callback(on_tween_finished)

func on_tween_finished():
	print("A")
	is_menu_active = false
