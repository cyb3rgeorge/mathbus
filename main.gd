extends Control

@onready var topic: Label = $Topic
@onready var playerName: Label = $Name
@onready var shakeTimer: Timer = $ShakeTimer
@onready var questionBox: Label = $QuestionBox
@onready var answerBox: LineEdit = $AnswerBox
@onready var countdown: Label = $CanvasLayer/Countdown

var D_Summary_scene = preload("res://D_Summary.tscn")

var timer: int = 60 # Supposed to be 60 but set differently for dev
var question: String
var answer: int
var previousQuestion: String
var previousAnswer: int
var n1: int
var n2: int
var operationNumber: int
var operation: String
const operationType = ["+", "-", "x", "÷"]
var questionType: int = 0

var numberGenerator = RandomNumberGenerator.new()
var operationGenerator = RandomNumberGenerator.new()


func _ready() -> void:
	Global.incorrect_questions_1 = 3
	Global.incorrect_questions_2 = 3
	Global.incorrect_questions_3 = 3
	topic.text = "Math Exercise: Day " + str(Global.day)
	playerName.text = "Name: " + Global.player_name
	answerBox.text_submitted.connect(_answer_confirmed)
	#_generate_question_1() 
	#_generate_question_2() 
	#_generate_question_3() 
	
	# Reset all questions to 0
	Global.questions_1 = 0
	Global.questions_2 = 0
	Global.questions_3 = 0
	
	# Set number of questions to be generated
	if Global.day == 1:
		Global.questions_1 = 10
	elif Global.day == 2:
		Global.questions_1 = 10 + Global.incorrect_questions_1
	elif Global.day == 3:
		Global.questions_1 = Global.incorrect_questions_1
		Global.questions_2 = 10
	elif Global.day == 4:
		Global.questions_1 = Global.incorrect_questions_1
		Global.questions_2 = Global.incorrect_questions_2
		Global.questions_3 = 10
	elif Global.day == 5:
		Global.questions_1 = 4 + Global.incorrect_questions_1
		Global.questions_2 = 3 + Global.incorrect_questions_2
		Global.questions_3 = 3 + Global.incorrect_questions_3
	
	# Reset all correct/incorrect questions to 0
	Global.correct_questions_1 = 0
	Global.correct_questions_2 = 0
	Global.correct_questions_3 = 0
	Global.incorrect_questions_1 = 0
	Global.incorrect_questions_2 = 0
	Global.incorrect_questions_3 = 0
	
	print("1: ", Global.questions_1)
	print("2: ", Global.questions_2)
	print("3: ", Global.questions_3)
	
	# Generate first question
	if Global.questions_3 > 0:
		_generate_question_3()
	elif Global.questions_2 > 0:
		_generate_question_2()
	elif Global.questions_1 > 0:
		_generate_question_1()
	if Global.questions_1 + Global.questions_2 + Global.questions_3 <= 0:
		_day_complete()
	
	
	
# Type 1 Question (additon or substraction between two integers)
func _generate_question_1():
	questionType = 1
	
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
	
	Global.questions_1 -= 1
	
# Type 2 Question (multiplication between two integers)
func _generate_question_2():
	questionType = 2
	
	n1 = numberGenerator.randi_range(-12, 12)
	n2 = numberGenerator.randi_range(-12, 12)
	operation = operationType[2]
	
	answer = n1 * n2
	
	question = str(n1) + " " + operation + " " + str(n2)
	questionBox.text = question
	print("--------")
	print("Q: ", question)
	print("A: ", answer)
	
	Global.questions_2 -= 1
	
# Type 3 Question (division between two integers returning an integer)
func _generate_question_3():
	questionType = 3
	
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
		
	Global.questions_3 -= 1
	
	
func _answer_confirmed(playerAnswerStr: String) -> void:
	# Check if the answer is correct
	var playerAnswer = int(playerAnswerStr)
	previousQuestion = question
	previousAnswer = answer
	#print(playerAnswer)
	if answer == playerAnswer:
		_correct()
	else:
		_incorrect()
		
	# Generate next question
	if Global.questions_3 > 0:
		_generate_question_3()
	elif Global.questions_2 > 0:
		_generate_question_2()
	elif Global.questions_1 > 0:
		_generate_question_1()
	if Global.questions_1 + Global.questions_2 + Global.questions_3 <= 0:
		_day_complete()
	
	
func _correct():
	# Calculate number of correct questions depending on the type
	if questionType == 1:
		Global.correct_questions_1 += 1
		print("T1 Correct")
	elif questionType == 2:
		Global.correct_questions_2 += 1
		print("T2 Correct")
	elif questionType == 3: 
		Global.correct_questions_3 += 1
		print("T3 Correct")
	else:
		pass
		
	# Calculate number of correct questions
	Global.correct = Global.correct_questions_1 + Global.correct_questions_2 + Global.correct_questions_3
	
	print("CORRECT! " + str(Global.correct) + "/" +str(Global.correct+Global.incorrect))
	answerBox.clear()
	
func _incorrect():
	print("INCORRECT! " + str(Global.correct) + "/" +str(Global.correct+Global.incorrect))
	answerBox.clear()


func _on_countdown_timer_timeout() -> void:
	timer -= 1
	print("Countdown: ", timer, " s")
	countdown.text = str(timer)
	if timer <= 0:
		_day_complete()

func _day_complete():
	# Calculate number of correct questions
	Global.correct = Global.correct_questions_1 + Global.correct_questions_2 + Global.correct_questions_3
	
	# Calculate number of incorrect questions
	# Incomplete questions are taken to be incorrect
	Global.incorrect_questions_1 = Global.questions_1 - Global.correct_questions_1
	Global.incorrect_questions_2 = Global.questions_2 - Global.correct_questions_2
	Global.incorrect_questions_3 = Global.questions_3 - Global.correct_questions_3
	Global.incorrect = Global.incorrect_questions_1 + Global.incorrect_questions_2 + Global.incorrect_questions_3
	
	print("DAY COMPLETE")
	Global.day += 1
	get_tree().change_scene_to_packed(D_Summary_scene)
