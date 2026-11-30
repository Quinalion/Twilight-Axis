
/obj/structure/closet/dirthole
	name = "hole"
	desc = "A modest hole dug into the dirt."
	icon_state = "hole1"
	icon = 'icons/turf/roguefloor.dmi'
	var/stage = 1
	var/mutable_appearance/abovemob
	var/turf/open/floor/rogue/dirt/mastert
	var/faildirt = 0
	var/consecrated = FALSE
	var/grave_quality = 0
	var/devotion_contribution = 0
	var/preplaced_burial = FALSE
	var/bloomed = FALSE
	var/obj/item/gravedecor/headstone/headstone
	var/obj/item/gravedecor/grave_fence
	var/list/grave_epitaphs
	var/list/grave_overlays = list()
	mob_storage_capacity = 3
	allow_dense = TRUE
	opened = TRUE
	density = FALSE
	anchored = TRUE
	can_buckle = FALSE
	max_integrity = 0
	buckle_lying = 90
	layer = 2.8

/obj/structure/closet/dirthole/grave
	desc = "A hole big enough for a coffin."
	stage = 3
	faildirt = 3
	icon_state = "grave"

/obj/structure/closet/dirthole/closed
	desc = "A mound of dirt with something below."
	stage = 4
	faildirt = 3
	climb_offset = 10
	icon_state = "gravecovered"
	opened = FALSE
	locked = TRUE

/obj/structure/closet/dirthole/container_resist(mob/living/user) // like that once scene from Kill Bill, crawl out of a grave.
	..()
	if(!src.locked == TRUE) // if we're not locked in, we don't need to crawl out.
		return
	if(!src.opened == FALSE) // if it's already open we can just get out.
		return
	if(src.stage != 4) // if we're not in a closed grave, we don't need to crawl out.
		return
	var/mob/living/carbon/stuck = user // Let's get carbonated.
	if (!stuck.has_hand_for_held_index(stuck.active_hand_index)) // Do we have a functioning hand?
		to_chat(user, span_warning("I can't dig out of here, I can't move my hand!"))
		return
	if (stuck.handcuffed) // Are we handcuffed?
		to_chat(user, span_warning("I can't dig out of here, I'm handcuffed!"))
		return
	to_chat(user, span_warning("I start clawing at the dirt for a way out!"))
	playsound(src, 'sound/foley/climb.ogg', 100, TRUE) // dirt shaking noises.
	playsound(usr, 'sound/foley/climb.ogg', 100, TRUE)
	if (do_after(user, 15 SECONDS, TRUE, src))
		user.visible_message(span_alert("A hand bursts from [src]!"),span_alert("I've managed to penetrate the surface of [src] with my hand!"))
		playsound(src, 'sound/foley/plantcross1.ogg', 100, TRUE)
		playsound(usr, 'sound/foley/plantcross1.ogg', 100, TRUE)
		if (do_after(user, 10 SECONDS, TRUE, src))
			src.stage--
			src.update_icon()
			src.climb_offset = 0
			src.open()
			playsound(src, 'sound/foley/breaksound.ogg', 100, TRUE)
			playsound(src, 'sound/foley/bodyfall (3).ogg', 90, TRUE)
			user.visible_message(span_warning("[user] emerges from [src]!"),span_alert("I emerge from [src]!"))

/obj/structure/closet/dirthole/closed/loot
	var/hole_looted = FALSE
	var/lootroll = 0

/obj/structure/closet/dirthole/closed/loot/Initialize(mapload)
	. = ..()
	if(mapload && istype(get_area(src), /area/rogue/outdoors/exposed/church))
		return INITIALIZE_HINT_LATELOAD
	lootroll = rand(1, 6)

/obj/structure/closet/dirthole/closed/loot/LateInitialize()
	. = ..()
	if(length(contents))
		return
	preplaced_burial = TRUE
	hole_looted = TRUE
	consecrated = TRUE
	var/mob/living/carbon/human/body = new(src)
	body.equipOutfit(/datum/outfit/graveyard_burial)
	body.death(nocutscene = TRUE)
	body.buried = TRUE
	body.funeral = TRUE
	body.burialrited = TRUE
	var/headstone_type = pick(/obj/item/gravedecor/headstone/crude, /obj/item/gravedecor/headstone, /obj/item/gravedecor/headstone/necra)
	headstone = new headstone_type()
	if(headstone.quality > 1)
		grave_fence = new /obj/item/gravedecor/fence/block()
	grave_epitaphs = list()
	grave_epitaphs[body.real_name] = null
	refresh_grave()

/datum/outfit/graveyard_burial
	name = "Graveyard burial"
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/brown
	pants = /obj/item/clothing/under/roguetown/trou
	mouth = /obj/item/roguecoin/copper

