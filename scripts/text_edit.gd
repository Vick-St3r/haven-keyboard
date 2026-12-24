extends TextEdit
@onready var main_game: Node = $".."
@onready var camera: Camera2D = $"../Camera2D"
@onready var particles: CPUParticles2D = $CPUParticles2D
@onready var cheatsheet = $"../lefthand"
@onready var correcttext = $"../lefthand/correctext"
@onready var righthand = $"../hand"
@onready var error_counter: Label = $"../ErrorCounter"
@onready var speed_particles: CPUParticles2D = $"../SpeedParticles"
@onready var screen_flash: AnimationPlayer = $"../Shaders/ScreenFlash"
@onready var combo_sfx: AudioStreamPlayer = $"../ComboSFX"
@onready var score_popup: Control = $"../ScorePopup"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text_changed.connect(_on_text_changed)
	syntax_highlighter = SpellingHighlighter.new()
	selecting_enabled = false
	grab_focus()

const particle_update_interval = 0.5
var sec = 0
var prev_text = ""

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# speed particle effect
	if !Global.tutorial && Global.visualeffects:
		sec += delta
		if (sec >= particle_update_interval):	
			var chars_added = max(0, actual_text.length() - prev_text.length())
			var particle_speed = min(float(chars_added) / 3, 4)
			var opacity = min(1, float(chars_added) / 3)
			var tween = create_tween()
			tween.tween_property(speed_particles, "speed_scale", particle_speed, 0.5)
			tween.tween_property(speed_particles, "self_modulate:a", opacity, 0.2)
			
			sec = 0
			prev_text = actual_text
	
	
var actual_text = ""
var total_chars_typed = 0
var wrong_chars_typed = 0
var accuracy : float = 0.0
var best_words_done = 0
var combo = 0
var streak_bonus = 0
var points_to_add = 0

func _on_text_changed() -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)
	### might need to test other vector2 
	tween.tween_property(righthand, "position", Vector2(979, 468), 0.1)
	tween.tween_property(righthand, "position", Vector2(979, 458), 0.1)
	if !main_game.badSentenceDone:
		process_input_A()
		accuracy = max(0, float(total_chars_typed - wrong_chars_typed) / total_chars_typed * 100)
	else:
		process_input_B()
		if !Global.tutorial && particles != null && Global.visualeffects:
			particles.global_position = get_caret_draw_pos() + global_position
			particles.global_position.y -= 15
			particles.restart()

func process_input_A():
	var prev_length = main_game.targetText.length()
	var cur_length = text.length()
	
	if cur_length >= prev_length:
		# character was added
		
		# the characters that were typed between previous check and this check
		var diff = text.substr(get_caret_column() - (cur_length - prev_length), cur_length - prev_length)
		set_text(main_game.targetText)
		total_chars_typed += diff.length()
		
		# track the new typed content, but don't apply it until we check that it's valid
		var new_actual_text = actual_text + diff
		
		# do not allow length of typed text to exceed length of target text
		if new_actual_text.length() <= main_game.targetText.length():
			# allow adding a character if the following conditions are met:
			# expected character is not a space
			# OR expected character is a space, player has typed everything before correctly, and player types a space
			if main_game.targetText[new_actual_text.length()-diff.length()] != ' ' || (actual_text == main_game.targetText.substr(0, new_actual_text.length()-1) && new_actual_text[new_actual_text.length()-1] == ' '):
				actual_text += diff
				# play screen flash on word completion
				if actual_text == main_game.targetText.substr(0, actual_text.length()) && actual_text[actual_text.length()-1] == ' ':
					
					# check that the added word wasn't typed previously
					if was_new_word_added():
						combo += 1
						points_to_add = min(combo, 7) * 5
						streak_bonus += points_to_add
						print(streak_bonus)
						play_score_popup()
						play_combo_effects()
					
			else:
				wrong_chars_typed += diff.length()
				camera.screen_shake(5, 0.1)
				combo = 0
		
		# check if added text is wrong
		if actual_text != main_game.targetText.substr(0, actual_text.length()):
			wrong_chars_typed += diff.length()
			camera.screen_shake(5, 0.1)
			combo = 0
		
	else:
		# character was removed
		var chars_removed = prev_length - cur_length
		set_text(main_game.targetText)
		actual_text = actual_text.substr(0, actual_text.length() - chars_removed)
		
	# always keep caret in sync with how much has been typed
	set_caret_column(actual_text.length())
	
	prev_length = text.length()
	
	# update sentence if user types everything correctly
	if actual_text == main_game.targetText:
		# update and reset data for next round
		main_game.characters_already_typed += actual_text.length();
		actual_text = ""
		prev_length = 0
		on_round_completion()
		
func process_input_B():
	# check if inputted text equals target text, ignoring any extra spaces
	var user_text_words = text.split(" ", false)
	var target_text_words = main_game.targetText.split(" ", false)
	
	# update error counter if in hardcore
	if get_parent().name == "hardcore game":
		update_error_counter()
		
	if user_text_words == target_text_words:
		on_round_completion()

func update_error_counter():
	var num_errors = 0
	var user_text_words = text.split(" ", false)
	var target_text_words = main_game.targetText.split(" ", false)
	var word_start_indices = get_word_start_indices(text)
	for i in user_text_words.size():
		if i >= target_text_words.size() || user_text_words[i] != target_text_words[i]:
			num_errors += 1
	error_counter.text = str(num_errors) + " Errors."
	
func was_new_word_added():
	var words_done = 0
	var user_text_words = actual_text.split(" ", false)
	var target_text_words = main_game.targetText.split(" ", false)
	var word_start_indices = get_word_start_indices(text)
	for i in user_text_words.size():
		if user_text_words[i] == target_text_words[i]:
			words_done += 1
	if words_done > best_words_done:
		best_words_done = words_done
		return true
	else:
		return false

