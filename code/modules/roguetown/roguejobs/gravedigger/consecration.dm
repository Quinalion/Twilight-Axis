#define GRAVE_DEVOTION_INCREMENT 0.025
#define GRAVE_DEVOTION_CAP 0.5

GLOBAL_VAR_INIT(grave_devotion, 0)

/datum/devotion/proc/grave_devotion_gain()
	if(holder?.stat == DEAD || !istype(holder?.patron, /datum/patron/divine/necra))
		return 0
	if(HAS_TRAIT(holder, TRAIT_EXCOMMUNICATED))
		return 0
	return min(GLOB.grave_devotion, GRAVE_DEVOTION_CAP)

/obj/structure/closet/dirthole/proc/buried_bodies(atom/container = src)
	var/list/bodies = list()
	for(var/mob/living/body in container)
		bodies += body
	for(var/obj/structure/closet/burial_shroud/shroud in container)
		bodies += buried_bodies(shroud)
	for(var/obj/structure/closet/crate/coffin/coffin in container)
		bodies += buried_bodies(coffin)
	return bodies

/obj/structure/closet/dirthole/proc/refresh_grave()
	grave_quality = 0
	if(stage == 4 && !opened)
		var/area/burial_area = get_area(src)
		if(istype(burial_area, /area/rogue/outdoors/exposed/church) || istype(burial_area, /area/rogue/indoors/town/church))
			grave_quality++
		var/has_coffin = locate(/obj/structure/closet/crate/coffin) in src
		if(has_coffin || (locate(/obj/structure/closet/burial_shroud) in src))
			grave_quality++
		if(has_coffin && consecrated)
			grave_quality += 2
		var/list/bodies = buried_bodies()
		if(headstone)
			grave_quality += headstone.burial_quality(bodies)
		if(grave_fence)
			grave_quality += grave_fence.burial_quality(bodies)
		for(var/mob/living/carbon/human/body in bodies)
			if(!body.get_bodypart(BODY_ZONE_HEAD))
				grave_quality--
			if(body.getBruteLoss() >= 75 || body.getFireLoss() >= 75)
				grave_quality--
		grave_quality = clamp(grave_quality, 0, 10)

	var/new_contribution = 0
	if(consecrated && !preplaced_burial && grave_quality >= 7)
		new_contribution = (grave_quality - 6) * GRAVE_DEVOTION_INCREMENT
	GLOB.grave_devotion = max(0, GLOB.grave_devotion + new_contribution - devotion_contribution)
	devotion_contribution = new_contribution
	if(new_contribution)
		for(var/mob/living/carbon/human/worshipper in GLOB.player_list)
			if(worshipper.devotion?.grave_devotion_gain())
				START_PROCESSING(SSobj, worshipper.devotion)
	update_icon()

/obj/structure/closet/dirthole/proc/consecrate_grave(mob/living/user, list/bodies)
	consecrated = TRUE
	pacify_coffin(src, user)
	grave_epitaphs = list()
	for(var/mob/living/body as anything in bodies)
		grave_epitaphs[body.real_name] = body.burial_words
		var/mob/living/carbon/carbon_body = body
		if(!istype(carbon_body) || body.burial_words)
			continue
		var/datum/mind/soul = carbon_body.mind || carbon_body.last_mind
		var/mob/audience = soul?.get_ghost(TRUE, TRUE)
		if(!audience && istype(soul?.current, /mob/living/carbon/spirit))
			audience = soul.current
		if(audience?.client)
			INVOKE_ASYNC(src, PROC_REF(ask_for_burial_words), audience, body)
	refresh_grave()
	if(grave_quality >= 4 && !bloomed)
		bloomed = TRUE
		grow_grave_lily()

/obj/structure/closet/dirthole/proc/ask_for_burial_words(mob/audience, mob/living/body)
	var/prompt = "Your body has been laid to rest. What should the mourners hear? Leave blank to say nothing. Do not name your killer."
	var/words = tgui_input_text(audience, prompt, "Parting Words", max_length = 100, encode = FALSE, timeout = 20 SECONDS)
	if(!words || QDELETED(src) || QDELETED(body) || !consecrated || body.stat != DEAD)
		return
	if(!(body in buried_bodies()))
		return
	body.burial_words = words
	grave_epitaphs[body.real_name] = words
	audience.log_message("left these parting words: [words]", LOG_SAY)
	visible_message(span_italics("A whisper rises from [src]: \"[html_encode(words)]\""))

