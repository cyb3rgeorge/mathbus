extends Control

var intro_scene = preload("res://scenes/intro.tscn")
var settings_scene = "res://scenes/settings.tscn"
var credits_scene = "res://scenes/credits.tscn"


func _ready() -> void:
	$AudioStreamPlayer2D.volume_linear = Global.sound_volume / 100.0
	$AnimationPlayer.play("bg_moving")
	
#func _process(delta: float) -> void:
	#$AudioStreamPlayer2D.volume_linear = Global.sound_volume / 100.0

func _on_animation_finished(anim_name: StringName) -> void:
	$AnimationPlayer.play("bg_moving")

func _on_play_pressed() -> void:
	$Transition.show()
	$AnimationPlayer.play("transition")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_packed(intro_scene)

func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file(settings_scene)
	#get_tree().change_scene_to_packed(preload("res://scenes/settings.tscn"))

func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file(credits_scene)
