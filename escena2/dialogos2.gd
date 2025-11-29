extends Node

var velocidad = 10
var arturo = "Arturo"
var kevin = "Kevin"
var daniel = "Daniel"
var narrador = "Narrador"

# En esta escena 2 solo hay una línea antes de la decisión
var dialogo = [
	arturo,
	"Mira esto, Kevin. Una apuesta pequeña y listo. ¿Qué es lo peor que puede pasar?"
]

var numero_dialogo := 1
var caja_nombre := -2
var velocidad_texto := 0.01
var fin := false
var forgot := false
var en_eleccion := false   # bloquea ui_accept cuando se muestran las opciones

func _ready():
	$textos2.percent_visible = 1
	$textos2.bbcode_text = "..."

	# Nombre del que habla al inicio (Arturo)
	get_parent().get_node("nombre2/caja_nombres2").bbcode_text = dialogo[0]

	# Mostrar sprite de Arturo
	get_parent().get_parent().get_node("personajes2/personaje2").arturo2()

	# Ocultar las opciones al empezar
	get_parent().get_node("opciones2").visible = false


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

		$textos2.bbcode_text = dialogo[numero_dialogo]
		$textos2.percent_visible = 0

		var duracion = velocidad_texto * dialogo[numero_dialogo].length()

		$Tween2.interpolate_property(
			$textos2,
			"percent_visible",
			0,
			1,
			duracion,
			Tween.TRANS_LINEAR,
			Tween.EASE_IN_OUT
		)

		$Tween2.start()
	else:
		# Ya no hay más diálogo → mostrar opciones de "jugar / no jugar"
		_mostrar_opciones()
		en_eleccion = true
		return

	numero_dialogo += 2
	caja_nombre += 2


func _animo():
	# En esta escena siempre es Arturo el que está en pantalla
	var estado = get_parent().get_parent().get_node("personajes2/personaje2")
	estado.arturo2()


func _on_Tween2_tween_completed(_object, _key):
	fin = true
	forgot = false


func _dialogos():
	if caja_nombre >= 0 and caja_nombre < dialogo.size():
		get_parent().get_node("nombre2/caja_nombres2").bbcode_text = dialogo[caja_nombre]


func _mostrar_opciones():
	var opciones = get_parent().get_node("opciones2")
	opciones.visible = true

func _on_boton_jugar2_pressed():
	# El jugador decide JUGAR UN POCO
	# Cambia esta ruta por la escena donde Kevin sí juega
	var _err = get_tree().change_scene("res://escena3/escena3.tscn")


func _on_boton_no_jugar2_pressed():
	# El jugador decide NO JUGAR
	# Cambia esta ruta por la escena donde Kevin NO juega
	var _err = get_tree().change_scene("res://escena2_1/escena2_1.tscn")


func _on_Tween2_1_tween_completed(object, key):
	pass # Replace with function body.
