extends Node

signal reportcard(grade: String, wpm: float, sec: float, accuracy: float, score: float)

@onready var textedit = $TextEdit
var targetText = "";
@onready var targetTextDisplay = $texttype
@onready var timertext = $clock/time
@onready var animation_player: AnimationPlayer = $Shaders/AnimationPlayer
@onready var camera: Camera2D = $Camera2D
@onready var cheatsheet = $lefthand

var originalSentences;
var scrambledSentences;
var curSentence = 0;
var badSentenceDone = true;
var sec: float = 0.0
var timeLeft: float = 100;
var accuracy: float = 0.0
#var originalText = "This is the tutorial text for now. I will write an actual text when I get home or someone else can do that."

var total_characters_typed: int = 0
var previous_length: int = 0
var wpm: int = 0
var characters_already_typed = 0;
var minutes: float = 0.0
var score: float = 0.0

@onready var wpmnote = $stickynote/wpm
@onready var accuracy_note = $stickynote/accuracy
@onready var grade = $grade/actualgrade

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	grade.text = Signalsender.final_grade
	wpm = Signalsender.final_wpm
	sec = Signalsender.final_sec
	accuracy = Signalsender.final_accuracy
	score = Signalsender.final_score
	
	Global.tutorial = true
	targetText = Global.tutorial_text_original
	textedit.set_text(Global.tutorial_text_scrambled)
	textedit.update_highlights()
	
	textedit.position.x = targetTextDisplay.position.x
	textedit.position.y = targetTextDisplay.position.y
	textedit.size.x = targetTextDisplay.size.x
	textedit.size.y = targetTextDisplay.size.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#timeLeft -= sec
	#timertext.text = str(int(timeLeft))
	minutes = sec/60
	wpm = (total_characters_typed/5)/(minutes +0.000001)
	wpmnote.text = "WPM: \n" + str(wpm)
	accuracy_note.text = "Accuracy: \n" + str(roundi(textedit.accuracy)) + "%"
	score = wpm * textedit.accuracy
	
	if score >= 8000:
		grade.text = "A"
	elif score >= 7000: 
		grade.text = "B"
	elif score >= 6000: 
		grade.text = "C"
	elif score >= 5000: 
		grade.text = "D"
	else:
		grade.text = "F"

	# player loses
	if timeLeft <= 0:
		grade.text = "F";
		#sendvariables()
		get_tree().change_scene_to_file("res://scenes/background.tscn")

func on_round_completion():
	print("2nd tut done")
	Global.tutorial_done = true
	Global.tutorial = false
	TransitionManager.go_to_scene("res://scenes/selector_menu.tscn")

func _on_text_edit_text_changed() -> void:
	total_characters_typed = textedit.actual_text.length() + characters_already_typed
