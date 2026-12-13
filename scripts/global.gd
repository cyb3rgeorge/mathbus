extends Node

var player_name: String = ""
var game_scene = preload("res://scenes/main.tscn")
<<<<<<< HEAD
#var sound_volume: float = 100.0
var sound_volume: float = 80.0
=======
var sound_volume: float = 100.0
>>>>>>> ea20dba708e2c179ca565b72b678c46e5d9f8a8e

# Totals 

var total_correct: int
var total_incorrect: int
var total_assigned_questions: int


# Day-to-day variables
var chanceNumber

var correct: int
var incorrect: int

var answered_questions: int
var assigned_questions: int

var generate_questions_1: int
var generate_questions_2: int
var generate_questions_3: int

var correct_questions_1: int
var correct_questions_2: int
var correct_questions_3: int

var incorrect_questions_1: int
var incorrect_questions_2: int
var incorrect_questions_3: int

var assigned_questions_1: int
var assigned_questions_2: int
var assigned_questions_3: int


var day: int = 5


func resets():
	get_tree().change_scene_to_packed(game_scene)
	get_tree().reload_current_scene()

func music(volume: float):
	sound_volume = volume
