extends Node2D

@onready var answerBox: LineEdit = $AnswerBox

var question: String
var operationNumber: int
var operation: String
const operationType = ["+", "-", "x", "/"]
var answer: int

var numberGenerator = RandomNumberGenerator.new()
var operationGenerator = RandomNumberGenerator.new()


func _ready() -> void:
	answerBox.text_submitted.connect(_answer_confirmed)
	#_generate_question_1() 
	#_generate_question_2() 
	_generate_question_3() 
	print(question)
	
	
# Type 1 Question (additon or substraction between two integers)
func _generate_question_1():
	var n1 = numberGenerator.randi_range(-99, 99)
	var n2 = numberGenerator.randi_range(-99, 99)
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
	
# Type 2 Question (multiplication between two integers)
func _generate_question_2():
	var n1 = numberGenerator.randi_range(-12, 12)
	var n2 = numberGenerator.randi_range(-12, 12)
	
	answer = n1 * n2
	
	question = str(n1) + " x " + str(n2)
	
# Type 3 Question (division between two integers returning an integer)
func _generate_question_3():
	var n1 = numberGenerator.randi_range(-12, 12)
	var n2 = numberGenerator.randi_range(-12, 12)
	
	var nominator = n1 * n2
	var denominator = n1
	
	if denominator == 0:
		_generate_question_3()
	
	answer = n2
	
	question = str(nominator) + " / " + str(denominator)
	
	
func _answer_confirmed(playerAnswerStr: String) -> void:
	var playerAnswer = int(playerAnswerStr)
	print(playerAnswer)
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
