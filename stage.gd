extends Node2D

@onready var firework = preload("res://firework.tscn")
@onready var mujineki = preload("res://mujineki.tscn")
@onready var meru = preload("res://meru.tscn")
@onready var canvas_layer = $SubViewportContainer/CanvasLayer/Node
@onready var day_night = $SubViewportContainer/CanvasLayer/DayNightCycleBg

func _ready() -> void:
	day_night.connect("color_changed", Callable(self, "_on_color_changed"))

func _on_color_changed(new_color: Color, new_index: int):
	for child in canvas_layer.get_children():
		child.queue_free()
	if new_index == 0:
		_on_meru_start()
		#_on_mujineki_start()
	elif new_index == 2:
		_on_meru_start()
	
func _on_mujineki_start():
	var mujineki_instance: Node2D = mujineki.instantiate()
	canvas_layer.add_child(mujineki_instance)

func _on_meru_start():
	var meru_instance: Node3D = meru.instantiate()
	canvas_layer.add_child(meru_instance)

func _input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	var mouseEvent: InputEventMouseButton = event
	if mouseEvent.button_index != MOUSE_BUTTON_LEFT:
		return
	if not mouseEvent.is_pressed():
		return
		
	var firework_instance: Node2D = firework.instantiate()
	firework_instance.position = mouseEvent.position
	canvas_layer.add_child(firework_instance)
	firework_instance.emit()
	
