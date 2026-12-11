extends Control

signal chance_number_chosen

var normal = preload("res://resources/normal.tres")
var get_choose = preload("res://resources/get_choose.tres")
var numberGenerator = RandomNumberGenerator.new()
var chanceNumber: int
var chanceNode

func _on_chance_card_pressed() -> void:
	#get_tree().paused = true
	$".".show()
	number()
	#print("Chance Node: " + str(chanceNode))
	for i in range (2):
		for x in $bg.get_children():
			#print(x)
			x.scale=Vector2(1.2,1.2)
			x.add_theme_stylebox_override("normal", get_choose)
			await get_tree().create_timer(0.1).timeout
			x.scale=Vector2(1,1)
			x.add_theme_stylebox_override("normal", normal)
	for x in $bg.get_children():
		#print(x)
		x.scale=Vector2(1.2,1.2)
		x.add_theme_stylebox_override("normal", get_choose)
		await get_tree().create_timer(0.1).timeout
		if x == chanceNode:
			await get_tree().create_timer(0.4).timeout
			chance_number_chosen.emit()
			#get_tree().paused = false
			$".".hide()
		x.scale=Vector2(1,1)
		x.add_theme_stylebox_override("normal", normal)
	
	
func number():
	var chanceNumber = numberGenerator.randi_range(0, 6)
	Global.chanceNumber = chanceNumber
	#print(chanceNumber)
	if chanceNumber == 0:
		chanceNode = $bg/Chances_0
	elif chanceNumber == 1:
		chanceNode = $bg/Chances_1
	elif chanceNumber == 2:
		chanceNode = $bg/Chances_2
	elif chanceNumber == 3:
		chanceNode = $bg/Chances_3
	elif chanceNumber == 4:
		chanceNode = $bg/Chances_4
	elif chanceNumber == 5:
		chanceNode = $bg/Chances_5
	elif chanceNumber == 6:
		chanceNode = $bg/Chances_6
