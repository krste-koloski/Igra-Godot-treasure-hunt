extends Control

@onready var label=$Tajmer_label
@onready var timer=$Timer
 
func ready():
	timer.start()
	
	
	
func time_left_to_live():
	var time_left=timer.time_left
	return time_left 
		

func process(delta):
	label.text= "%02d" % time_left_to_live()		
	
	


func _on_timer_timeout() -> void:
	$Obidete_se_povtorno_label.visible=true
	pass # Replace with function body.
