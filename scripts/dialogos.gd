extends Node

var velocidad = 10
var arturo = "Arturo"
var kevin = "Kevin"
var daniel = "Daniel"
var narrador = "Narrador"

var dialogo = [
	narrador,
	"El casino se alzaba frente a el como un corazon que late con promesas y peligros. Cada luz brillaba como un secreto esperando ser descubierto, cada sonido como un llamado a la emocion instantanea.",
	arturo,
	"Vamos, Kevin… una noche para recordar. La suerte nos sonrie.",
	kevin,
	"Si… solo vamos a mirar un poco. Nada mas",
	daniel,
	"Recuerda lo que hablamos… no dejes que la emocion decida por ti.",
	narrador,
	"Cada paso hacia la entrada era un riesgo, un juego silencioso entre la tentación y la prudencia."
]

var numero_dialogo := 1
var caja_nombre := -2
var velocidad_texto := 0.01
var fin := false
var forgot := false

func _ready():
   	$textos.percent_visible = 1
	$textos.bbcode_text = "..."

	get_parent().get_node("nombre/caja_nombres").bbcode_text = dialogo[0]
	get_parent().get_parent().get_node("personajes/personaje").narrador()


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

		$textos.bbcode_text = dialogo[numero_dialogo]
		$textos.percent_visible = 0

		var duracion = velocidad_texto * dialogo[numero_dialogo].length()

		$Tween.interpolate_property(
			$textos,
			"percent_visible",
			0,
			1,
			duracion,
			Tween.TRANS_LINEAR,
			Tween.EASE_IN_OUT
		)

		$Tween.start()
	else:

		get_tree().change_scene("res://escena2/escena2.tscn")
		return

	numero_dialogo += 2
	caja_nombre += 2




func _animo():
	var estado = get_parent().get_parent().get_node("personajes/personaje")

	if numero_dialogo == 3:
		estado.narrador()
	elif numero_dialogo == 5:
		estado.arturo()
	elif numero_dialogo == 7:
		estado.kevin()
	elif numero_dialogo == 9:
		estado.daniel()
	elif numero_dialogo == 11:
		estado.narrador()


func _on_Tween_tween_completed(_object, _key):
	fin = true
	forgot = false


func _dialogos():
	# Evitar índices fuera de rango
	if caja_nombre >= 0 and caja_nombre < dialogo.size():
		get_parent().get_node("nombre/caja_nombres").bbcode_text = dialogo[caja_nombre]
