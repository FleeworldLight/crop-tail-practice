class_name HurtComponent
extends Area2D

@export var tool : DateType.Tools = DateType.Tools.None

signal hurt

func _on_area_entered(area: Area2D) -> void:
	var hit_component = area as HitComponet
	
	if tool == hit_component.current_tools:
		hurt.emit(hit_component.hit_damge)
