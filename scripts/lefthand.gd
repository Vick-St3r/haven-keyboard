extends AnimatedSprite2D

@onready var correcttext = $correctext

func _ready() -> void:
	frame_changed.connect(_on_frame_changed)

func _on_frame_changed() -> void:

	if animation == "intro":
		match frame: 
			0:
				correcttext.visible = false
			1:
				correcttext.visible = true
				correcttext.position = Vector2(-352.0, 138.0)
				correcttext.rotation_degrees = 8.0
			2:
				correcttext.position = Vector2(-348.0, 100.0)
				correcttext.rotation_degrees = 8.0
			3:
				correcttext.position = Vector2(-362.0, 105.0)
				correcttext.rotation_degrees = 5.5
			4:
				correcttext.position = Vector2(-371.0, 123.0)
				correcttext.rotation_degrees = 5.5
			5:
				correcttext.position = Vector2(-373.0, 128.0)
				correcttext.rotation_degrees = 5.5

	# IDLE
	if animation == "idle":
		match frame:
			0:
				correcttext.rotation_degrees = 5.0
				correcttext.position = Vector2(-377.0, 128.0)
			1:
				correcttext.rotation_degrees = 5.0
				correcttext.position = Vector2(-378.0, 125.0)
			2:
				correcttext.rotation_degrees = 3.5
				correcttext.position = Vector2(-384.0, 129.0)

	# OUTRO
	if animation == "outro":
		match frame: 
			0:
				correcttext.position = Vector2(-373.0, 128.0)
				correcttext.rotation_degrees = 5.5
			1: 
				correcttext.position = Vector2(-371.0, 123.0)
				correcttext.rotation_degrees = 5.5
			2:
				correcttext.position = Vector2(-362.0, 105.0)
				correcttext.rotation_degrees = 5.5
			3:
				correcttext.position = Vector2(-348.0, 100.0)
				correcttext.rotation_degrees = 8.0
			4: 
				correcttext.visible = true
				correcttext.position = Vector2(-352.0, 138.0)
				correcttext.rotation_degrees = 8.0
			5:
				correcttext.visible = false