/obj/structure/closet/dirthole/closed/loot/open()
	if(!hole_looted)
		hole_looted = TRUE
		switch(lootroll)
			if(1)
				new /mob/living/carbon/human/species/skeleton/npc/easy(mastert) //Let's go gambling
			if(2)
				new /obj/structure/closet/crate/chest/coffinlootbox(mastert) //How it be
			if(3)
				new /mob/living/carbon/human/species/skeleton/npc/medium(mastert) //How it be
			if(4)
				new /mob/living/carbon/human/species/skeleton/npc/medium(mastert)
				new /obj/structure/closet/crate/chest/coffinlootbox_middle(mastert) //Starts locked
			if(5)
				new /mob/living/carbon/human/species/skeleton/npc/hard(mastert)
			if(6)
				new /mob/living/carbon/human/species/skeleton/npc/hard(mastert) //Starts locked & has a skeleton guard
				new /obj/structure/closet/crate/chest/coffinlootbox_high(mastert)
	..()

/obj/structure/closet/dirthole/closed/loot/examine(mob/user)
	. = ..()
	if(hole_looted)
		return
	if(HAS_TRAIT(user, TRAIT_SOUL_EXAMINE))
		if(lootroll % 2)
			. += span_warning("Better let this one sleep.")
	if(HAS_TRAIT(user, TRAIT_GRAVEROBBER))
		if(!(lootroll % 2))
			. += span_warning("There seem to be some loot for me here.")

/obj/structure/closet/dirthole/insertion_allowed(atom/movable/AM)
	if(istype(AM, /obj/structure/closet/crate/coffin) || istype(AM, /obj/structure/closet/burial_shroud))
		for(var/mob/living/M in contents)
			return FALSE
		for(var/obj/structure/closet/C in contents)
			if(istype(C, /obj/structure/closet/crate/coffin))
				return TRUE
			return FALSE
		return TRUE
	. = ..()

/obj/structure/closet/dirthole/toggle(mob/living/user)
	return

/obj/structure/closet/dirthole/attack_hand(mob/living/user)
	. = ..()
	if(!HAS_TRAIT(user, TRAIT_SOUL_EXAMINE) || stage != 4 || opened || consecrated)
		return

	var/list/valid_corpses = buried_bodies()
	for(var/mob/living/corpse as anything in valid_corpses)
		if(corpse.stat != DEAD)
			to_chat(user, span_warning("This grave is restless with lyfe."))
			return

	if(!length(valid_corpses))
		to_chat(user, span_notice("There is no one here to lay to rest."))
		return
	to_chat(user, span_notice("I begin my burial rites..."))
	if(!do_after(user, 5 SECONDS, src) || opened || consecrated)
		return
	valid_corpses = buried_bodies()
	if(!length(valid_corpses))
		return
	for(var/mob/living/corpse as anything in valid_corpses)
		if(corpse.stat != DEAD)
			return

	var/list/necra_prayers = list(
		"#Rest thy soul for all aeon within Necra's embrace!",
		"#May the Undermaiden cradle thee beyond the veil.",
		"#Let thy weary spirit find stillness in Necra's grasp.",
		"#From flesh to silence, may she guide thee gently.",
		"#Sleep now, for the Undermaiden has come.",
		"#Thy wandering ends; be gathered into her quiet.",
		"#May thy sins and sorrows fade in her shadow.",
		"#Be unburdened, child of ash, and pass on.",
		"#The veil parts for thee—walk without fear.",
		"#Necra calls, and thou shalt answer in peace.",
		"#Lay down thy struggle; her hand awaits thee.",
		"#From dust thou came, to her thou return.",
		"#Let silence take thee, and be made whole.",
		"#No longer lost, no longer bound—go softly.",
		"#Her embrace is cold, yet kinder than the world.",
		"#Rest now beneath her watchful stillness.",
		"#Thy echo fades, thy journey ends.",
		"#Be freed from pain, and carried beyond.",
		"#The Undermaiden weeps thee into slumber.",
		"#All things end—may thine end be gentle.",
		"#Cast off thy burden; Necra gathers thee.",
		"#Drift now into the hush beyond breath.",
		"#Thy final step is guided by her hand.",
		"#Be still, and know the end of suffering.",
		"#No shadow follows where she leads.",
		"#The long night welcomes thee home.",
		"#Fade now, as all must fade, in her grace.",
		"#Thy name is whispered, then laid to rest.",
		"#Be neither fearful nor alone—she is with thee.",
		"#In her silence, thou art made eternal."
	)

	user.say(pick(necra_prayers))

	var/thread_count = 0
	for(var/mob/living/corpse as anything in valid_corpses)
		if(corpse.burialrited)
			continue
		corpse.burialrited = TRUE
		thread_count++
	if(thread_count)
		to_chat(user, span_notice("I have extracted [thread_count] strand\s of luxthread, proof of passing."))
		for(var/thread in 1 to thread_count)
			new /obj/item/soulthread(get_turf(user))
	playsound(user, 'sound/misc/bellold.ogg', 20)

	consecrate_grave(user, valid_corpses)
	SEND_SIGNAL(user, COMSIG_GRAVE_CONSECRATED, src)
	record_round_statistic(STATS_GRAVES_CONSECRATED)

