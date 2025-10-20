extends Node2D

@export var colors: Array[Color] = [
	Color(0.169, 0.843, 1.0, 1.0),
	Color(1.0, 0.6, 0.2),
	Color(0.05, 0.05, 0.2),
]

@export var day_length_seconds: float = 21600.0
@onready var rect := $ColorRect

signal color_changed(new_color: Color, new_index: int)

var current_color: Color
var next_color: Color
var current_display_color: Color

var time_of_day: float = 0.0
var _last_index: int = -1  # 上一次颜色索引，用于检测切换

func _process(_delta):
	time_of_day = fposmod(time_of_day + _delta / day_length_seconds, 1.0)
	update_color()

func set_time_ratio(ratio: float) -> void:
	time_of_day = clamp(ratio, 0.0, 1.0)
	update_color()

func update_color() -> void:
	var n = colors.size()
	var pos = time_of_day * n
	var i: int = int(floor(pos)) % n
	var next_i = (i + 1) % n
	var t = pos - floor(pos)
	t = t * t * (3 - 2 * t)  # smoothstep
	current_color = colors[i]
	next_color = colors[next_i]

	# 检测是否切换颜色
	if i != _last_index:
		_last_index = i
		emit_signal("color_changed", current_color, i)

	# 黑色处理，只改亮度
	var current_is_black = current_color.r < 0.01 and current_color.g < 0.01 and current_color.b < 0.01
	var next_is_black = next_color.r < 0.01 and next_color.g < 0.01 and next_color.b < 0.01

	if current_is_black and not next_is_black:
		rect.color = next_color * t
	elif next_is_black and not current_is_black:
		rect.color = current_color * (1.0 - t)
	elif current_is_black and next_is_black:
		rect.color = Color(0,0,0)
	else:
		rect.color = current_color.lerp(next_color, t)

	current_display_color = rect.color
