extends Node2D

@onready var answerBox: LineEdit = $AnswerBox

var answer: int = 67

func _ready() -> void:
	answerBox.text_submitted.connect(_answer_confirmed)
	
func _answer_confirmed(playerAnswerStr: String) -> void:
	var playerAnswer = int(playerAnswerStr)
	print(playerAnswer)
	if answer == playerAnswer:
		_correct()
	else:
		_incorrect()

func _correct():
	Global.correct += 1
	print("CORRECT! " + str(Global.correct))
	
func _incorrect():
	Global.incorrect += 1
	print("INCORRECT! " + str(Global.incorrect))
