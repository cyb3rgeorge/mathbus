extends Control

var menu_scene = preload("res://scenes/menu.tscn")

#func _ready() -> void:
	#$AnimationPlayer.play("transition")
	#await $AnimationPlayer.animation_finished
	#$Transition.hide()
	
func _process(delta: float) -> void:
	$AudioStreamPlayer2D.volume_linear = Global.sound_volume / 100.0
	$HBoxContainer/HSlider.value = Global.sound_volume

func _on_button_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		$HBoxContainer/HSlider.value = 0.0
		Global.sound_volume = 0.0
	else:
		$HBoxContainer/HSlider.value = 100.0
		Global.sound_volume = 100.0

func _on_h_slider_value_changed(value: float) -> void:
	if value == 0.0:
		Global.sound_volume = 0.0
		$HBoxContainer/Button.button_pressed = true
	else:
		Global.sound_volume = value
		$HBoxContainer/Button.button_pressed = false

func _on_back_pressed() -> void:
	#$Transition.show()
	#$AnimationPlayer.play("transition")
	#await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_packed(menu_scene)
