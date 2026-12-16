extends Node2D

signal scored
#tells main scene that flapboy made it through the gap


func _on_scorezone_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		scored.emit()
