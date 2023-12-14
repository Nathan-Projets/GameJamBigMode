extends Control

@export var indicator: Indicator

@onready var progress_bar = $HBoxContainer/ProgressBar
@onready var label = $HBoxContainer/VBoxContainer/Label
@onready var texture_rect = $HBoxContainer/VBoxContainer/TextureRect
@onready var gpu_particles_2d = $HBoxContainer/VBoxContainer/TextureRect/GPUParticles2D

var tween : Tween

var color_red: Color = Color("D32F2F")
var color_green: Color = Color("3CD32F")
var color_grey: Color = Color("c5c4bf")

func _ready():
	gpu_particles_2d.emitting = false
	texture_rect.texture = indicator.icon
	label.text = indicator.name
	update_gauge()
	Messenger.INDICATOR_CHANGED.connect(update_gauge)
	

func update_gauge():
	if indicator.value == progress_bar.value:
		return
	
	tween = create_tween()
	tween.parallel().tween_property(progress_bar, "value", indicator.value, 0.4).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	
	var color = color_green if indicator.value > progress_bar.value else color_red
	
	var fill_progress_bar = progress_bar["theme_override_styles/fill"]
	tween.parallel().tween_property(fill_progress_bar, "bg_color", color, 0.25).set_delay(0.1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(fill_progress_bar, "bg_color", color_grey, 0.2).set_delay(0.4).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	
	if indicator.value <= 10.0:
		tween.parallel().tween_property(texture_rect.material, "shader_parameter/strengh_param", 1, 0.2)
		tween.parallel().tween_property(gpu_particles_2d, "emitting", true, 0.2).set_delay(0.2)
	else:
		tween.parallel().tween_property(texture_rect.material, "shader_parameter/strengh_param", 0, 0.2)
		gpu_particles_2d.emitting = false

