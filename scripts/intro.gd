extends Control

signal next_line_pressed
signal button_pressed

var tween: Tween
var latest_char: int
var player_name: String
var game_scene = preload("res://scenes/main.tscn")

func _ready() -> void:
	$AudioStreamPlayer2D.volume_linear = Global.sound_volume / 100.0
	$TypeSound.volume_linear = Global.sound_volume / 100.0
	$AnimationPlayer.play("transition")
	await $AnimationPlayer.animation_finished
	$Transition.hide()
	await show_text($Dialogue, "What's your name?", 10.0)
	await get_tree().create_timer(0.7).timeout
	$VBoxContainer.show()
	$VBoxContainer/Input.grab_focus()
	get_node("AnimationPlayer").play("Button_show")
	await button_pressed
	get_node("AnimationPlayer").play("Button_hide")
	await get_node("AnimationPlayer").animation_finished
	$VBoxContainer/Button.hide()
	Global.player_name = $VBoxContainer/Input.text
	await show_text($Dialogue, """Oh well, another Monday...""", 12.0)
	await get_tree().create_timer(2.0).timeout
	await show_text($Dialogue, """Wait... do I have math homework??""", 12.0)
	await get_tree().create_timer(2.0).timeout
	await show_text($Dialogue, """OH NO! I DO!!""", 12.0)
	await get_tree().create_timer(2.0).timeout
	await show_text($Dialogue, """Guess that I'll have to do it on the way there...""", 12.0)
	await get_tree().create_timer(2.0).timeout
	await show_text($Dialogue, """...on the BUS??!!?""", 12.0)
	await get_tree().create_timer(2.0).timeout
	await show_text($Dialogue, """even worse. . . i have to do it on the BUS""", 12.0)
	await get_tree().create_timer(2.0).timeout
	$Transition.show()
	$AnimationPlayer.play("transition_out")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_packed(game_scene)
	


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
