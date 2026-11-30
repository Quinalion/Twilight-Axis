/obj/item/gravedecor
	name = "grave decoration"
	icon = 'icons/roguetown/items/graveitems.dmi'
	w_class = WEIGHT_CLASS_NORMAL
	resistance_flags = FIRE_PROOF
	var/quality = 1
	var/list/dedicated_patrons

/obj/item/gravedecor/proc/burial_quality(list/bodies)
	if(!length(dedicated_patrons))
		return quality
	for(var/mob/living/body as anything in bodies)
		if(body.patron?.type in dedicated_patrons)
			return 3
	return quality

/obj/item/gravedecor/headstone
	name = "peaked headstone"
	desc = "A stone tablet with room for an inscription."
	icon_state = "headstone_basic"
	quality = 2
	var/inscription

/obj/item/gravedecor/headstone/examine(mob/user)
	. = ..()
	if(inscription && user.is_literate())
		. += span_italics(html_encode(inscription))

/obj/item/gravedecor/headstone/attackby(obj/item/tool, mob/user, params)
	if(!user.cmode && can_engrave_headstone(tool))
		engrave_headstone(tool, user, src)
		return
	return ..()

/proc/can_engrave_headstone(obj/item/tool)
	return istype(tool, /obj/item/rogueweapon/chisel) || (tool.wlength == WLENGTH_SHORT && tool.get_sharpness())

/obj/item/gravedecor/headstone/proc/engrave_headstone(obj/item/tool, mob/user, atom/target)
	if(!user.is_literate())
		to_chat(user, span_warning("I do not know how to write."))
		return
	var/prompt = "What should I carve into [src]?"
	var/text = tgui_input_text(user, prompt, "Headstone Inscription", inscription, 150, encode = FALSE)
	if(isnull(text) || QDELETED(src) || QDELETED(target) || !user.Adjacent(target) || tool.loc != user)
		return
	var/obj/structure/closet/dirthole/grave = target
	if(istype(grave) && (grave.opened || grave.headstone != src))
		return
	if(!do_after(user, 5 SECONDS, target) || QDELETED(src) || QDELETED(tool) || tool.loc != user)
		return
	if(istype(grave) && (grave.opened || grave.headstone != src))
		return
	inscription = text
	to_chat(user, span_notice("I finish carving [src]."))

/obj/item/gravedecor/headstone/abyssor
	name = "abyssorite headstone"
	desc = "A wave is carved into the stone."
	icon_state = "headstone_abyssor"
	dedicated_patrons = list(/datum/patron/divine/abyssor)

/obj/item/gravedecor/headstone/astrata
	name = "astratan headstone"
	desc = "A golden sun watches over the departed."
	icon_state = "headstone_astrata"
	dedicated_patrons = list(/datum/patron/divine/astrata)

/obj/item/gravedecor/headstone/crude
	name = "wooden headstone"
	desc = "A small wooden cross to mark the resting place of the dead."
	icon_state = "headstone_crude"
	quality = 1

/obj/item/gravedecor/headstone/eora
	name = "eoran headstone"
	desc = "A heart carved in stone, offered to the dearly departed."
	icon_state = "headstone_eora"
	quality = 3
	dedicated_patrons = list(/datum/patron/divine/eora)

/obj/item/gravedecor/headstone/hunt
	name = "skull headstone"
	desc = "A weathered skull mounted on a stake."
	icon_state = "headstone_hunt"
	quality = 1
	dedicated_patrons = list(/datum/patron/divine/dendor)

/obj/item/gravedecor/headstone/malum
	name = "malumite headstone"
	desc = "A heavy anvil carved from a single block of stone."
	icon_state = "headstone_malum"
	quality = 3
	dedicated_patrons = list(/datum/patron/divine/malum)

/obj/item/gravedecor/headstone/necra
	name = "necran headstone"
	desc = "A stone hourglass. Its last grain of sand has fallen."
	icon_state = "headstone_necra"
	dedicated_patrons = list(/datum/patron/divine/necra)

/obj/item/gravedecor/headstone/obelisk
	name = "headstone obelisk"
	desc = "A tall grave marker with an iron inlay."
	icon_state = "headstone_obelisk"
	quality = 3

