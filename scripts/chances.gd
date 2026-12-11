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

var chances = [$Chances_1, $Chances_2, $Chances_3, $Chances_4, $Chances_5, $Chances_6, $Chances_7, $Chances_8, $Chances_9]

func _ready() -> void:
	$Chances_1.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_1.scale=Vector2(1,1)
	$Chances_2.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_2.scale=Vector2(1,1)
	$Chances_3.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_3.scale=Vector2(1,1)
	$Chances_4.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_4.scale=Vector2(1,1)
	$Chances_5.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_5.scale=Vector2(1,1)
	$Chances_6.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_6.scale=Vector2(1,1)
	$Chances_7.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_7.scale=Vector2(1,1)
	$Chances_8.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_8.scale=Vector2(1,1)
	$Chances_9.scale=Vector2(1.2,1.2)
	await get_tree().create_timer(0.2).timeout
	$Chances_9.scale=Vector2(1,1)
	

func _on_chances_1_mouse_entered() -> void:
	pass # Replace with function body.
