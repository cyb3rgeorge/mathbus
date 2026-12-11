extends Control

var intro_scene = preload("res://scenes/intro.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("bg_moving")

func _on_animation_finished(anim_name: StringName) -> void:
	$AnimationPlayer.play("bg_moving")

func _on_play_pressed() -> void:
	$Transition.show()
	$AnimationPlayer.play("transition")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_packed(intro_scene)
