extends AnimatedSprite2D

@onready var correcttext = $correctext

var tween: Tween

func _ready() -> void:
	frame_changed.connect(_on_frame_changed)

func _on_frame_changed() -> void:
	if tween:
		tween.kill()
		
	tween = create_tween()

	if animation == "intro":
		if frame == 0:
			correcttext.visible = false

		if frame == 1:
			correcttext.visible = true
			tween.tween_property(correcttext, "rotation_degrees", 8.0, 0.25)
			tween.parallel().tween_property(correcttext, "position", Vector2(-352.0, 138.0), 0.25)

	# IDLE
	if animation == "idle":
		match frame:
			0:
				tween.tween_property(correcttext, "rotation_degrees", 8.0, 0.25)
				tween.parallel().tween_property(correcttext, "position", Vector2(-348.0, 100.0), 0.25)
			1:
				tween.tween_property(correcttext, "rotation_degrees", 5.5, 0.25)
				tween.parallel().tween_property(correcttext, "position", Vector2(-362.0, 105.0), 0.25)
			2:
				tween.tween_property(correcttext, "rotation_degrees", 5.5, 0.25)
				tween.parallel().tween_property(correcttext, "position", Vector2(-371.0, 123.0), 0.25)
			3:
				tween.tween_property(correcttext, "rotation_degrees", 5.5, 0.25)
				tween.parallel().tween_property(correcttext, "position", Vector2(-373.0, 128.0), 0.25)
			4:
				tween.tween_property(correcttext, "rotation_degrees", 5.5, 0.25)
				tween.parallel().tween_property(correcttext, "position", Vector2(-373.0, 128.0), 0.25)
			5:
				tween.tween_property(correcttext, "rotation_degrees", 5.5, 0.25)
				tween.parallel().tween_property(correcttext, "position", Vector2(-372.0, 124.0), 0.25)
			6:
				tween.tween_property(correcttext, "rotation_degrees", 3.0, 0.25)
				tween.parallel().tween_property(correcttext, "position", Vector2(-376.0, 128.0), 0.25)
			7:
				tween.tween_property(correcttext, "rotation_degrees", 4.0, 0.25)
				tween.parallel().tween_property(correcttext, "position", Vector2(-367.0, 127.0), 0.25)

	# OUTRO
	if animation == "outro":
		if frame == 0:
			correcttext.visible = true
			tween.tween_property(correcttext, "rotation_degrees", 8.0, 0.25)
			tween.parallel().tween_property(correcttext, "position", Vector2(-352.0, 138.0), 0.25)

		if frame == 1:
			correcttext.visible = false
