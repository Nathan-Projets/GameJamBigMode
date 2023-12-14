extends Node

signal PLAY_NOD_ANIM(yesOrNo)
signal DATA_LOADED
signal MUSIC_LOADED

signal CHOICE_CHOSEN
signal REQUEST_RESOLVED

signal EVENT(event)
signal EVENT_START(event: Event)
signal EVENT_FINISHED(game_over_reason)

signal EVENT_REVOLT(event: Event, faction_emitter: Faction)
signal EVENT_ASSASSINATION(event: Event, faction_emitter: Faction)
signal EVENT_BANKRUPT(event: Event, faction_emitter: Faction)
signal EVENT_MAGES_PUPPET(event: Event, faction_emitter: Faction)
signal EVENT_ARMY_COUP(event: Event, faction_emitter: Faction)
signal EVENT_NEIGHBOURS_INVASION(event: Event, faction_emitter: Faction)
signal EVENT_CHURCH_HERESY(event: Event, faction_emitter: Faction)

signal PROTECTION_USED(protection: Protection)

signal INDICATOR_CHANGED

signal GAME_OVER(reason: String)
signal WIN(event: WinEvent)
signal WIN_HUD

signal GUARD_ARRIVED
signal MAGE_CASTING_FINISHED

# UI signals
signal BUTTON_CLICKED
