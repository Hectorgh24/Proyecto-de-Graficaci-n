extends SpotLight3D

# --- CONFIGURACIÓN ---
var max_energy: float = 20.0 
var max_range: float = 30.0 

var esta_encendida: bool = false

const SONIDO_CLICK = preload("res://Sounds/Flashlight Off Sound FX _ Turning Off The Flashlight Sound Effects.mp3")

@onready var audio_player: AudioStreamPlayer3D = $sound_click

func _ready() -> void:
	light_energy = 0.0
	spot_range = max_range
	
	if audio_player:
		audio_player.stream = SONIDO_CLICK
		# Aumentamos la polifonía para que se puedan escuchar clics rápidos superpuestos
		audio_player.max_polyphony = 3 
	else:
		print("ERROR CRÍTICO: No encuentro el nodo $sound_click")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("flashlight"):
		
		# 1. Alternar estado
		esta_encendida = not esta_encendida
		
		# 2. Reproducir sonido (MEJORADO)
		if audio_player:
			# Pequeña variación de tono para que suene natural al dar muchos clics
			audio_player.pitch_scale = randf_range(0.95, 1.05)
			# Forzamos que el sonido empiece desde el segundo 0.0
			audio_player.play(0.0)
		
		# 3. Aplicar luz
		if esta_encendida:
			light_energy = max_energy
		else:
			light_energy = 0.0