/obj/structure/closet/dirthole/attackby(obj/item/attacking_item, mob/user, params)
	if(istype(attacking_item, /obj/item/gravedecor) && stage == 4 && !opened && !user.cmode)
		install_grave_decoration(attacking_item, user)
		return
	if(headstone && !opened && !user.cmode && can_engrave_headstone(attacking_item))
		headstone.engrave_headstone(attacking_item, user, src)
		return
	if(!istype(attacking_item, /obj/item/rogueweapon/shovel))
		return ..()
	var/obj/item/rogueweapon/shovel/attacking_shovel = attacking_item
	if(user.used_intent.type != /datum/intent/shovelscoop)
		return

	if(attacking_shovel.heldclod)
		if(stage > 2)
			visible_message(span_notice("[user] begins filling [src]."))
			if(!do_after(user, 3 SECONDS, TRUE, src, TRUE))
				return
		playsound(loc,'sound/items/empty_shovel.ogg', 100, TRUE)
		QDEL_NULL(attacking_shovel.heldclod)
		if(stage == 3) //close grave
			stage = 4
			climb_offset = 10
			locked = TRUE
			close()
			var/founds
			for(var/atom/A in contents)
				founds = TRUE
				break
			if(!founds)
				stage = 2
				climb_offset = 0
				locked = FALSE
				open()
			update_icon()
		else if(stage < 4)
			stage--
			climb_offset = 0
			update_icon()
			if(stage == 0)
				qdel(src)
		attacking_shovel.update_icon()
		return
	else
		if(stage == 3)
			var/turf/underT = get_step_multiz(src, DOWN)
			if(underT && isopenturf(underT) && mastert)
				var/area/rogue/underA = underT.loc
				if((underA && !underA.ceiling_protected) || !underA)
					attacking_shovel.heldclod = new(attacking_shovel)
					attacking_shovel.update_icon()
					playsound(mastert,'sound/items/dig_shovel.ogg', 100, TRUE)
					mastert.ChangeTurf(/turf/open/transparent/openspace)
					return
			to_chat(user, span_warning("I can't dig myself any deeper."))
			return
		var/used_str = 10
		if(iscarbon(user))
			var/mob/living/carbon/C = user
			if(C.domhand)
				used_str = C.get_str_arms(C.used_hand)
			C.stamina_add(max(60 - (used_str * 5), 1))
		if(stage < 3)
			if(faildirt < 2)
				if(prob(used_str * 5))
					stage++
				else
					faildirt++
			else
				stage++
		if(stage == 4)
			var/was_consecrated = consecrated
			if(was_consecrated)
				curse_grave_robber(user)
				record_featured_stat(FEATURED_STATS_CRIMINALS, user)
				record_round_statistic(STATS_GRAVES_ROBBED)
			stage = 3
			climb_offset = 0
			locked = FALSE
			open()
			for(var/obj/structure/gravemarker/marker in loc)
				qdel(marker)
				if(was_consecrated)
					continue
				record_featured_stat(FEATURED_STATS_CRIMINALS, user)
				record_round_statistic(STATS_GRAVES_ROBBED)
				if(isliving(user))
					var/mob/living/robber = user
					if(!HAS_TRAIT(robber, TRAIT_GRAVEROBBER))
						robber.apply_status_effect(/datum/status_effect/debuff/cursed)
		update_icon()
		attacking_shovel.heldclod = new(attacking_shovel)
		attacking_shovel.update_icon()
		playsound(loc,'sound/items/dig_shovel.ogg', 100, TRUE)
		return

/datum/status_effect/debuff/cursed
	id = "cursed"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/cursed
	effectedstats = list(STATKEY_LCK = -3)
	duration = 10 MINUTES

/atom/movable/screen/alert/status_effect/debuff/cursed
	name = "Cursed"
	desc = "I feel... unlucky."
	icon_state = "debuff"