/obj/item/gravedecor/headstone/pestra
	name = "pestran headstone"
	desc = "A weathered marker dedicated to the Plaguebringer."
	icon_state = "headstone_pestra"
	dedicated_patrons = list(/datum/patron/divine/pestra)

/obj/item/gravedecor/headstone/psydon
	name = "psydonic headstone"
	desc = "A stone psycross to mark the resting place of the faithful."
	icon_state = "headstone_psydon"
	dedicated_patrons = list(/datum/patron/old_god)

/obj/item/gravedecor/fence
	name = "rough grave fence"
	desc = "A border of rough stones to mark the bounds of a grave."
	icon_state = "gravefence_stone"

/obj/item/gravedecor/fence/block
	name = "chiseled grave fence"
	desc = "Neat stone blocks laid around a grave."
	icon_state = "gravefence_block"
	quality = 2

/obj/item/gravedecor/fence/iron
	name = "iron grave fence"
	desc = "A low wrought-iron fence to enclose a grave."
	icon_state = "gravefence_iron"
	quality = 3

/obj/structure/closet/dirthole/proc/install_grave_decoration(obj/item/gravedecor/decoration, mob/user)
	var/is_headstone = istype(decoration, /obj/item/gravedecor/headstone)
	if(is_headstone ? headstone : grave_fence)
		to_chat(user, span_warning("There is already a decoration of that kind here."))
		return
	if(!user.transferItemToLoc(decoration, null))
		return
	if(is_headstone)
		headstone = decoration
	else
		grave_fence = decoration
	to_chat(user, span_notice("I set [decoration] in place."))
	refresh_grave()

/obj/structure/closet/dirthole/attack_right(mob/user)
	if(stage < 3 || user.cmode || user.incapacitated())
		return ..()
	var/list/decorations = list()
	if(headstone)
		decorations += headstone
	if(grave_fence)
		decorations += grave_fence
	if(!length(decorations))
		return ..()
	if(!can_remove_grave_decoration(user))
		to_chat(user, span_warning("Only a servant of Necra may lift a monument from a hallowed grave."))
		return
	var/obj/item/gravedecor/selected = decorations[1]
	if(length(decorations) > 1)
		selected = tgui_input_list(user, "Which decoration should I lift?", "Grave Decorations", decorations)
	if(!selected || !user.Adjacent(src) || !do_after(user, 5 SECONDS, src) || !can_remove_grave_decoration(user))
		return
	if(selected == headstone)
		headstone = null
	else if(selected == grave_fence)
		grave_fence = null
	else
		return
	selected.forceMove(get_turf(src))
	user.put_in_hands(selected)
	refresh_grave()

/obj/structure/closet/dirthole/proc/can_remove_grave_decoration(mob/user)
	if(!consecrated)
		return TRUE
	var/mob/living/worshipper = user
	return istype(worshipper) && istype(worshipper.patron, /datum/patron/divine/necra) && HAS_TRAIT(worshipper, TRAIT_SOUL_EXAMINE)

/obj/structure/closet/dirthole/examine(mob/user)
	. = ..()
	if(stage < 3)
		return
	if(headstone)
		. += span_notice("A [headstone.name] marks the grave.")
	if(grave_fence)
		. += span_notice("A [grave_fence.name] surrounds the grave.")
	if(user.is_literate() && headstone)
		if(length(grave_epitaphs))
			var/list/names = list()
			for(var/name in grave_epitaphs)
				names += html_encode(name)
			. += span_bold("Here rests [names.Join(", ")].")
			for(var/name in grave_epitaphs)
				var/words = grave_epitaphs[name]
				if(words)
					. += span_italics("[html_encode(name)]: \"[html_encode(words)]\"")
		if(headstone.inscription)
			. += span_italics(html_encode(headstone.inscription))
	if(!consecrated)
		return
	if(HAS_TRAIT(user, TRAIT_SOUL_EXAMINE))
		. += span_notice("The grave has been consecrated. Its quality is [grave_quality]/10.")
	if(grave_quality == 10)
		user.remove_stress(/datum/stressevent/grave_respite)
		user.add_stress(/datum/stressevent/grave_respite/peace)
	else if(grave_quality >= 4 && !user.has_stress_event(/datum/stressevent/grave_respite/peace))
		user.add_stress(/datum/stressevent/grave_respite)
