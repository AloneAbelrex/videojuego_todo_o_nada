extends Node2D

func arturo2(): 
	$arturo2.visible = true
	$kevin2.visible = false
	$daniel2.visible = false

func kevin2(): 
	$arturo2.visible = false 
	$kevin2.visible = true
	$daniel2.visible = false

func daniel2(): 
	$arturo2.visible = false 
	$kevin2.visible = false
	$daniel2.visible = true

func narrador2(): 
	$arturo2.visible = false 
	$kevin2.visible = false
	$daniel2.visible = false



func _on_Tween2_tween_completed(object, key):
	pass # Replace with function body.
