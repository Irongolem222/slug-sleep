extends Node2D

var score: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_level()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _setup_level() -> void:
	
	#connect shards 
	var shards = $levelroot.get_node_or_null("shards")
	if shards:
		for enemy in shards.get_children():
			enemy.collected.connect(increase_score)
	
	#connect enemies
	var enemies = $levelroot.get_node_or_null("enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(on_player_died)
			

#--- signal handlers

func on_player_died(body):
	body.die()
	print("player dies")
	
#--- score

func increase_score() -> void:
	score += 1
	print(score)
	
