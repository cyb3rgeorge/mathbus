extends Control

signal next_line_pressed
signal button_pressed

var tween: Tween
var latest_char: int
var game_scene = preload("res://main.tscn")
var correct_percent = round(Global.correct/Global.assigned_questions * 100)

func _ready() -> void:
	$AnimationPlayer.play("transition")
	await $AnimationPlayer.animation_finished
	$Transition.hide()
	await get_tree().create_timer(0.7).timeout
	if Global.answered_questions == 0:
		await show_text($Dialogue, """Today, you didn't do any homework! You get scolded... """, 12.0)
		await show_text($Dialogue, """TMR HOMEWORK +10""", 12.0)
	else: 
		await show_text($Dialogue, """Today, you did your math homework... """, 12.0)
		await get_tree().create_timer(1.0).timeout
		if correct_percent <= 35:
			await show_text($Dialogue, "VERY BAD!!! You have " + str(Global.correct) + " correct and " + str(Global.incorrect) + " incorrect!", 12.0)
			await show_text($Dialogue, """TMR HOMEWORK +8""", 12.0)
		elif correct_percent <= 60:
			await show_text($Dialogue, "OKAY. You have " + str(Global.correct) + " correct and " + str(Global.incorrect) + " incorrect.", 12.0)
			await show_text($Dialogue, """TMR HOMEWORK +5""", 12.0)
		elif correct_percent <= 85:
			await show_text($Dialogue, "GOOD. You have " + str(Global.correct) + " correct and " + str(Global.incorrect) + " incorrect only!", 12.0)
			await show_text($Dialogue, """TMR HOMEWORK +3""", 12.0)
		else:
			await show_text($Dialogue, "AWESOME! You have " + str(Global.correct) + " correct and " + str(Global.incorrect) + " incorrect!", 12.0)
	
	await get_tree().create_timer(2.0).timeout
	$Transition.show()
	$AnimationPlayer.play("transition_out")
	await $AnimationPlayer.animation_finished
	#get_tree().change_scene_to_packed(game_scene)
	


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
