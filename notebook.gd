extends Area3D

func _on_body_entered(body: Node3D) -> void:
	# Verificamos si lo que entró se llama "Player"
	if body.name == "Player":
		print("¡Toqué al jugador!") # Esto saldrá en la consola si funciona
		
		# Verificamos si el player tiene la función de recolectar
		if body.has_method("collect_notebook"):
			body.collect_notebook()
			queue_free() # Desaparecer el cuaderno
