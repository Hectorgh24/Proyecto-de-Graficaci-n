extends Control

var SoundBackground = preload("res://Music/Free Horror Ambiance  Ominous Background Music.mp3")

# Se llama cuando el nodo entra al árbol de escenas por primera vez.
func _ready() -> void:
	GlobalAudioStreamPlayer.stream = SoundBackground
	GlobalAudioStreamPlayer.play()
	
	# IMPORTANTE: Liberamos el mouse para que puedas ver el cursor y hacer clic.
	# Si vienes de jugar y el mouse estaba atrapado, esto lo hace aparecer de nuevo.
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

# Se llama cada frame.
func _process(delta: float) -> void:
	pass

# Función conectada al botón "Start Game"
func _iniciarPartida() -> void:
	# 1. DETENEMOS LA MÚSICA
	# Al llamar a .stop(), el audio global se calla antes de entrar al juego
	GlobalAudioStreamPlayer.stop()
	# Esta función cierra el menú y carga tu nivel del enemigo inmediatamente
	get_tree().change_scene_to_file("res://EnemigoAI.tscn")

# Función conectada al botón "Exit"
func _salirPartida() -> void:
	# Cierra la aplicación completamente
	get_tree().quit()
