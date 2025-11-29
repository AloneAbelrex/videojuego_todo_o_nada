extends Node

var dinero := 1500

func ganar(cantidad: int):
	dinero += cantidad

func perder(cantidad: int):
	dinero = max(0, dinero - cantidad)
