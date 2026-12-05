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
@onready var play_menu: Node2D = $PlayMenu
@onready var play_button: Node2D = $button
@onready var config_button: Node2D = $config
@onready var credits_button: Node2D = $credits

const hidden_pos = Vector2(0, -650)
var menu_tween
var active_menu = null

func show_menu(menu):
	# only allow one menu on screen at a time
	if !active_menu:
		menu_tween = create_tween()
		menu_tween.set_trans(Tween.TRANS_ELASTIC)
		menu_tween.set_ease(Tween.EASE_OUT)
		menu_tween.tween_property(menu, "position", Vector2(0,0), 1.2)
		active_menu = menu

		# disable buttons
		play_button.clickable = false
		config_button.clickable = false
		credits_button.clickable = false


func hide_menus():
	# cancel existing tweens
	if menu_tween && menu_tween.is_valid():
		menu_tween.kill()
	menu_tween = create_tween()
	menu_tween.set_ease(Tween.EASE_OUT)
	menu_tween.tween_property(active_menu, "position", hidden_pos, 0.3)
	menu_tween.tween_callback(on_menu_hide_finished)

func on_menu_hide_finished():
	active_menu = null
	# enable buttons
	play_button.clickable = true
	config_button.clickable = true
	credits_button.clickable = true

# allow pressing esc to close menus
func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE || event.keycode == KEY_QUOTELEFT:
			hide_menus()

var is_fullscreen = false

func toggle_fullscreen() -> void:
	is_fullscreen = not is_fullscreen

	if is_fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

	#_update_fullscreen_color()
