extends State

@export var ropePreview: Line2D
@export var rope: Line2D
@export var hook: Sprite2D
@export var hookCollision: CollisionShape2D
var HOOKSPEED = 350

func Enter():
	GlobalVariables.can_move = false
	
	#Ajusta visibilidades
	rope.visible = true
	hook.visible = true
	hookCollision.disabled = false
	hook.rotation = ropePreview.rotation

func Update(_delta:float):
	hookLaunch(_delta)
	#Solta o gancho caso distancia andada sem colidir seja maior do que 100
	if rope.get_point_position(1).distance_to(rope.get_point_position(0)) >= 100:
		GrappleFail()

func Exit():
	hookCollision.set_deferred("disabled", true)

func hookLaunch(_delta):
	#move o gancho e prende a linha ao gancho / eu perdi uma hora inteira pesquisando isso só pra escrever quatro linhas
	if rope.get_point_position(1).distance_to(rope.get_point_position(0)) <= 100:
		var direction = Vector2.RIGHT.rotated(ropePreview.rotation)
		rope.set_point_position(1,hook.position)
		hook.position += direction * HOOKSPEED * _delta


func OnBodyEntered(body: Node2D) -> void:
	if body.is_in_group("SurfaceGrappable"):
		state_transition.emit(self, "DirectionalPulling")
		
	#cancela o gancho caso superfície seja invalida
	#colocar sound effect de gancho refletindo a superficie
	if !body.is_in_group("SurfaceGrappable") and body.name != "Player":
		GrappleFail()

func GrappleFail():
	hook.visible = false
	GlobalVariables.can_move = true
	
	#reseta posição do gancho e corda
	rope.set_point_position(1,rope.get_point_position(0))
	hook.position = Vector2(0,0)
	state_transition.emit(self, "Fall")
