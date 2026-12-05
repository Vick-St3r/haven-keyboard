extends Node2D

@onready var comic: AnimatedSprite2D = $AnimatedSprite2D
@onready var skip = $skip
@onready var countdown: Label = $countdown

var holdsec = 0
var holding = false
var tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	comic.frame = Global.comic_frame
	fade_frame()
	
	#tween = create_tween()
	#tween.tween_property(comic, "modulate:a", 1.0, 3.0) 
	#tween.set_trans(Tween.TRANS_SINE) 
	#tween.set_ease(Tween.EASE_OUT)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if holding:
		holdsec+=delta
		countdown.text = str(int(4 - holdsec))
		
		if holdsec >= 3: 
			Global.tutorial_done = true
			Global.tutorial = false
			holding = false
			TransitionManager.go_to_scene("res://scenes/selector_menu.tscn")

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton && !skip.is_hovered():
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if comic.frame == 4:
				Global.comic_frame = comic.frame +1
				TransitionManager.go_to_scene("res://scenes/typetutorial.tscn")
			elif comic.frame == 7:
				TransitionManager.go_to_scene("res://scenes/bouncetutorial.tscn")
			else:
				#print("poo")
				change_frame(comic.frame+1)

func change_frame(frame: int) -> void:
	if tween and tween.is_running():
		tween.kill()
	comic.frame = frame
	fade_frame()
	#comic.modulate.a = 0.0
	#tween = create_tween()
	#tween.tween_property(comic, "modulate:a", 1.0, 3.0) 
	#tween.set_trans(Tween.TRANS_SINE) 
	#tween.set_ease(Tween.EASE_OUT)

func fade_frame() -> void:
	comic.modulate.a = 0.0
	
	tween = create_tween()
	tween.tween_property(comic, "modulate:a", 1.0, 3.0) 
	tween.set_trans(Tween.TRANS_SINE) 
	tween.set_ease(Tween.EASE_OUT)



#func _on_skip_pressed() -> void:
		#TransitionManager.go_to_scene("res://scenes/selector_menu.tscn")

func _on_skip_button_down() -> void:
	holding = true
	holdsec = 0.0

func _on_skip_button_up() -> void:
	holding = false
	countdown.text = ""
