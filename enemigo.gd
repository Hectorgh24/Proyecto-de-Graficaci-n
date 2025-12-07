extends CharacterBody3D

# --- CONFIGURACIÓN DE MOVIMIENTO ---
const SPEED = 8.0
const ACCEL = 10.0

# --- REFERENCIAS A NODOS ---
@onready var navAgent = $NavigationAgent3D
# Busca al nodo Player que es "hermano" de este nodo en la escena
@onready var target_node = $"../Player" 

# Referencia al detector de daño (El nodo Area3D que agregaste)
@onready var area_ataque = $Area3D 

func _ready():
	# CONEXIÓN AUTOMÁTICA DE LA SEÑAL
	# Esto conecta el "choque" del Area3D con la función de abajo sin que tengas 
	# que hacerlo manualmente en el editor.
	if area_ataque:
		area_ataque.body_entered.connect(_on_body_entered)
	else:
		print("ERROR: No encuentro el nodo 'Area3D' dentro del Enemigo.")

func _physics_process(delta: float) -> void:
	# 1. Gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta

	# 2. Navegación hacia el jugador
	if target_node:
		navAgent.target_position = target_node.global_position
	
	# 3. Si no hay ruta, no mover
	if navAgent.is_navigation_finished():
		return

	# 4. Cálculo de movimiento
	var current_agent_position = global_position
	var next_path_position = navAgent.get_next_path_position()
	var new_velocity = (next_path_position - current_agent_position).normalized() * SPEED
	
	# 5. Aplicar movimiento
	velocity = velocity.move_toward(new_velocity, ACCEL * delta)
	move_and_slide()

# --- LÓGICA DE ATAQUE (NUEVO) ---
# Esta función se activa sola cuando el Area3D toca algo
func _on_body_entered(body: Node3D) -> void:
	# Verificamos si lo que tocamos es el Jugador
	if body.name == "Player":
		print("¡Lusio te atrapó!")
		
		# Detenemos al enemigo para que no empuje al jugador mientras carga la escena
		set_physics_process(false)
		
		# Llamamos a la función de perder en el script del Player
		if body.has_method("game_over_lose"):
			body.game_over_lose()
