extends Control

@onready var topic: Label = $Topic
@onready var playerName: Label = $Name
@onready var shakeTimer: Timer = $ShakeTimer
@onready var questionBox: Label = $QuestionBox
@onready var answerBox: LineEdit = $AnswerBox
@onready var countdown: Label = $CanvasLayer/Countdown

var timer: int = 10 # Supposed to be 60 but set to 10 for dev

var D_Summary_scene = preload("res://D_Summary.tscn")
var question: String
var answer: int
var previousQuestion: String
var previousAnswer: int
var n1: int
var n2: int
var operationNumber: int
var operation: String
const operationType = ["+", "-", "x", "÷"]

var numberGenerator = RandomNumberGenerator.new()
var operationGenerator = RandomNumberGenerator.new()


func _ready() -> void:
	topic.text = "Math Exercise: Day " + str(Global.day)
	playerName.text = "Name: " + Global.player_name
	answerBox.text_submitted.connect(_answer_confirmed)
	#_generate_question_1() 
	#_generate_question_2() 
	_generate_question_3() 
	
	
# Type 1 Question (additon or substraction between two integers)
func _generate_question_1():
	n1 = numberGenerator.randi_range(-99, 99)
	n2 = numberGenerator.randi_range(-99, 99)
	if n1 == 0 or n2 == 0:
		_generate_question_1()
		
	operationNumber = operationGenerator.randi_range(0,1)
	operation = operationType[operationNumber]
	#print(operation)
	
	if operationNumber == 0:
		answer = n1 + n2
	elif operationNumber == 1:
		answer = n1 - n2
	
	question = str(n1) + " " + operation + " " + str(n2)
	questionBox.text = question
	print("--------")
	print("Q: ", question)
	print("A: ", answer)
	
# Type 2 Question (multiplication between two integers)
func _generate_question_2():
	n1 = numberGenerator.randi_range(-12, 12)
	n2 = numberGenerator.randi_range(-12, 12)
	operation = operationType[2]
	
	answer = n1 * n2
	
	question = str(n1) + " " + operation + " " + str(n2)
	questionBox.text = question
	print("--------")
	print("Q: ", question)
	print("A: ", answer)
	
# Type 3 Question (division between two integers returning an integer)
func _generate_question_3():
	n1 = numberGenerator.randi_range(-12, 12)
	n2 = numberGenerator.randi_range(-12, 12)
	operation = operationType[3]
	
	var numerator = n1 * n2 # Make the product of the two values the numerator
	var denominator = n1 # Make the 1st factor the denominator
	
	if denominator != 0:
		answer = numerator / denominator
		question = str(numerator) + " " + operation + " " + str(denominator)
		questionBox.text = question
		print("--------")
		print("Q: ", question)
		print("A: ", answer)
	else:
		print("--------")
		print("Q: ", question)
		print("A: ", answer)
		print("DENOMINATOR = 0 // REROLL")
		_generate_question_3() #Regenerate question
	
	
func _answer_confirmed(playerAnswerStr: String) -> void:
	var playerAnswer = int(playerAnswerStr)
	previousQuestion = question
	previousAnswer = answer
	#print(playerAnswer)
	if answer == playerAnswer:
		_correct()
	else:
		_incorrect()
	
	
func _correct():
	Global.correct += 1
	print("CORRECT! " + str(Global.correct) + "/" +str(Global.correct+Global.incorrect))
	answerBox.clear()
	_ready()
	
func _incorrect():
	Global.incorrect += 1
	print("INCORRECT! " + str(Global.correct) + "/" +str(Global.correct+Global.incorrect))
	answerBox.clear()
	_ready()


func _on_countdown_timer_timeout() -> void:
	timer -= 1
	print("Countdown: ", timer, " s")
	countdown.text = str(timer)
	if timer <= 0:
		print("DAY COMPLETE")
		get_tree().change_scene_to_packed(D_Summary_scene)
		Global.day += 1
