extends Node

@onready var reportcardpop = $reportcard

@onready var gradetext = $reportcard/grade
@onready var wpmtext = $reportcard/wpm
@onready var timetext = $reportcard/time
@onready var scoretext = $reportcard/score
@onready var accuracytext = $reportcard/accuracy
var grade: String
var wpm: float
var sec: float
var accuracy: float
var score: float

@onready var wpmchar = $reportcard/wpmdesc/wpmchar
@onready var wpmfeed = $reportcard/wpmdesc/wpmfeed

@onready var timechar = $reportcard/timedesc/timechar
@onready var timefeed = $reportcard/timedesc/timefeed

@onready var accchar = $reportcard/accdesc/accchar
@onready var accfeed = $reportcard/accdesc/accfeed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_ELASTIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(reportcardpop, "position", Vector2(0,0), 1.2)

	# Grab the data straight from your Singleton autoload
	grade = Signalsender.final_grade
	wpm = Signalsender.final_wpm
	sec = Signalsender.final_sec
	accuracy = Signalsender.final_accuracy
	score = Signalsender.final_score

	print("Grade: ", grade)
	print("WPM: ", wpm)
	print("Time: ", sec)
	print("Accuracy: ", accuracy)
	print("Score: ", score)

	gradetext.text = str(grade)
	wpmtext.text = str(int(wpm))
	timetext.text = str(int(sec))
	scoretext.text = str(int(score))
	accuracytext.text = str(int(accuracy)) + "%"

	if wpm >= 70:
		wpmchar.text = "E"
		wpmfeed.text = "Your knowledge is evident and your speed is clear."
	elif wpm >= 60: 
		wpmchar.text = "G"
		wpmfeed.text = "You ask meaningful questions."
	elif wpm >= 50: 
		wpmchar.text = "S"
		wpmfeed.text = "You're encouraged to pay more attention in class."
	else:
		wpmchar.text = "N"
		wpmfeed.text = "You need to show up to class more."
	#--------------
	if sec >= Global.timeLimit*0.90:
		timechar.text = "N"
		timefeed.text = "You need to show up to class more."
	elif sec >= Global.timeLimit*0.80: 
		timechar.text = "S"
		timefeed.text = "You're encouraged to pay more attention in class."
	elif sec >= Global.timeLimit*0.70: 
		timechar.text = "G"
		timefeed.text = "You ask meaningful questions."
	else:
		timechar.text = "E"
		timefeed.text = "Your knowledge is evident and your speed is clear."
	#--------------
	if accuracy >= 95:
		accchar.text = "E"
		accfeed.text = "Your writing is accurate and clear."
	elif accuracy >= 90:
		accchar.text = "G"
		accfeed.text = "Your writing is clear."
	elif accuracy >= 85:
		accchar.text = "S"
		accfeed.text = "You are encouraged to practice writing."
	else: 
		accchar.text = "N"
		accfeed.text = "Get better hand writing."

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# for testing only, replace these with actual buttons later
func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		print("A")
		if event.keycode == KEY_TAB:
			# restart
			get_tree().change_scene_to_file("res://scenes/main_game.tscn")
		if event.keycode == KEY_SPACE:
			# return to main menu
			get_tree().change_scene_to_file("res://scenes/background.tscn")
