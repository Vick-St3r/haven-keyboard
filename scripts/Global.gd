extends Node

var timeLimit = 0;

var tutorial = false
var tutorial_done = false
const tutorial_text_scrambled = "This is the tutorial! Type what you see the on gray text. The faster you go, higher the grade you get. Keeping a streak words of with no errors builds a up combo that improves your grade. you When finish, bounce back to fix your errors!"
const tutorial_text_original = "This is the tutorial! Type what you see on the gray text. The faster you go, the higher grade you get. Keeping a streak of words with no errors builds up a combo that improves your grade. When you finish, bounce back to fix your errors!"

var comic_frame: int = 0

var visualeffects = true

# defaults to normal mode
var last_played_mode_scene = "res://scenes/main_game.tscn"
