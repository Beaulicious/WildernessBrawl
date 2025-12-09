extends Node

const fighter1startingPosition:float = 100.0
const fighter2startingPosition:float = -100.0
@onready var genericFighter = preload("res://scenes/GenericFighter.tscn")
@onready var fightLocation = preload("res://scenes/FightScene1.tscn") #To be replaced with a playerchoice location later
var currentFightLocation

#fighter one variables
var fighter1
var fighter1selection #This will need to be set by the menu script (before free) (or extracted) 
var fighter1health:int
var fighter1position:float # I don't think I need this with position.x

#fighter two variables
var fighter2
var fighter2selection #This will need to be set by the menu script (before free) (or extracted) 
var fighter2health:int
var fighter2position:float # I don't think I need this with position.x

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#initialize fight scene
	currentFightLocation = fightLocation.instantiate()
	add_child(currentFightLocation)
	
	#initialize fighters with proper parameters
	fighter1 = genericFighter.instantiate()
	#fighter1.set_fighter(fighter1selection)   addlater
	fighter1health = fighter1.get_fighter_health()
	fighter1.position.x = fighter1startingPosition
	add_child(fighter1)
	
	fighter2 = genericFighter.instantiate()
	#fighter2.set_fighter(fighter2selection)    addlater
	fighter2health = fighter2.get_fighter_health()
	fighter2.position.x = fighter2startingPosition
	add_child(fighter2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