/obj/structure/closet/dirthole/MouseDrop_T(atom/movable/O, mob/living/user)
	var/turf/T = get_turf(src)
	if(istype(O, /obj/structure/closet/crate/coffin))
		O.forceMove(T)
	if(!istype(O) || O.anchored || istype(O, /atom/movable/screen))
		return
	if(!istype(user) || user.incapacitated() || !(user.mobility_flags & MOBILITY_STAND))
		return
	if(!Adjacent(user) || !user.Adjacent(O))
		return
	if(user == O) //try to climb onto it
		return ..()
	if(!opened)
		return
	if(!isturf(O.loc))
		return

	var/actuallyismob = 0
	if(isliving(O))
		actuallyismob = 1
	else if(!isitem(O))
		return
	var/list/targets = list(O, src)
	add_fingerprint(user)
	user.visible_message(span_warning("[user] [actuallyismob ? "tries to ":""]stuff [O] into [src]."), \
								span_warning("I [actuallyismob ? "try to ":""]stuff [O] into [src]."), \
								span_hear("I hear clanging."))
	if(actuallyismob)
		if(do_after_mob(user, targets, 40))
			user.visible_message(span_notice("[user] stuffs [O] into [src]."), \
										span_notice("I stuff [O] into [src]."), \
										span_hear("I hear a loud bang."))
			O.forceMove(T)
			user_buckle_mob(O, user)
	else
		O.forceMove(T)
	return 1

/obj/structure/closet/dirthole/take_contents()
	var/atom/L = drop_location()
	..()
	for(var/obj/structure/closet/crate/coffin/C in L)
		if(C != src && insert(C) == -1)
			break


/obj/structure/closet/dirthole/close(mob/living/user)
	if(!opened || !can_close(user))
		return FALSE
	take_contents()
	for(var/mob/living/carbon/human/body in buried_bodies())
		if(body.stat == DEAD)
			body.buried = TRUE
	opened = FALSE
	refresh_grave()
	return TRUE

/obj/structure/closet/dirthole/dump_contents()
	for(var/mob/living/carbon/human/body in buried_bodies())
		body.buried = FALSE
	..()

/obj/structure/closet/dirthole/open(mob/living/user)
	if(opened)
		return
	opened = TRUE
	consecrated = FALSE
	preplaced_burial = FALSE
	grave_epitaphs = null
	dump_contents()
	refresh_grave()
	return 1


/obj/structure/closet/dirthole/update_icon()
	switch(stage)
		if(1)
			name = "hole"
			icon_state = "hole1"
			can_buckle = FALSE
		if(2)
			name = "hole"
			icon_state = "hole2"
			can_buckle = FALSE
		if(3)
			name = "pit"
			icon_state = "grave"
			can_buckle = TRUE
		if(4)
			name = "grave"
			icon_state = "gravecovered"
			can_buckle = FALSE
	if(length(grave_overlays))
		cut_overlay(grave_overlays)
		grave_overlays.Cut()
	update_abovemob()
	if(stage < 3)
		return
	if(consecrated)
		var/grade = 1
		switch(grave_quality)
			if(4 to 6)
				grade = 2
			if(7 to 9)
				grade = 3
			if(10)
				grade = 4
		grave_overlays += mutable_appearance('icons/turf/grave.dmi', "consecration[grade]", 2.92)
	if(headstone)
		grave_overlays += mutable_appearance('icons/turf/grave.dmi', headstone.icon_state, 2.91)
	if(grave_fence)
		grave_overlays += mutable_appearance('icons/turf/grave.dmi', grave_fence.icon_state, 2.90)
	add_overlay(grave_overlays)

/obj/structure/closet/dirthole/Initialize(mapload)
	abovemob = mutable_appearance('icons/turf/roguefloor.dmi', "grave_above")
	abovemob.layer = ABOVE_MOB_LAYER
	update_icon()
	var/turf/open/floor/rogue/dirt/T = loc
	if(istype(T))
		mastert = T
		T.holie = src
		if(T.muddy)
			if(prob(55))
				if(prob(20))
					if(prob(5))
						new /obj/item/natural/worms/grubs(T)
					else
						new /obj/item/natural/worms/leech(T)
				else
					new /obj/item/natural/worms(T)
			if(!(locate(/obj/item/natural/clay) in T))
				if(prob(25))
					new /obj/item/natural/clay(T)
		else
			if(prob(23))
				new /obj/item/natural/stone(T)
			if(prob(18))
				new /obj/item/natural/clay(T)
	return ..()

/obj/structure/closet/dirthole/Destroy()
	GLOB.grave_devotion = max(0, GLOB.grave_devotion - devotion_contribution)
	var/turf/ground = get_turf(src)
	if(ground)
		headstone?.forceMove(ground)
		grave_fence?.forceMove(ground)
	else
		qdel(headstone)
		qdel(grave_fence)
	headstone = null
	grave_fence = null
	QDEL_NULL(abovemob)
	if(mastert && mastert.holie == src)
		mastert.holie = null
	return ..()

/obj/structure/closet/dirthole/post_buckle_mob(mob/living/M)
	. = ..()
	update_abovemob()

/obj/structure/closet/dirthole/proc/update_abovemob()
	if(has_buckled_mobs() && stage == 3)
		add_overlay(abovemob)
	else
		cut_overlay(abovemob)

/obj/structure/closet/dirthole/post_unbuckle_mob()
	. = ..()
	update_abovemob()

