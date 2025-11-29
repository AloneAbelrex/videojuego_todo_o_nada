extends Node

var velocidad = 10
var arturo = "Arturo"
var kevin = "Kevin"
var daniel = "Daniel"
var narrador = "Narrador"

var dialogo = [
	narrador,
	"Cada paso era un recordatorio de que la emoción tiene un precio. Algunos caminos llevan a la gloria, otros a la ruina. Kevin comenzaba a aprender que la verdadera prueba no estaba en las máquinas, sino en su propia decisión de mantenerse firme.",
	arturo,
	"Vamos, arriesga un poco.",
	daniel,
	"Te recuerdo que la prudencia también tiene su recompensa.",
	narrador,
	"Salir ahora era fácil, pero la tentación aún susurraba desde dentro. Cada respiración le recordaba que no todos los juegos merecen ser jugados, y que algunas victorias se miden en tranquilidad más que en dinero."
]

var numero_dialogo := 1
var caja_nombre := -2
var velocidad_texto := 0.01
var fin := false
var forgot := false
var en_eleccion := false   # bloquea ui_accept cuando se muestran las opciones


func _ready():
	$textos3.percent_visible = 1
	$textos3.bbcode_text = "..."

	# Nombre del que habla al inicio (narrador)
	get_parent().get_node("nombre3/caja_nombres3").bbcode_text = dialogo[0]

	# Estado inicial: narrador (nadie visible)
	get_parent().get_parent().get_node("personajes3/personaje3").narrador3()

	# Ocultar las opciones al empezar
	get_parent().get_node("opciones3").visible = false


func _process(_delta):
	_animo()

	# Si ya estamos en la elección, no avanzamos con ui_accept
	if en_eleccion:
		return

	if not forgot:
		if Input.is_action_just_pressed("ui_accept"):
			_cuadro_dialogo()
			_dialogos()
			forgot = true


func _cuadro_dialogo():
	if numero_dialogo < dialogo.size():
		fin = false

		$textos3.bbcode_text = dialogo[numero_dialogo]
		$textos3.percent_visible = 0

		var duracion = velocidad_texto * dialogo[numero_dialogo].length()

		$Tween3.interpolate_property(
			$textos3,
			"percent_visible",
			0,
			1,
			duracion,
			Tween.TRANS_LINEAR,
			Tween.EASE_IN_OUT
		)

		$Tween3.start()
	else:
		# Ya no hay más diálogo → mostrar opciones
		_mostrar_opciones()
		en_eleccion = true
		return

	numero_dialogo += 2
	caja_nombre += 2


func _animo():
	var estado = get_parent().get_parent().get_node("personajes3/personaje3")

	# Cambiar quién se ve según el diálogo actual
	if numero_dialogo == 3:
		estado.narrador3()
	elif numero_dialogo == 5:
		estado.arturo3()
	elif numero_dialogo == 7:
		estado.narrador3()


func _on_Tween3_tween_completed(_object, _key):
	fin = true
	forgot = false


func _dialogos():
	if caja_nombre >= 0 and caja_nombre < dialogo.size():
		get_parent().get_node("nombre3/caja_nombres3").bbcode_text = dialogo[caja_nombre]


func _mostrar_opciones():
	var opciones = get_parent().get_node("opciones3")
	opciones.visible = true


func _on_boton_jugar3_pressed():
	# El jugador decide JUGAR UN POCO
	# Cambia esta ruta por la escena donde Kevin sí juega
	var _err = get_tree().change_scene("res://escena3_jugar/escena3_jugar.tscn")


func _on_boton_no_jugar3_pressed():
	# El jugador decide NO JUGAR
	# Cambia esta ruta por la escena alternativa
	var _err = get_tree().change_scene("res://escenafinal1/escenafinal1.tscn")
