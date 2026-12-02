/obj/item/recipe_book/zizo
	name = "cult ritual tome"
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/misc.dmi'
	icon_state = "zizo_guide_0"
	base_icon_state = "zizo_guide"
	wiki_name = "Cult Rituals"
	types = list(
		/datum/ritual,
	)

/obj/item/recipe_book/zizo/proc/read(mob/user)
	if(!user.client || !user.hud_used)
		return
	if(!user.hud_used.reads)
		return

/obj/item/recipe_book/zizo/attack_self(mob/user)
	if(!open)
		attack_right(user)
		return
	if(!user.can_read(src))
		return
	ui_interact(user)
	user.update_inv_hands()

/obj/item/recipe_book/zizo/ui_interact(mob/user, datum/tgui/ui)
	if(!open)
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "CultRitualTome", name)
		ui.open()

/obj/item/recipe_book/zizo/ui_state(mob/user)
	return GLOB.hands_state

/obj/item/recipe_book/zizo/ui_status(mob/user, datum/ui_state/state)
	if(!open || !user.can_read(src))
		return UI_CLOSE
	return ..()

/obj/item/recipe_book/zizo/ui_static_data(mob/user)
	var/list/rites = list()
	var/list/ingredient_icons = list()
	var/list/ritual_types = build_zizo_rituals()
	for(var/ritual_name in sort_list(ritual_types))
		var/ritual_type = ritual_types[ritual_name]
		var/datum/ritual/rite = new ritual_type
		var/list/requirements = rite.ingredient_requirements()
		var/list/overrides = list(
			"center" = rite.center_book,
			"[NORTH]" = rite.north_book,
			"[EAST]" = rite.east_book,
			"[SOUTH]" = rite.south_book,
			"[WEST]" = rite.west_book,
		)
		var/list/components = list()
		for(var/tile in requirements)
			var/atom/ingredient = requirements[tile]
			var/label = overrides[tile]
			if(!label && !ingredient)
				continue
			if(!label)
				if(ispath(ingredient, /mob/living/carbon/human))
					label = "Human target"
				else if(ispath(ingredient, /mob))
					label = "Creature target"
				else
					label = initial(ingredient.name)
			var/sprite
			if(ispath(ingredient, /obj))
				if(!(ingredient in ingredient_icons))
					ingredient_icons[ingredient] = icon2html(ingredient, user.client, sourceonly = TRUE)
				sprite = ingredient_icons[ingredient]
			components[tile] = list("name" = label, "icon" = sprite)
		rites += list(list(
			"id" = "[ritual_type]",
			"name" = rite.name,
			"category" = rite.book_category,
			"description" = rite.description,
			"components" = components,
			"minimum" = rite.required_cultists(),
			"cult_only" = rite.is_cultist_ritual,
			"limit" = rite.ritual_limit,
			"extra_cultists" = rite.number_cultist_for_add_limit,
		))
		qdel(rite)
	return list("rites" = rites)

/obj/item/recipe_book/zizo/rmb_self(mob/user, keybind)
	attack_right(user)
	return

/obj/item/recipe_book/zizo/read(mob/user)
	if(!open)
		to_chat(user, span_info("Open me first."))
		return FALSE

/obj/item/recipe_book/zizo/attack_right(mob/user)
	if(!open)
		slot_flags &= ~ITEM_SLOT_HIP
		open = TRUE
		playsound(loc, 'sound/items/book_open.ogg', 100, FALSE, -1)
	else
		slot_flags |= ITEM_SLOT_HIP
		open = FALSE
		playsound(loc, 'sound/items/book_close.ogg', 100, FALSE, -1)
	update_icon()
	user.update_inv_hands()

/obj/item/recipe_book/zizo/update_icon()
	icon_state = "[base_icon_state]_[open]"

/datum/ritual/proc/generate_html(mob/user)
	var/html = ""
	html += "<h2 class='recipe-title'>[name]</h2>"
	html += "<p>[description]</p>"
	html += "<h3>Ritual requirements:</h3>"
	html += "<ul>"

	if(center_requirement)
		if(center_book != null)
			html += "<li><b>Center:</b> [center_book]</li>"
		else if(ispath(center_requirement, /mob/living/carbon/human))
			html += "<li><b>Center:</b> Human target</li>"
		else if(ispath(center_requirement, /mob))
			html += "<li><b>Center:</b> Creature target</li>"
		else
			var/atom/center_item = new center_requirement()
			html += "<li><b>Center:</b> [icon2html(center_item, user)] [center_item.name]</li>"
			qdel(center_item)

	if(n_req || north_book)
		if(north_book != null)
			html += "<li><b>North:</b> [north_book]</li>"
		else if(ispath(n_req, /mob/living/carbon/human))
			html += "<li><b>North:</b> Human target</li>"
		else if(ispath(n_req, /mob))
			html += "<li><b>North:</b> Creature target</li>"
		else
			var/atom/n_item = new n_req()
			html += "<li><b>North:</b> [icon2html(n_item, user)] [n_item.name]</li>"
			qdel(n_item)

	if(e_req)
		if(east_book != null)
			html += "<li><b>East:</b> [east_book]</li>"
		else if(ispath(e_req, /mob/living/carbon/human))
			html += "<li><b>East:</b> Human target</li>"
		else if(ispath(e_req, /mob))
			html += "<li><b>East:</b> Creature target</li>"
		else
			var/atom/e_item = new e_req()
			html += "<li><b>East:</b> [icon2html(e_item, user)] [e_item.name]</li>"
			qdel(e_item)

	if(s_req)
		if(south_book != null)
			html += "<li><b>South:</b> [south_book]</li>"
		else if(ispath(s_req, /mob/living/carbon/human))
			html += "<li><b>South:</b> Human target</li>"
		else if(ispath(s_req, /mob))
			html += "<li><b>South:</b> Creature target</li>"
		else
			var/atom/s_item = new s_req()
			html += "<li><b>South:</b> [icon2html(s_item, user)] [s_item.name]</li>"
			qdel(s_item)

	if(w_req)
		if(west_book != null)
			html += "<li><b>West:</b> [west_book]</li>"
		else if(ispath(w_req, /mob/living/carbon/human))
			html += "<li><b>West:</b> Human target</li>"
		else if(ispath(w_req, /mob))
			html += "<li><b>West:</b> Creature target</li>"
		else
			var/atom/w_item = new w_req()
			html += "<li><b>West:</b> [icon2html(w_item, user)] [w_item.name]</li>"
			qdel(w_item)

	var/minimum_cultists = required_cultists()
	if(minimum_cultists > 0)
		html += "<li><b>Minimum cultists:</b> [minimum_cultists]</li>"

	if(is_cultist_ritual)
		html += "<li><i>Only cult members can perform this ritual.</i></li>"

	if(ritual_limit > 0)
		html += "<li><b>Uses per round:</b> [ritual_limit]"
		if(number_cultist_for_add_limit > 0)
			html += " (+1 for every [number_cultist_for_add_limit] cultists above the minimum)"
		html += ".</li>"

	html += "</ul>"
	html += "<p><em>Place the required targets and items on the indicated tiles, then activate the sigil and select the ritual.</em></p>"
	return html
