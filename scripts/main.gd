extends Control

@onready var topic: Label = $Topic
@onready var nameAndCompletion: Label = $NameAndCompletion
@onready var shakeTimer: Timer = $ShakeTimer
@onready var questionBox: Label = $QuestionBox
@onready var answerBox: LineEdit = $AnswerBox
@onready var countdown: Label = $CanvasLayer/Countdown

var summary_scene = preload("res://scenes/summary.tscn")

var timer: int = 60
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

var dayCompleted: bool = false
var numberGenerator = RandomNumberGenerator.new()

const chance = {
	0: ["-15 s", "Description", -15],
	1: ["-30 s", "Description", -30],
	2: ["+15 s", "Description", +15],
	3: ["+30 s", "Description", +30],
	4: ["Time halved", "Description", 0.50],
	5: ["Time doubled", "Description", 2],
	6: ["Amnesia", "Description", "Redo previous question"]
}


func _ready() -> void:
	$AudioStreamPlayer2D.volume_linear = Global.sound_volume / 100.0
	$PingSound.volume_linear = Global.sound_volume / 100.0
	#print("Day ", Global.day)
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
	# May set to a different value for debugging
	if Global.day == 1:
		Global.generate_questions_1 = 10 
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
	
	#print("1: ", Global.generate_questions_1)
	#print("2: ", Global.generate_questions_2)
	#print("3: ", Global.generate_questions_3)
	
	nameAndCompletion.text = "Name: " + Global.player_name + "\n " + str(Global.answered_questions) + "/" + str(Global.assigned_questions)
	
	# Generate first question
	if Global.generate_questions_3 > 0:
		_generate_question_3()
	elif Global.generate_questions_2 > 0:
		_generate_question_2()
	elif Global.generate_questions_1 > 0:
		_generate_question_1()
		
	$CanvasLayer/Transition.show()
	$AnimationPlayer.play("transition")
	await $AnimationPlayer.animation_finished
	$CanvasLayer/Transition.hide()
	
	answerBox.grab_focus()

	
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
	
	if n1 < 0 and n2 < 0:
		question = "(" + str(n1) + ")" + " " + operation + " " + "(" + str(n2) + ")"
	elif n2 < 0:
		question =  str(n1) + " " + operation + " " + "(" + str(n2) + ")"
	elif n1 < 0:
		question = "(" + str(n1) + ")" + " " + operation + " " + str(n2)
	else:
		question =  str(n1) + " " + operation + " " + str(n2)
	
	questionBox.text = question
	#print("--------")
	#print("Q: ", question)
	#print("A: ", answer)
	
	Global.generate_questions_1 -= 1
	
# Type 2 Question (multiplication between two integers)
func _generate_question_2():
	questionType = 2
	
	n1 = numberGenerator.randi_range(-12, 12)
	n2 = numberGenerator.randi_range(-12, 12)
	operation = OPERATION_TYPE[2]
	
	answer = n1 * n2
	
	if n1 < 0 and n2 < 0:
		question = "(" + str(n1) + ")" + " " + operation + " " + "(" + str(n2) + ")"
	elif n2 < 0:
		question =  str(n1) + " " + operation + " " + "(" + str(n2) + ")"
	elif n1 < 0:
		question = "(" + str(n1) + ")" + " " + operation + " " + str(n2)
	else:
		question =  str(n1) + " " + operation + " " + str(n2)

	questionBox.text = question
	#print("--------")
	#print("Q: ", question)
	#print("A: ", answer)
	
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
		if numerator < 0 and denominator < 0:
			question = "(" + str(numerator) + ")" + " " + operation + " " + "(" + str(denominator) + ")"
		elif denominator < 0:
			question =  str(numerator) + " " + operation + " " + "(" + str(denominator) + ")"
		elif numerator < 0:
			question = "(" + str(numerator) + ")" + " " + operation + " " + str(denominator)
		else:
			question =  str(numerator) + " " + operation + " " + str(denominator)
		questionBox.text = question
		#print("--------")
		#print("Q: ", question)
		#print("A: ", answer)
	else:
		#print("--------")
		#print("Q: ", question)
		#print("A: ", answer)
		#print("DENOMINATOR = 0 // REROLL")
		_generate_question_3() #Regenerate question
		
	Global.generate_questions_3 -= 1
	
	
# Check for correct/incorrect answers and generate next question
func _answer_confirmed(playerAnswer: String) -> void:
	$PingSound.play()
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

	if Global.answered_questions == (Global.assigned_questions + amnesiaNumber) and not dayCompleted:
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
	
	#print("CORRECT! " + str(Global.correct) + "/" +str(Global.correct+Global.incorrect))
	answerBox.clear()
	
func _incorrect():
	#print("INCORRECT! " + str(Global.correct) + "/" +str(Global.correct+Global.incorrect))
	answerBox.clear()


# Chance cards
func _on_chances_chance_number_chosen() -> void:
	$PingSound.play()
	var chanceNumber = Global.chanceNumber 
	#print(chanceNumber)
	if chanceNumber <= 3:
		timer += chance[chanceNumber][2]
	elif chanceNumber <= 5:
		timer = timer * chance[chanceNumber][2]
	else:
		if previousQuestion != "":
			answer = previousAnswer
			question = previousQuestion
			questionBox.text = question
			#print("--------")
			#print("Q: ", question)
			#print("A: ", answer)
			amnesiaNumber += 1
			nameAndCompletion.text = "Name: " + Global.player_name + "\n " + str(Global.answered_questions) + "/" + str(Global.assigned_questions + amnesiaNumber)
			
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
			pass
			
	#print("Day ", Global.day)
	timer = clamp(timer, 0, 600)
	if timer <= 0 and not dayCompleted:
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
	if timer <= 0 and not dayCompleted:
		_day_complete()


# Scene transition
func _day_complete():
	dayCompleted = true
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
	
	#print("DAY COMPLETE")
	#print(Global.correct)
	#print(Global.incorrect)
	Global.day += 1
	$CanvasLayer/Transition.show()
	$AnimationPlayer.play("transition_out")
	await $AnimationPlayer.animation_finished
	#print(summary_scene)
	#print("Day ", Global.day)
	get_tree().change_scene_to_packed.call_deferred(summary_scene)
	
