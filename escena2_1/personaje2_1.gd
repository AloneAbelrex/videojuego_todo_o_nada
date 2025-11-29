extends Node2D

func arturo2_1(): 
	$arturo2_1.visible = true
	$kevin2_1.visible = false
	$daniel2_1.visible = false

func kevin2_1(): 
	$arturo2_1.visible = false 
	$kevin2_1.visible = true
	$daniel2_1.visible = false

func daniel2_1(): 
	$arturo2_1.visible = false 
	$kevin2_1.visible = false
	$daniel2_1.visible = true

func narrador2_1(): 
	$arturo2_1.visible = false 
	$kevin2_1.visible = false
	$daniel2_1.visible = false



