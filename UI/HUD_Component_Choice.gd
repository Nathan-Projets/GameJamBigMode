extends Control

signal choice(Choice)

var consequence_component: PackedScene = preload("res://UI/hud_component_consequence.tscn")

@export var choice_number: int = 1
@export var description: String
@export var choice_resource: Choice

@onready var title_label = $AnimatedSprite2D/MarginContainer/AnswerContainer/TitleLabel
@onready var answer_label = $AnimatedSprite2D/MarginContainer/AnswerContainer/AnswerLabel
@onready var button = $Button
@onready var title_no_consequence_label = $AnimatedSprite2D/MarginContainer/AnswerContainer/TitleNoConsequenceLabel
@onready var title_consequence_label = $AnimatedSprite2D/MarginContainer/AnswerContainer/TitleConsequenceLabel
@onready var consequences_labels = $"AnimatedSprite2D/MarginContainer/AnswerContainer/ConsequencesLabels"

@onready var animated_sprite_2d = $AnimatedSprite2D

var tween: Tween

func _ready():
	init_labels()
	init_consequences()

func _input(_event):
	# Mouse in viewport coordinates.
	pass

func _on_button_pressed():
	button.disabled = true
	show_consequences()

func init_consequences():
	for consequence in choice_resource.consequences:
		var child = consequence_component.instantiate()
		child.consequence_texture = consequence.indicator.icon
		child.consequence = consequence
		consequences_labels.add_child(child)
	hide_consequences()

func init_labels():
	title_label.text = str("Answer ", choice_number)
	answer_label.text = description

func is_inside_panel(pos: Vector2) -> bool:
	if pos.x >= 0 and pos.x <= $AnimatedSprite2D/MarginContainer.size.x:
		if pos.y >= 0 and pos.y <= $AnimatedSprite2D/MarginContainer.size.y:
			return true
	return false

func hide_consequences():
	title_no_consequence_label.hide()
	title_consequence_label.hide()
	consequences_labels.hide()

func show_consequences():
	if animated_sprite_2d.frame == 0:
		animated_sprite_2d.play("default")
		tween = create_tween()
		tween.parallel().tween_property(animated_sprite_2d, "speed_scale", 2.0, 1.0).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(self, "size:y", 330, 0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)		
		await animated_sprite_2d.animation_finished
		if consequences_labels.get_child_count() > 0:
			title_consequence_label.show()
			consequences_labels.show()
		else:
			title_no_consequence_label.show()
		await get_tree().create_timer(0.7).timeout
		emit_signal("choice", choice_resource)
