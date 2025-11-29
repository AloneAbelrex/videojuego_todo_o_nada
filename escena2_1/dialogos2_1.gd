extends Node

var velocidad = 10
var arturo = "Arturo"
var kevin = "Kevin"
var daniel = "Daniel"
var narrador = "Narrador"

var dialogo = [
	narrador,
	"Kevin se quedó de pie, observando cómo giraban las luces y sonaban las campanas. La tentación punzaba, pero sus manos permanecieron vacías. Un silencio interno le devolvía una calma desconocida, más valiosa que cualquier ganancia pasajera.",
	arturo,
	"Vamos, solo una ficha. No tienes que apostar mucho.",
	kevin,
	"Hoy no. Esta vez no.",
	daniel,
	"Sabía que lo harías. Algunas victorias no se ganan con fichas.",

]

var numero_dialogo := 1
var caja_nombre := -2
var velocidad_texto := 0.01
var fin := false
var forgot := false

func _ready():
	$textos2_1.percent_visible = 1
	$textos2_1.bbcode_text = "..."

	get_parent().get_node("nombre2_1/caja_nombres2_1").bbcode_text = dialogo[0]
	get_parent().get_parent().get_node("personajes2_1/personaje2_1").narrador2_1()


func _process(_delta):
	_animo()
	if not forgot:
		if Input.is_action_just_pressed("ui_accept"):
			_cuadro_dialogo()
			_dialogos()
			forgot = true


func _cuadro_dialogo():
	if numero_dialogo < dialogo.size():
		fin = false

		$textos2_1.bbcode_text = dialogo[numero_dialogo]
		$textos2_1.percent_visible = 0

		var duracion = velocidad_texto * dialogo[numero_dialogo].length()

		$Tween2_1.interpolate_property(
			$textos2_1,
			"percent_visible",
			0,
			1,
			duracion,
			Tween.TRANS_LINEAR,
			Tween.EASE_IN_OUT
		)

		$Tween2_1.start()
	else:
		# aquí cambias a la escena que siga después de esta ruta 2_1
		var _err = get_tree().change_scene("res://escena_siguiente_2_1.tscn")
		return

	numero_dialogo += 2
	caja_nombre += 2


func _animo():
	var estado = get_parent().get_parent().get_node("personajes2_1/personaje2_1")

	if numero_dialogo == 3:
		estado.narrador2_1()
	elif numero_dialogo == 5:
		estado.arturo2_1()
	elif numero_dialogo == 7:
		estado.kevin2_1()
	elif numero_dialogo == 9:
		estado.daniel2_1()



func _on_Tween2_1_tween_completed(_object, _key):
	fin = true
	forgot = false


func _dialogos():
	# Evitar índices fuera de rango
	if caja_nombre >= 0 and caja_nombre < dialogo.size():
		get_parent().get_node("nombre2_1/caja_nombres2_1").bbcode_text = dialogo[caja_nombre]
