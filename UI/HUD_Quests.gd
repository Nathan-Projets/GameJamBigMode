extends CanvasLayer

signal choice_decided(String)

var choice_component = preload("res://UI/HUD_Component_Choice.tscn")

@onready var hud_component_problem = $VBoxContainer/HUD_Component_Problem
@onready var v_box_container = $VBoxContainer
@onready var h_box_container = $VBoxContainer/HBoxContainer

func _ready():
	StateGame.RESUME.connect(resume)
	StateGame.PAUSE.connect(pause)
	Messenger.EVENT_START.connect(_on_event_started)

func _on_event_started(_event: Event):
	hide()

func pause():
	hide()

func resume():
	show()

func clear():
	for child in h_box_container.get_children():
		h_box_container.remove_child(child)
		child.queue_free()

func add_choice(choice: Choice):
	var choiceHUD = choice_component.instantiate()
	choiceHUD.choice_number = h_box_container.get_child_count() + 1
	choiceHUD.description = choice.description
	choiceHUD.choice_resource = choice
	choiceHUD.choice.connect(_on_choice_clicked)
	h_box_container.add_child(choiceHUD)

func add_problem(problem: String):
	hud_component_problem.change_warning(problem)
	hud_component_problem.show()
	h_box_container.show()

func add_quest(quest: Quest):
	clear()
	add_problem(quest.description)
	for choice in quest.choices:
		add_choice(choice)

func _on_choice_clicked(choice: Choice):
	hud_component_problem.hide()
	h_box_container.hide()
	emit_signal("choice_decided", choice)
