extends "res://systems/autoloads/character_manager.gd"
##
## "No round table limit" - script extension of the game's CharacterManager.
##
## The game caps the round table at 6 / 8 / 10 knights (acts I / II / III) in
## get_roundtable_size_limit(). The cap is enforced in ONE place only: the audience
## choices tagged HINT_RECRUITMENT are greyed out when has_space_at_roundtable()
## answers false (dialogue_container.gd). Recruiting itself (_recruit_knight) has
## no check of its own.
##
## So this overrides has_space_at_roundtable() and nothing else. The limit itself
## is left alone on purpose: the FIFTY_FIFTY achievement and the glossary's
## "knights / limit" counter read get_roundtable_size_limit(), and they keep
## seeing the real figure.
##
## main.gd installs this file with take_over_path() before the game instantiates
## its CharacterManager scene. The switch is read on every call, so ticking or
## unticking the option takes effect immediately, without restarting.
##


func has_space_at_roundtable():
    var mod = get_node_or_null("/root/SovereignMod")
    if mod != null and bool(mod.settings.get("unlimited_roster", false)):
        return true
    return super()
