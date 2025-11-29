extends Node2D

func arturo(): 
	$arturo.visible = true
	$kevin.visible = false
	$daniel.visible = false

func kevin(): 
	$arturo.visible = false 
	$kevin.visible = true
	$daniel.visible = false

func daniel(): 
	$arturo.visible = false 
	$kevin.visible = false
	$daniel.visible = true

func narrador(): 
	$arturo.visible = false 
	$kevin.visible = false
	$daniel.visible = false

