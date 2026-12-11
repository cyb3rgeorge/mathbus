extends Control

@onready var topic: Label = $Topic
@onready var nameAndCompletion: Label = $NameAndCompletion
@onready var shakeTimer: Timer = $ShakeTimer
@onready var questionBox: Label = $QuestionBox
@onready var answerBox: LineEdit = $AnswerBox
@onready var countdown: Label = $CanvasLayer/Countdown

var timer: int = 60 # Supposed to be 60 but set differently for dev
var question: String
var answer: int
var previousQuestion: String
var previousAnswer: int
var n1: int
var n2: int
var operationNumber: int
var operation: String
const OPERATION_TYPE = ["+", "-", "x", "÷"]
var questionType: int = 0
var amnesiaNumber: int = 0

var numberGenerator = RandomNumberGenerator.new()

const chance = {
	0: ["-10s", "Description", -10],
	1: ["-20s", "Description", -20],
	2: ["-30s", "Description", -30],
	3: ["+10s", "Description", 10],
	4: ["+20s", "Description", 20],
	5: ["+30s", "Description", 30],
	6: ["Time halved", "Description", 0.50],
	7: ["Time quartered", "Description", 0.25],
	8: ["Time doubled", "Description", 2],
	9: ["Amnesia", "Description", "Redo previous question"]
}


func _ready() -> void:
	$CanvasLayer/Transition.show()
	$AnimationPlayer.play("transition")
	await $AnimationPlayer.animation_finished
	$CanvasLayer/Transition.hide()
	Global.answered_questions = 0
	Global.assigned_questions = 0
	#Global.incorrect_questions_1 = 3
	#Global.incorrect_questions_2 = 3
	#Global.incorrect_questions_3 = 3
	topic.text = "Math Exercise: Day " + str(Global.day)
	answerBox.text_submitted.connect(_answer_confirmed)
	#_generate_question_1() 
	#_generate_question_2() 
	#_generate_question_3() 
	
	# Set number of questions to be generated
	if Global.day == 1:
		Global.generate_questions_1 = 3 # Set to a different value for debugging
	elif Global.day == 2:
		Global.generate_questions_1 = 10 + Global.incorrect_questions_1
	elif Global.day == 3:
		Global.generate_questions_1 = Global.incorrect_questions_1
		Global.generate_questions_2 = 10
	elif Global.day == 4:
		Global.generate_questions_1 = Global.incorrect_questions_1
		Global.generate_questions_2 = Global.incorrect_questions_2
		Global.generate_questions_3 = 10
	elif Global.day == 5:
		Global.generate_questions_1 = 4 + Global.incorrect_questions_1
		Global.generate_questions_2 = 3 + Global.incorrect_questions_2
		Global.generate_questions_3 = 3 + Global.incorrect_questions_3
	
	Global.assigned_questions = Global.generate_questions_1 + Global.generate_questions_2 + Global.generate_questions_3
	Global.assigned_questions_1 = Global.generate_questions_1
	Global.assigned_questions_2 = Global.generate_questions_2
	Global.assigned_questions_3 = Global.generate_questions_3
	
	# Reset all correct/incorrect questions to 0
	Global.correct_questions_1 = 0
	Global.correct_questions_2 = 0
	Global.correct_questions_3 = 0
	Global.incorrect_questions_1 = 0
	Global.incorrect_questions_2 = 0
	Global.incorrect_questions_3 = 0
	
	print("1: ", Global.generate_questions_1)
	print("2: ", Global.generate_questions_2)
	print("3: ", Global.generate_questions_3)
	
	nameAndCompletion.text = "Name: " + Global.player_name + "\n " + str(Global.answered_questions) + "/" + str(Global.assigned_questions)
	
	# Generate first question
	if Global.generate_questions_3 > 0:
		_generate_question_3()
	elif Global.generate_questions_2 > 0:
		_generate_question_2()
	elif Global.generate_questions_1 > 0:
		_generate_question_1()
	
	
# Type 1 Question (additon or substraction between two integers)
func _generate_question_1():
	questionType = 1
	
	n1 = numberGenerator.randi_range(-99, 99)
	n2 = numberGenerator.randi_range(-99, 99)
	if n1 == 0 or n2 == 0:
		_generate_question_1()
		
	operationNumber = numberGenerator.randi_range(0,1)
	operation = OPERATION_TYPE[operationNumber]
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
	
	Global.generate_questions_1 -= 1
	
# Type 2 Question (multiplication between two integers)
func _generate_question_2():
	questionType = 2
	
	n1 = numberGenerator.randi_range(-12, 12)
	n2 = numberGenerator.randi_range(-12, 12)
	operation = OPERATION_TYPE[2]
	
	answer = n1 * n2
	
	question = str(n1) + " " + operation + " " + str(n2)
	questionBox.text = question
	print("--------")
	print("Q: ", question)
	print("A: ", answer)
	
	Global.generate_questions_2 -= 1
	
# Type 3 Question (division between two integers returning an integer)
func _generate_question_3():
	questionType = 3
	
	n1 = numberGenerator.randi_range(-12, 12)
	n2 = numberGenerator.randi_range(-12, 12)
	operation = OPERATION_TYPE[3]
	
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
		#print("--------")
		#print("Q: ", question)
		#print("A: ", answer)
		#print("DENOMINATOR = 0 // REROLL")
		_generate_question_3() #Regenerate question
		
	Global.generate_questions_3 -= 1
	
	
