extends Node

var player_name = ""

#daily
var correct = 0
var incorrect = 0
var Total

#total
var T_correct = 0
var T_incorrect = 0
var T_Total

var questions_1 = 0
var questions_2 = 0
var questions_3 = 0

var incorrect_questions_1 = 0
var incorrect_questions_2 = 0
var incorrect_questions_3 = 0

var day = 1

func _process(delta: float) -> void:
	Total = correct + incorrect
