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

func _ready() -> void:
	for x in $bg.get_children():
		print(x)
		x.scale=Vector2(1.2,1.2)
		await get_tree().create_timer(0.2).timeout
		x.scale=Vector2(1,1)
	

func _on_chances_1_mouse_entered() -> void:
	pass # Replace with function body.