# Check for correct/incorrect answers and generate next question
func _answer_confirmed(playerAnswer: String) -> void:
	Global.answered_questions += 1
	Global.answered_questions = clamp(Global.answered_questions, 0, Global.assigned_questions + amnesiaNumber)
	nameAndCompletion.text = "Name: " + Global.player_name + "\n " + str(Global.answered_questions) + "/" + str(Global.assigned_questions + amnesiaNumber)
	# Check if the answer is correct
	previousQuestion = question
	previousAnswer = answer
	#print(playerAnswer)
	if answer != 0:
		if answer == int(playerAnswer):
			_correct()
		else:
			_incorrect()
	else: 
		if str(answer) == playerAnswer:
			_correct()
		else:
			_incorrect()
		
	#print("1: ", Global.generate_questions_1)
	#print("2: ", Global.generate_questions_2)
	#print("3: ", Global.generate_questions_3)
	
	# Generate next question
	if Global.generate_questions_3 > 0:
		_generate_question_3()
	elif Global.generate_questions_2 > 0:
		_generate_question_2()
	elif Global.generate_questions_1 > 0:
		_generate_question_1()

	if Global.answered_questions == (Global.assigned_questions + amnesiaNumber):
		_day_complete()
	
func _correct():
	# Calculate number of correct questions depending on the type
	if questionType == 1:
		Global.correct_questions_1 += 1
		#print("T1 Correct")
	elif questionType == 2:
		Global.correct_questions_2 += 1
		#print("T2 Correct")
	elif questionType == 3: 
		Global.correct_questions_3 += 1
		#print("T3 Correct")
	else:
		pass
		
	# Calculate number of correct questions
	Global.correct = Global.correct_questions_1 + Global.correct_questions_2 + Global.correct_questions_3
	
	print("CORRECT! " + str(Global.correct) + "/" +str(Global.correct+Global.incorrect))
	answerBox.clear()
	
func _incorrect():
	print("INCORRECT! " + str(Global.correct) + "/" +str(Global.correct+Global.incorrect))
	answerBox.clear()


# Chance cards
func _on_chance_card_pressed() -> void:
	var chanceNumber = numberGenerator.randi_range(0, 9)
	#print(chanceNumber)
	var chanceSelected = chance[chanceNumber][0]
	print(chanceSelected)
	if chanceNumber <= 5:
		timer += chance[chanceNumber][2]
		_display_chance_event(chanceSelected)
	elif chanceNumber <= 8:
		timer = timer * chance[chanceNumber][2]
		_display_chance_event(chanceSelected)
	else:
		if previousQuestion != "":
			answer = previousAnswer
			question = previousQuestion
			questionBox.text = question
			print("--------")
			print("Q: ", question)
			print("A: ", answer)
			amnesiaNumber += 1
			nameAndCompletion.text = "Name: " + Global.player_name + "\n " + str(Global.answered_questions) + "/" + str(Global.assigned_questions + amnesiaNumber)
			_display_chance_event(chanceSelected)
			
			if Global.day == 1:
				Global.generate_questions_1 += 1 # Set to a different value for debugging
			elif Global.day == 2:
				Global.generate_questions_1 += 1
			elif Global.day == 3:
				Global.generate_questions_2 += 1
			elif Global.day == 4:
				Global.generate_questions_3 += 1
			elif Global.day == 5:
				if questionType == 1:
					Global.generate_questions_1 += 1
				elif questionType == 2:
					Global.generate_questions_2 += 1
				elif questionType == 3:
					Global.generate_questions_3 += 1
				else:
					Global.generate_questions_1 += 1
		else:
			_on_chance_card_pressed()
	
	timer = clamp(timer, 0, 600)
	if timer <= 0:
		_day_complete()


func _display_chance_event(chanceSelected):
	$CanvasLayer/NOTICE.text = chanceSelected
	$AnimationPlayer.play("Chance")
	await $AnimationPlayer.animation_finished
	$CanvasLayer/NOTICE.scale = Vector2(0, 0)
	
	
# Countdown
func _on_countdown_timer_timeout() -> void:
	timer -= 1
	#print("Countdown: ", timer, " s")
	countdown.text = str(timer)
	if timer <= 0:
		_day_complete()


# Scene transition
func _day_complete():
	# Calculate number of correct questions
	Global.correct = Global.correct_questions_1 + Global.correct_questions_2 + Global.correct_questions_3
	
	# Calculate number of incorrect questions
	# Incomplete questions are taken to be incorrect
	Global.incorrect_questions_1 = Global.assigned_questions_1 - Global.correct_questions_1
	Global.incorrect_questions_2 = Global.assigned_questions_2 - Global.correct_questions_2
	Global.incorrect_questions_3 = Global.assigned_questions_3 - Global.correct_questions_3
	Global.incorrect = Global.incorrect_questions_1 + Global.incorrect_questions_2 + Global.incorrect_questions_3
	
	Global.total_correct += Global.correct
	Global.total_incorrect += Global.incorrect
	Global.total_assigned_questions += Global.assigned_questions
	
	print("DAY COMPLETE")
	print(Global.correct)
	print(Global.incorrect)
	Global.day += 1
	var summary_scene = preload("res://scenes/summary.tscn")
	$CanvasLayer/Transition.show()
	$AnimationPlayer.play("transition_out")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_packed(summary_scene)
