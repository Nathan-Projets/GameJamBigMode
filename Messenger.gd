extends Node

signal PLAY_NOD_ANIM(yesOrNo)
signal DATA_LOADED

signal REQUEST_RESOLVED

signal EVENT_REVOLT(event, faction_emitter)
signal EVENT_ASSASSINATION(event, faction_emitter)
signal EVENT_BANKRUPT(event, faction_emitter)
signal EVENT_MAGES_PUPPET(event, faction_emitter)
signal EVENT_ARMY_COUP(event, faction_emitter)

signal PROTECTION_USED(protection)

signal INDICATOR_CHANGED

signal GAME_OVER(reason)
