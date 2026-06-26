extends Area3D

var treasure_collected: bool = false

#func _ready():
	#print("Game started. Treasure is waiting to be collected.")

func _on_body_entered(body):
	if body.name == "Player" and not treasure_collected:
		collect_treasure()

func collect_treasure():
	treasure_collected = true
	#print("Treasure accepted!")
	#on_treasure_accepted()

#func on_treasure_accepted():
	# Custom logic when treasure is accepted
	#print("Performing actions after treasure acceptance...")


func _on_area_entered(area: Area3D) -> void:
	queue_free() # Replace with function body.
