/datum/antagonist/blackoak
	name = "Black Oaken"
	roundend_category = "Black Oaks"
	antagpanel_category = "Black Oaks"
	storyteller_antag_flags = STORYTELLER_ANTAG_SOFT

/datum/antagonist/blackoak/on_gain()
	owner.special_role = "Black Oaken"
	return ..()

/datum/antagonist/blackoak/on_removal()
	. = ..()
	if(owner)
		owner.special_role = null
