/// Black Oaks recognize their kin even behind masks and spot invaders when
/// they can see the face. Invaders are the races barred from the Black Oak.
/mob/living/carbon/human/proc/blackoak_examine(mob/user, can_see_face)
	. = list()
	if(user == src || !HAS_TRAIT(user, TRAIT_BLACKOAK))
		return

	if(HAS_TRAIT(src, TRAIT_BLACKOAK))
		. += span_nicegreen("A member of the enclave.")
		return

	if(!can_see_face)
		return

	var/static/list/invader_races = list(RACES_BLACKOAK)
	if(dna?.species?.type in invader_races)
		. += span_phobia("An invader...")
