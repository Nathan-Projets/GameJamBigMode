extends Node

@onready var sfx_request_resolved = $SFX_RequestResolved
@onready var sfx_protection_notif = $SFX_ProtectionNotif
@onready var sfx_button_clicked = $SFX_ButtonClicked

func _ready():
	Messenger.REQUEST_RESOLVED.connect(_on_request_resolved)
	Messenger.PROTECTION_USED.connect(_on_protection_used)
	Messenger.BUTTON_CLICKED.connect(_on_button_clicked)

func _on_request_resolved():
	sfx_request_resolved.play()

func _on_button_clicked():
	sfx_button_clicked.play()

func _on_protection_used(_protection: Protection):
	sfx_protection_notif.play()
