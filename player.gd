extends CharacterBody3D

# --- PROPIEDADES DE MOVIMIENTO ---
const WALK_SPEED = 5.0      # Velocidad normal
const RUN_SPEED = 10.0      # Velocidad al correr (Shift)
const JUMP_VELOCITY = 4.5
const SENSITIVITY = 0.003

# --- PROPIEDADES DE JUEGO (NUEVO) ---
var notebooks_collected : int = 0
const TOTAL_NOTEBOOKS : int = 3

# Referencia a la cámara
@onready var camera_pivot: Camera3D = $Camera3D 
var current_rotation_x: float = 0.0

# --- FUNCIÓN READY ---
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	print("Juego iniciado. Notebooks: 0/" + str(TOTAL_NOTEBOOKS))

# --- PROCESO FÍSICO ---
func _physics_process(delta: float) -> void:
	# 1. Gravedad
	if not is_on_floor():
		velocity.y -= 9.8 * delta 
	
	# 2. Salto
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# 3. Movimiento
	var input_dir := Input.get_vector("left", "right", "up", "down")
	# (Opcional: Comenta el print si te llena mucho la consola)
	# print("Input Vector: ", input_dir, " | Velocity: ", velocity)
	
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	# --- LÓGICA DE CORRER ---
	var current_speed = WALK_SPEED
	if Input.is_action_pressed("run"):
		current_speed = RUN_SPEED
	
	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)

	move_and_slide()

# --- INPUTS (MOUSE Y SALIR) ---
func _unhandled_input(event: InputEvent) -> void:
	# Mouse Look
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		handle_mouse_look(event)

	# Tecla ESC (ui_cancel)
	if event.is_action_pressed("ui_cancel"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			get_tree().quit()

# --- LÓGICA DE CÁMARA ---
func handle_mouse_look(event: InputEventMouseMotion) -> void:
	rotate_y(-event.relative.x * SENSITIVITY)
	current_rotation_x -= event.relative.y * SENSITIVITY
	current_rotation_x = clamp(current_rotation_x, deg_to_rad(-89), deg_to_rad(89))
	camera_pivot.rotation.x = current_rotation_x

# --- LÓGICA DE RECOLECCIÓN (ESTO ES LO IMPORTANTE) ---
# Esta función será llamada por el Script del Notebook
func collect_notebook():
	notebooks_collected += 1
	print("¡Notebook recogido! Llevas: ", notebooks_collected, " de ", TOTAL_NOTEBOOKS)
	
	# Verificamos si ya ganaste
	if notebooks_collected >= TOTAL_NOTEBOOKS:
		ganar_partida()

func ganar_partida():
	print("¡GANASTE!")
	# 1. Liberamos el mouse para que puedas usar la interfaz de victoria
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	# 2. Cambiamos a la escena de victoria
	# IMPORTANTE: Asegúrate de que el nombre del archivo sea EXACTAMENTE este.
	# Si tu archivo se llama "Congratulations.tscn" (con mayúscula), cámbialo aquí.
	get_tree().change_scene_to_file("res://congratulations.tscn")


func _on_notebook_body_entered(body: Node3D) -> void:
	pass # Replace with function body.
# --- AGREGAR AL FINAL DEL SCRIPT DEL PLAYER ---

func game_over_lose():
	print("¡Te atraparon!")
	# 1. Liberar mouse
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	# 2. Ir a la pantalla de derrota
	get_tree().change_scene_to_file("res://lose.tscn")
