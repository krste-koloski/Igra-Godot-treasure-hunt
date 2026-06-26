extends Area3D

@export var treasure_scene: PackedScene
@export var spawn_area_min: Vector3 = Vector3(-5, 0, -5)
@export var spawn_area_max: Vector3 = Vector3(5, 0, 5)
@export var treasure_count: int = 5

func _ready():
	spawn_treasures()

func spawn_treasures():
	for i in range(treasure_count):
		if treasure_scene:
			var treasure = treasure_scene.instantiate()
			var random_position = Vector3(
				randf_range(spawn_area_min.x, spawn_area_max.x),
				randf_range(spawn_area_min.y, spawn_area_max.y),
				randf_range(spawn_area_min.z, spawn_area_max.z)
			)
			treasure.position = random_position
			add_child(treasure)
			#print("Spawned treasure at: ", random_position)
		#else:
			#print("Treasure scene not assigned!")
