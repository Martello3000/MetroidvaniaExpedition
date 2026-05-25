extends MetSysGame


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_player($Player)
	
	MetSys.reset_state()
	
	MetSys.set_save_data()
	
	room_loaded.connect(initialize_room, CONNECT_DEFERRED)
	
	load_room("uid://cppy2dkocx406")
	
	player.global_position = Vector2(270,715)
	
	add_module("RoomTransitions.gd")



func initialize_room():
	MetSys.get_current_room_instance().adjust_camera_limits($Player/Camera2D)
	
	if MetSys.last_player_position.x == Vector2i.MAX.x:
		MetSys.set_player_position(player.position)
	
	player.on_enter()
	
