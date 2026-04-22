extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var anim = $AnimatedSprite2D

func _physics_process(delta):
	# 1. Aplicar Gravedad
	if not is_on_floor():
		velocity.y += gravity * delta

	# 2. Salto (Barra espaciadora)
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# 3. Dirección y Movimiento Físico
	var direction = Input.get_axis("ui_left", "ui_right")
	
	if direction != 0:
		velocity.x = direction * SPEED
		# Giramos el dibujo si va a la izquierda
		anim.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# 4. El Gestor de Animaciones (¡Aquí está la magia!)
	if not is_on_floor():
		anim.play("saltar") # Si está en el aire
	elif direction != 0:
		anim.play("correr") # Si toca el piso y te mueves
	else:
		anim.play("quieto") # Si toca el piso y sueltas el teclado

	# 5. Ejecutar el movimiento
	move_and_slide()
