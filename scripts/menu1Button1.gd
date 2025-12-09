extends Container

@onready var theButton = $VBoxContainer/Button
@onready var menu1 = $".."
@onready var gameSession = preload("res://scenes/GameMaster.tscn")

var currentGameSession

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_button_up() -> void:
	currentGameSession = gameSession.instantiate()
	menu1.add_child(currentGameSession)
	queue_free()
	pass # Replace with function body.
