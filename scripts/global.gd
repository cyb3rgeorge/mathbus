extends Node

var player_name = ""
var game_scene = preload("res://scenes/main.tscn")

#daily
var correct: int
var incorrect: int

#total
var T_correct = 0
var T_incorrect = 0
var T_Total


# Day-to-day variables

var answered_questions: int
var assigned_questions: int

var generate_questions_1: int
var generate_questions_2: int
var generate_questions_3: int

var assigned_questions_1: int
var assigned_questions_2: int
var assigned_questions_3: int

var correct_questions_1: int
var correct_questions_2: int
var correct_questions_3: int

var incorrect_questions_1: int
var incorrect_questions_2: int
var incorrect_questions_3: int

var day = 1


func resets():
	get_tree().change_scene_to_packed(game_scene)
	get_tree().reload_current_scene()