func play_score_popup():
	if !Global.tutorial:
		score_popup.floating_label("+" + str(points_to_add), Vector2(200 + randf_range(-50, 50), 500 + randf_range(-50, 50)), 40 + min(combo, 7) * 7)

func play_combo_effects():
	# set intensity depending on combo
	var intensity = min(combo, 7);
	
	# set screen flash intensity
	if Global.tutorial == false:
		
		# play combo sfx
		if combo_sfx.sfx_map.has(intensity):
			combo_sfx.stream = combo_sfx.sfx_map[intensity]
			combo_sfx.play()
		
		if Global.visualeffects:
			var anim: Animation = screen_flash.get_animation("flash")
			var track_index: int = anim.find_track("CanvasLayer3/ColorRect:material:shader_parameter/strength", Animation.TYPE_VALUE)
			if track_index != -1:
				anim.track_set_key_value(track_index, 0, intensity * 0.3)
		
			screen_flash.stop()
			screen_flash.play("flash")
			camera.screen_shake(2 + intensity * 0.7, 0.1)

func on_round_completion():
	# update main game data first
	main_game.on_round_completion()
	if !main_game.badSentenceDone:
		selecting_enabled = false
		best_words_done = 0
		combo = 0
	else:
		selecting_enabled = true

class SpellingHighlighter extends SyntaxHighlighter:
	func _get_line_syntax_highlighting(line: int) -> Dictionary:
		var color_map = {}
		var text_edit = get_text_edit()
		var user_text = text_edit.actual_text
		var target_text = text_edit.main_game.targetText
		for i in target_text.length():
			if i >= user_text.length():
				color_map[i] = { "color": Color.WEB_GRAY }
			elif user_text[i] == target_text[i]:
				color_map[i] = { "color": Color.BLACK }
			else:
				color_map[i] = { "color": Color.RED }
			
		return color_map

class WordsHighlighter extends SyntaxHighlighter:
	func _get_line_syntax_highlighting(line: int) -> Dictionary:
		var color_map = {}
		var text_edit = get_text_edit()
		var user_text = text_edit.text
		var target_text = text_edit.main_game.targetText
		
		var user_text_words = user_text.split(" ", false)
		var word_start_indices = text_edit.get_word_start_indices(user_text)
		var target_text_words = target_text.split(" ", false)
		
		for i in user_text_words.size():
			if i >= target_text_words.size():
				color_map[word_start_indices[i]] = { "color": Color.RED }
			elif user_text_words[i] == target_text_words[i]:
				color_map[word_start_indices[i]] = { "color": Color.BLACK }
			else:
				color_map[word_start_indices[i]] = { "color": Color.RED }
		
		return color_map
		
class HardcoreHighlighter extends SyntaxHighlighter:
	func _get_line_syntax_highlighting(line: int) -> Dictionary:
		var color_map = {}
		color_map[0] = { "color": Color.BLACK }
		return color_map

func get_word_start_indices(text):
	var indices = []
	for i in text.length():
		if text[i] != ' ' && (i == 0 || text[i-1] == ' '):
			indices.append(i)
	return indices

func update_highlights():
	if main_game.badSentenceDone:
		# different behaviour depending on whether game is in hardcore mode
		if get_parent().name != "hardcore game":
			cheatsheet.visible = true
			print("cheatsheet is visible")
			correcttext.text = main_game.targetText
			cheatsheet.play("intro")
			await cheatsheet.animation_finished
			cheatsheet.play("idle")
			syntax_highlighter = WordsHighlighter.new()
		else:
			syntax_highlighter = HardcoreHighlighter.new()
			update_error_counter()
	else:
		syntax_highlighter = SpellingHighlighter.new()
		if get_parent().name == "hardcore game":
			error_counter.text = ""

func move_caret_to_error():
	var user_text_words = text.split(" ", false)
	var target_text_words = main_game.targetText.split(" ", false)
	var word_start_indices = get_word_start_indices(text)
	
	for i in range(1, user_text_words.size()):
		if user_text_words[i] != target_text_words[i]:
			if i == user_text_words.size()-1 || user_text_words[i+1] == target_text_words[i+1]:
				set_caret_column(word_start_indices[i] + user_text_words[i].length())
				break
		

# controlling inputs

const blocked_actions = [
	"ui_paste",
	"ui_text_caret_left",
	"ui_text_caret_right",
	"ui_text_caret_up",
	"ui_text_caret_down",
	"ui_text_caret_word_left",
	"ui_text_caret_word_right",
	"ui_text_caret_line_start",
	"ui_text_caret_line_end",
	"ui_text_caret_page_up",
	"ui_text_caret_page_down",
	"ui_text_caret_document_start",
	"ui_text_caret_document_end"
]

func _gui_input(event: InputEvent) -> void:
	
	if !main_game.badSentenceDone:
		# block enter and tab keys
		if event is InputEventKey:
			if event.keycode == KEY_ENTER || event.keycode == KEY_KP_ENTER || event.keycode == KEY_TAB:
				accept_event()
		
		# block mouse buttons
		if event is InputEventMouseButton:
			accept_event()
		
		for i in blocked_actions:
			if event.is_action(i):
				accept_event()
	else:
		if event is InputEventKey:
			if event.keycode == KEY_TAB && get_parent().name != "hardcore game":
				move_caret_to_error()
				accept_event();
	
	# return to main menu
	if event is InputEventKey:
		if event.keycode == KEY_QUOTELEFT:
			# disable tutorial mode in case player exits during tutorial
			Global.tutorial_done = true
			Global.tutorial = false
			TransitionManager.go_to_scene("res://scenes/background.tscn")
			accept_event()
