extends Node2D

@onready var fighter_menu_choice = preload("res://scenes/ColorFighter.tscn") #to be replaced with the actual choice later
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var fighter_instance = fighter_menu_choice.instantiate()
	add_child(fighter_instance)
	fighter_instance.animations.play("idle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_fighter_health():
	return 100 #fighter_menu_choice.health
	
func set_fighter(fighter): #This should replace the code in ready.
	pass
