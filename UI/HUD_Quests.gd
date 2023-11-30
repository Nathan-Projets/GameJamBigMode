extends CanvasLayer

signal choice_decided(String)

var choice_component = preload("res://UI/HUD_Component_Choice.tscn")

@onready var h_box_container = $HBoxContainer
@onready var description_label = $VBoxContainer/DescriptionLabel

func _ready():
	pass

func clear():
	for child in h_box_container.get_children():
		child.queue_free()

func add_choice(choice: Choice):
	var choiceHUD = choice_component.instantiate()
	choiceHUD.description = choice.description
	choiceHUD.choice_resource = choice
	choiceHUD.choice.connect(_on_choice_clicked)
	h_box_container.add_child(choiceHUD)

func add_quest(quest: Quest):
	clear()
	description_label.text = quest.description
	for choice in quest.choices:
		add_choice(choice)

func _on_choice_clicked(choice: Choice):
	emit_signal("choice_decided", choice)
