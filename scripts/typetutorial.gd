### need to add signal sending stuff
extends Node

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
var badSentenceDone = false;
var sec: float = 0.0
var timeLeft: float = 100;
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
	Global.tutorial = true
	#originalText = clean_string(originalText)
	targetText = Global.tutorial_text_scrambled
	textedit.set_text(targetText)
	
	textedit.position.x = targetTextDisplay.position.x
	textedit.position.y = targetTextDisplay.position.y
	textedit.size.x = targetTextDisplay.size.x
	textedit.size.y = targetTextDisplay.size.y

func clean_string(text):
	# remove any extra spaces around the string
	text = text.strip_edges()
	var new_string = ""
	for i in text.length():
		if text.unicode_at(i) >= 32 && text.unicode_at(i) <= 126:
			new_string += text[i]
	return new_string

func scrambleText(text):
	var words = text.split(" ", false)
	var num_swaps = roundi(words.size() / 10.0)
	var indices = range(0, words.size() - 1)
	indices.shuffle()
	var swap_indices = indices.slice(0, num_swaps)
	swap_indices.sort()
	print(swap_indices)
	for i in swap_indices:
		words = swapAtIndex(words, i)
	return " ".join(words)

func swapAtIndex(arr, index):
	var temp = arr[index+1]
	arr[index+1] = arr[index]
	arr[index] = temp
	return arr;

func on_round_completion():
	print("1st tut done")
	Signalsender.badtext = targetText
	TransitionManager.go_to_scene("res://scenes/comic.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#time + wpm calculations
	sec += delta
	#timeLeft -= delta
	#timertext.text = str(int(timeLeft))
	minutes = sec/60
	wpm = (total_characters_typed/5)/(minutes +0.000001)
	wpmnote.text = "WPM: \n" + str(wpm)
	accuracy_note.text = "Accuracy: \n" + str(roundi(textedit.accuracy)) + "%"
	score = wpm * textedit.accuracy
	
	if score >= 7000:
		grade.text = "A"
	elif score >= 6000: 
		grade.text = "B"
	elif score >= 5000: 
		grade.text = "C"
	elif score >= 4000: 
		grade.text = "D"
	else:
		grade.text = "F"

	# player loses
	if timeLeft <= 0:
		grade.text = "F";
		sendvariables()
		get_tree().change_scene_to_file("res://scenes/background.tscn")
	
func _on_text_edit_text_changed() -> void:
	total_characters_typed = textedit.actual_text.length() + characters_already_typed

func sendvariables():
	Signalsender.final_grade = grade.text
	Signalsender.final_wpm = wpm
	Signalsender.final_sec = sec
	Signalsender.final_accuracy = textedit.accuracy
	Signalsender.final_score = score