/obj/structure/closet/dirthole/proc/grow_grave_lily()
	for(var/turf/open/floor/rogue/tile in orange(1, src))
		if(!istype(tile, /turf/open/floor/rogue/dirt) && !istype(tile, /turf/open/floor/rogue/grass))
			continue
		if(is_blocked_turf(tile) || (locate(/obj/structure) in tile))
			continue
		new /obj/structure/flora/roguegrass/necran_lily(tile)
		return

/obj/structure/closet/dirthole/proc/curse_grave_robber(mob/living/user)
	if(!isliving(user) || istype(user.patron, /datum/patron/divine/necra))
		return
	var/experienced = HAS_TRAIT(user, TRAIT_GRAVEROBBER)
	if(!experienced)
		to_chat(user, span_warning("The Undermaiden's stillness breaks. A chill settles into my bones."))
		var/datum/status_effect/curse = /datum/status_effect/debuff/cursed
		if(grave_quality >= 4)
			curse = /datum/status_effect/debuff/cursed/grave
		if(grave_quality == 10)
			curse = /datum/status_effect/debuff/cursed/grave/perfect
			user.Immobilize(15 SECONDS)
		else if(grave_quality >= 7)
			curse = /datum/status_effect/debuff/cursed/grave/profound
			user.Immobilize(5 SECONDS)
		var/datum/status_effect/current_curse = user.has_status_effect(/datum/status_effect/debuff/cursed)
		if(!current_curse || current_curse.type == curse)
			user.apply_status_effect(curse)
		else if(initial(current_curse.duration) < initial(curse.duration))
			user.remove_status_effect(/datum/status_effect/debuff/cursed)
			user.apply_status_effect(curse)
	if(grave_quality < 7)
		return
	var/area_name = get_area_name(src)
	if(experienced)
		addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(announce_grave_robbery), area_name), 30 SECONDS)
	else
		announce_grave_robbery(area_name)

/proc/announce_grave_robbery(area_name)
	for(var/mob/living/carbon/human/cleric in GLOB.player_list)
		if(cleric.stat == DEAD || !cleric.devotion)
			continue
		if(HAS_TRAIT(cleric, TRAIT_CLERGY) || istype(cleric.patron, /datum/patron/divine/necra))
			to_chat(cleric, span_warning("The dead whisper of a grave disturbed in [area_name]."))

/datum/status_effect/debuff/cursed/grave
	duration = 15 MINUTES
	effectedstats = list(STATKEY_LCK = -4)

/datum/status_effect/debuff/cursed/grave/profound
	duration = 20 MINUTES
	effectedstats = list(STATKEY_LCK = -5, STATKEY_SPD = -1)

/datum/status_effect/debuff/cursed/grave/perfect
	duration = 30 MINUTES
	effectedstats = list(STATKEY_LCK = -6, STATKEY_SPD = -2)

/datum/stressevent/grave_respite
	timer = 5 MINUTES
	stressadd = -1
	desc = span_green("The care given to the dead puts my heart at ease.")

/datum/stressevent/grave_respite/peace
	timer = 10 MINUTES
	stressadd = -2
	desc = span_green("Looking upon that grave, I felt at peace with the Undermaiden.")

/obj/structure/flora/roguegrass/necran_lily
	name = "necran lily"
	desc = "An ashen flower said to bloom where the Undermaiden has welcomed the dead."
	icon = 'icons/roguetown/misc/necran_lily.dmi'
	icon_state = "necralily2"

/obj/structure/flora/roguegrass/necran_lily/attack_hand(mob/living/user)
	if(!isliving(user) || !do_after(user, 2 SECONDS, src))
		return
	if(QDELETED(src))
		return
	var/obj/item/alch/necran_lily/lily = new(get_turf(src))
	user.put_in_hands(lily)
	qdel(src)

/obj/item/alch/necran_lily
	name = "necran lily"
	desc = "A funeral flower with cool, ash-pale petals."
	icon = 'icons/roguetown/items/necran_lily.dmi'
	icon_state = "necralily"
	sellprice = SELLPRICE_HERB_UNCOMMON

#undef GRAVE_DEVOTION_CAP
#undef GRAVE_DEVOTION_INCREMENT

/mob/living/carbon/proc/in_consecrated_grave()
	if(stat != DEAD)
		return FALSE
	var/atom/container = loc
	while(istype(container, /obj/structure/closet/crate/coffin) || istype(container, /obj/structure/closet/burial_shroud))
		container = container.loc
	var/obj/structure/closet/dirthole/grave = container
	return istype(grave) && grave.consecrated && !grave.opened
