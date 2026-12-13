extends Control

signal next_line_pressed
signal button_pressed

var tween: Tween
var latest_char: int
@onready var game_scene = preload("res://scenes/main.tscn")
var score: float = float(Global.correct)/float(Global.assigned_questions)
var overall_score: float = float(Global.total_correct)/float(Global.total_assigned_questions)
var grade: String


func _ready() -> void:
	if score >= 0.90:
		grade = "A"
	elif score >= 0.80:
		grade = "B"
	elif score >= 0.70:
		grade = "C"
	elif score >= 0.60:
		grade = "D"
	else:
		grade = "F"
		
	#print(Global.sound_volume)
	$TypeSound.volume_linear = Global.sound_volume / 100.0
	$SummaryMusic.volume_linear = Global.sound_volume / 100.0
	$GoodEndingMusic.volume_linear = Global.sound_volume / 100.0
	$BadEndingMusic.volume_linear = Global.sound_volume / 100.0
	#print(Global.correct)
	#print(Global.assigned_questions)
	#print(correct_fraction)
	$Transition.show()
	$AnimationPlayer.play("transition")
	await $AnimationPlayer.animation_finished
	$Transition.hide()
	await get_tree().create_timer(0.7).timeout
	if Global.answered_questions == 0:
		await show_text($Dialogue, """Today, you didn't do any homework! You get scolded... """, 12.0)
		await get_tree().create_timer(1.0).timeout
		_homework()
	else: 
		await show_text($Dialogue, """Today, you did your math homework... """, 12.0)
		await get_tree().create_timer(1.0).timeout
		if score < 0.3:
			await show_text($Dialogue, "TERRIBLE!!! You got " + str(Global.correct) + " correct and " + str(Global.incorrect) + " incorrect!", 12.0)
			await get_tree().create_timer(1.0).timeout
			_homework()
		elif score < 0.6:
			await show_text($Dialogue, "MEDIOCRE. You got " + str(Global.correct) + " correct and " + str(Global.incorrect) + " incorrect.", 12.0)
			await get_tree().create_timer(1.0).timeout
			_homework()
		elif score < 0.8:
			await show_text($Dialogue, "GOOD. You got " + str(Global.correct) + " correct and only " + str(Global.incorrect) + " incorrect!", 12.0)
			await get_tree().create_timer(1.0).timeout
			_homework()
		elif score < 1.0:
			await show_text($Dialogue, "AWESOME! You got " + str(Global.correct) + " correct and only " + str(Global.incorrect) + " incorrect!", 12.0)
			await get_tree().create_timer(1.0).timeout
			_homework()
		else:
			await show_text($Dialogue, "WOWZERS! You have a perfect score!", 12.0)
			_homework()
	
	#print("Day ", Global.day)
	

func _homework():
	if Global.day > 5:
		if grade == "F":
			await show_text($Dialogue, """You've too much homework for the weekend to have fun...""", 12.0)
		elif Global.incorrect == 0:
			await show_text($Dialogue, """You've no homework for the weekend...""", 12.0)
			await get_tree().create_timer(1.0).timeout
			await show_text($Dialogue, """Have fun!""", 12.0)
		else: 
			await show_text($Dialogue, """You've not much homework for the weekend...""", 12.0)
			await get_tree().create_timer(1.0).timeout
			await show_text($Dialogue, """Time to pass it over to future me!""", 12.0)
			
		await get_tree().create_timer(2.0).timeout
		$Transition.show()
		$AnimationPlayer.play("transition_out")
		await $AnimationPlayer.animation_finished
		
		$SummaryMusic.stop()
		$Dialogue.hide()
		$AnimationPlayer.play("transition")
		await $AnimationPlayer.animation_finished
		$TextureRect.show()
		$SummaryTitle.show()
		$Summary.show()
		$Grade.show()
		$Transition.hide()
		if grade == "F":
			$BadEndingMusic.play()
		else:
			$GoodEndingMusic.play()
			
		#print(
			#"//////////\nWEEK END\n//////////",
			#"\nTotal Correct: ", Global.total_correct,
			#"\nTotal Incorrect: ", Global.total_incorrect,
			#"\nGrade: ", grade
		#)
		
		$Summary.text = (
			"Name: " + Global.player_name +
			"\nCorrect: " + str(Global.total_correct) +
			"\nIncorrect: " + str(Global.total_incorrect) +
			"\nGrade: "
		)
		$Grade.text = grade
	elif score != 1.0:
		await show_text($Dialogue, """CORRECTIONS +""" + str(Global.incorrect), 12.0)
		await get_tree().create_timer(2.0).timeout
		$Transition.show()
		$AnimationPlayer.play("transition_out")
		await $AnimationPlayer.animation_finished
		Global.resets()
	else:
		await get_tree().create_timer(2.0).timeout
		$Transition.show()
		$AnimationPlayer.play("transition_out")
		await $AnimationPlayer.animation_finished
		Global.resets()
		
	
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		next_line_pressed.emit()
	
func show_text(label: Label ,next_line: String, chars_per_sec: float) -> void:
	label.text = next_line
	label.visible_characters = 0.0
	latest_char = 0
	
	if tween and tween.is_valid():
		tween.kill()
	
	var total_chars = label.text.length()
	if total_chars == 0 or chars_per_sec <= 0.0:
		label.visible_characters = -1
		return
	
	var duration = total_chars / chars_per_sec
	
	tween = create_tween()
	tween.tween_method(_on_type_step.bind(label), 0, total_chars, duration)
	await tween.finished

func _on_type_step(current_char:int, label: Label) ->void:
	label.visible_characters = current_char
	
	if current_char > latest_char:
		latest_char = current_char
		var char_just_typed: String = label.text[current_char-1]
		if char_just_typed != " ":
			$TypeSound.pitch_scale = randf_range(0.70,0.9)
			$TypeSound.play(0.02)

func _on_button_pressed() -> void:
	button_pressed.emit()
