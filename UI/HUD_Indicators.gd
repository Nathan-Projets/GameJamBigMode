extends CanvasLayer

@onready var indicator_component: PackedScene = preload("res://UI/hud_component_indicator.tscn")
@onready var faction_component: PackedScene = preload("res://UI/hud_component_faction.tscn")
@onready var influences = $MarginContainer/influences
@onready var currencies = $MarginContainer/currencies

@onready var margin_container = $MarginContainer

var custom_offset := Vector2(1000.0, 86.5)
var margin := Vector2(41.0, 86.5)

var tween: Tween

func _ready():
	StateGame.RESUME.connect(resume)
	StateGame.PAUSE.connect(pause)
	Messenger.GAME_OVER.connect(_on_game_over)
	
	var influences_x = -custom_offset.x
	var currencies_x = margin_container.size.x + custom_offset.x
	
	influences.position.x = influences_x
	currencies.position.x = currencies_x
	
	show_hud()

func pause():
	hide_hud()

func resume():
	show_hud()

func _on_game_over(_reason: String):
	hide_hud()

func init_hud(indicators: Indicators):
	for indicator in indicators.indicators:
		if indicator.type == Indicator.INDICATOR.NUMBER:
			var child = indicator_component.instantiate()
			child.indicator = indicator
			currencies.add_child(child)
		elif indicator.type == Indicator.INDICATOR.RANGE:
			var child = faction_component.instantiate()
			child.indicator = indicator
			influences.add_child(child)

func show_hud():
	var influences_x = margin.x
	var currencies_x = margin_container.size.x - currencies.size.x - margin.x
	
	tween = create_tween()
	tween.parallel().tween_property(influences, "position:x", influences_x, 0.4).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(currencies, "position:x", currencies_x, 0.4).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)

func hide_hud():
	var influences_x = -custom_offset.x
	var currencies_x = margin_container.size.x + custom_offset.x
	
	tween = create_tween()
	tween.parallel().tween_property(influences, "position:x", influences_x, 0.4).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tween.parallel().tween_property(currencies, "position:x", currencies_x, 0.4).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)

