/datum/migrant_role/blackoak
	abstract_type = /datum/migrant_role/blackoak
	job_type = /datum/job/roguetown/blackoak
	antag_datum = /datum/antagonist/blackoak
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_BLACKOAK)

/datum/migrant_role/blackoak/warmaster
	name = "Black Oaken Warmaster"
	greet_text = "You lead this cell of the Black Oak. Guide your kin, strike the invaders and bring them home alive."
	advclass_cat_rolls = list(CTAG_BLACKOAK_WARMASTER = 20)

/datum/migrant_role/blackoak/kin
	name = "Black Oaken"
	greet_text = "You are sworn to the Black Oak. Heed your Warmaster and purge the invaders from the old woods."
	advclass_cat_rolls = list(CTAG_BLACKOAK = 20)

/datum/migrant_wave/blackoak
	name = "Black Oak Raid"
	can_roll = FALSE
	is_raid = TRUE
	max_spawns = 1
	required_roles = list(
		/datum/migrant_role/blackoak/warmaster = 1,
	)
	optional_roles = list(
		/datum/migrant_role/blackoak/kin = 3,
	)
	min_optional_fills = 1
	greet_text = "The old trees stir. A cell of the Black Oak gathers in the woods, ready to drive the False Crown's subjects from Azurian soil."

/datum/controller/subsystem/migrants/can_be_role(client/player, role_type)
	. = ..()
	if(!.)
		return

	if(!ispath(role_type, /datum/migrant_role/blackoak))
		return

	var/datum/job/blackoak_job = SSjob.GetJobType(/datum/job/roguetown/blackoak)
	if(!blackoak_job?.validate_prefs_for_job(player.prefs))
		return FALSE
