extends Node2D

@onready var answerBox: LineEdit = $AnswerBox

var answer: int
var question: String
var randomNumberGenerator = RandomNumberGenerator.new()


func _ready() -> void:
	answerBox.text_submitted.connect(_answer_confirmed)
	_generate_question()
	print(question)
	
	
func _generate_question():
	var number1 = randomNumberGenerator.randi_range(0, 100)
	var number2 = randomNumberGenerator.randi_range(0, 100)
	question = str(number1) + " + " + str(number2)
	answer = number1 + number2
	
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
