extends Control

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

var normal = preload("res://resources/normal.tres")
var get_choose = preload("res://resources/get_choose.tres")
var numberGenerator = RandomNumberGenerator.new()
var chanceNumber = numberGenerator.randi_range(1, 9)
var chanceNode

func _ready() -> void:
	number()
	print("Chance Node: " + str(chanceNode))
	for i in range (2):
		for x in $bg.get_children():
			print(x)
			x.scale=Vector2(1.2,1.2)
			x.add_theme_stylebox_override("normal", get_choose)
			await get_tree().create_timer(0.2).timeout
			x.scale=Vector2(1,1)
			x.add_theme_stylebox_override("normal", normal)
	for x in $bg.get_children():
		print(x)
		x.scale=Vector2(1.2,1.2)
		x.add_theme_stylebox_override("normal", get_choose)
		await get_tree().create_timer(0.2).timeout
		if x == chanceNode:
			break
		x.scale=Vector2(1,1)
		x.add_theme_stylebox_override("normal", normal)
	
	
func number():
	if chanceNumber == 1:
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
	elif chanceNumber == 7:
		chanceNode = $bg/Chances_7
	elif chanceNumber == 8:
		chanceNode = $bg/Chances_8
	elif chanceNumber == 9:
		chanceNode = $bg/Chances_9
		
