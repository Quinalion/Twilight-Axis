/datum/round_event_control/antagonist/migrant_wave/blackoak
	name = "Black Oak Raid"
	typepath = /datum/round_event/migrant_wave/blackoak
	wave_type = /datum/migrant_wave/blackoak
	track = EVENT_TRACK_INTERVENTION
	storyteller_antag_flags = STORYTELLER_ANTAG_SOFT
	max_occurrences = 1
	weight = 8
	earliest_start = 45 MINUTES
	min_players = 45
	tags = list(
		TAG_COMBAT,
		TAG_VILLIAN,
	)

/datum/round_event_control/antagonist/migrant_wave/blackoak/canSpawnEvent(players_amt, gamemode, fake_check)
	. = ..()
	if(!.)
		return

	// The Black Oak only lives in Azurian woods.
	var/map_name = SSmapping.config?.map_name
	if(map_name == "Rockhill" || map_name == "Desert Town")
		return FALSE

/datum/round_event_control/antagonist/migrant_wave/blackoak/preRunEvent()
	if(is_storyteller_soft_antag_blocked())
		return EVENT_CANT_RUN
	return ..()

/datum/round_event/migrant_wave/blackoak

/datum/round_event/migrant_wave/blackoak/start()
	. = ..()

	if(SSmigrants.track_forming[MIGRANT_TRACK_EVENT] == wave_type)
		SSmigrants.announce_special_wave(wave_type)
