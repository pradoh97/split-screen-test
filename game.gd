extends Node

@onready var players = {
	"1":{
		"viewport": $HBoxContainer/SubViewportContainer/SubViewport,
		"camera": $HBoxContainer/SubViewportContainer/SubViewport/Camera2D,
		"player": $HBoxContainer/SubViewportContainer/SubViewport/Level/Player1
	},
	"2":{
		"viewport": $HBoxContainer/SubViewportContainer2/SubViewport,
		"camera": $HBoxContainer/SubViewportContainer2/SubViewport/Camera2D,
		"player": $HBoxContainer/SubViewportContainer/SubViewport/Level/Player2
	}
}

func _ready():
	$HBoxContainer/SubViewportContainer2/SubViewport.world_2d = $HBoxContainer/SubViewportContainer/SubViewport.world_2d
	for node in players.values():
		var remote_transform := RemoteTransform2D.new()
		remote_transform.remote_path = node.camera.get_path()
		node.player.add_child(remote_transform)
