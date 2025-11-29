extends Node2D

func arturo3(): 
	$arturo3.visible = true
	$kevin3.visible = false
	$daniel3.visible = false

func kevin3(): 
	$arturo3.visible = false 
	$kevin3.visible = true
	$daniel3.visible = false

func daniel3(): 
	$arturo3.visible = false 
	$kevin3.visible = false
	$daniel3.visible = true

func narrador3(): 
	$arturo3.visible = false 
	$kevin3.visible = false
	$daniel3.visible = false



func _on_Tween3_tween_completed(object, key):
	pass # Replace with function body.
