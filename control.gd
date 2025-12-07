
extends Control

func _ready():
	# Mouse visible para poder dar clic en salir
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_pressed(): # Conecta la señal 'pressed' del botón aquí
	get_tree().quit()
