extends Control

var menu_scene = preload("res://scenes/menu.tscn")

func _ready() -> void:
	$AudioStreamPlayer2D.volume_linear = Global.sound_volume / 100.0
	#$AnimationPlayer.play("transition")
	#await $AnimationPlayer.animation_finished
	#$Transition.hide()

func _on_back_pressed() -> void:
	#$Transition.show()
	#$AnimationPlayer.play("transition")
	#await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_packed(menu_scene)
