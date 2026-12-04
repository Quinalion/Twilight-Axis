/obj/item/rogueweapon/halberd/bardiche/scythe/zizo
	name = "corrupted avantyne scythe"
	desc = "A scythe of corrupted avantyne, fitted with a long chain. Its purple blade can extract lux and fire profane projectiles."
	icon_state = "neant"
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon64.dmi'
	drop_sound = 'modular_twilight_axis/zizo_cult/sound/blade_drop.ogg'
	resistance_flags = FIRE_PROOF
	max_blade_int = 200
	max_integrity = 400
	possible_item_intents = list(/datum/intent/spear/cut/oneh, SPEAR_BASH)
	gripped_intents = list(/datum/intent/spear/cut/bardiche/cult, /datum/intent/spear/cut/bardiche/cleave, SPEAR_BASH, /datum/intent/shoot/neant)
	thrown_bclass = BCLASS_CUT
	blade_dulling = DULLING_BASHCHOP
	wdefense = 8
	force = 25
	force_wielded = 40
	throwforce = 25
	minstr = 13
	sellprice = 0
	wbalance = WBALANCE_HEAVY
	associated_skill = /datum/skill/combat/polearms
	wlength = WLENGTH_GREAT

	COOLDOWN_DECLARE(fire_projectile)

/datum/intent/spear/cut/bardiche/cult
	penfactor = PEN_MEDIUM

/datum/intent/spear/cut/bardiche/cleave/cult
	penfactor = PEN_MEDIUM

/obj/item/rogueweapon/halberd/bardiche/scythe/zizo/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/halberd/bardiche/scythe/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "NEANT")

/obj/item/rogueweapon/halberd/bardiche/scythe/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/rogueweapon/halberd/bardiche/scythe/zizo/attack(mob/living/M, mob/living/user)
	if(user.used_intent.tranged)
		return
	return ..()

/obj/item/rogueweapon/halberd/bardiche/scythe/zizo/afterattack(atom/target, mob/living/user, proximity_flag, click_parameters)
	. = ..()
	if(!HAS_TRAIT(user, TRAIT_CABAL) || !istype(user.patron, /datum/patron/inhumen/zizo))
		return
	if(user.used_intent?.tranged)
		handle_magick(user, target)
		return
	if(!ishuman(target))
		return
	if(check_zone(user.zone_selected) != BODY_ZONE_CHEST)
		return
	var/mob/living/carbon/human/H = target
	if(!H.has_status_effect(/datum/status_effect/debuff/devitalised))
		return
	var/dead = H.stat == DEAD
	if((H.health < H.crit_threshold) || dead)
		var/speed = dead ? 3 SECONDS : 7 SECONDS
		visible_message(user, span_notice("[src] lights up and begins to tear at [target]..."))
		if(!do_after(user, speed, H))
			return
		var/obj/item/bodypart/chest/C = H.get_bodypart(BODY_ZONE_CHEST)
		if(!C)
			return
		playsound(get_turf(user), 'sound/surgery/scalpel2.ogg', 70)
		if(do_after(user, 0.5 SECONDS, target))
			C.add_wound(/datum/wound/slash/incision)

		playsound(get_turf(user), 'sound/surgery/organ2.ogg', 70)
		if(do_after(user, 0.5 SECONDS, target))
			C.add_wound(/datum/wound/fracture/chest)

		new /obj/item/reagent_containers/lux(get_turf(target))

		H.apply_status_effect(/datum/status_effect/debuff/devitalised)
		SEND_SIGNAL(user, COMSIG_LUX_EXTRACTED, target)
		record_featured_stat(FEATURED_STATS_CRIMINALS, user)
		record_round_statistic(STATS_LUX_HARVESTED)

		H.add_splatter_floor()
		H.adjustBruteLoss(20)
		visible_message(user, span_notice("The blade of [src] draws the lux from [target]!"))

/obj/item/rogueweapon/halberd/bardiche/scythe/zizo/proc/handle_magick(mob/living/user, atom/target)
	if(!COOLDOWN_FINISHED(src, fire_projectile))
		return
	var/client/client = user.client
	if(!client?.chargedprog)
		return

	var/startloc = get_turf(src)
	var/obj/projectile/bullet/neant/PJ = new(startloc)
	PJ.aim_peak = 80
	PJ.starting = startloc
	PJ.firer = user
	PJ.fired_from = src
	PJ.original = target
	playsound(get_turf(user),'modular_twilight_axis/zizo_cult/sound/scythe_fire.ogg', 70)

	if(user.STAPER > 8)
		PJ.aim_peak += (user.STAPER - 8) * 3

	if(user.STAINT > 10)
		PJ.damage = PJ.damage * (user.STAINT / 10)
		PJ.aim_peak += (user.STAINT - 10) * 3

	new /obj/effect/temp_visual/dir_setting/firing_effect/neant(get_step(user, user.dir), user.dir)
	PJ.preparePixelProjectile(target, user)
	PJ.fire()
	user.changeNext_move(CLICK_CD_RANGE)
	COOLDOWN_START(src, fire_projectile, 4 SECONDS)

/obj/projectile/bullet/neant
	name = "Profane Evisceration"
	icon = 'modular_twilight_axis/zizo_cult/icons/effects/effects.dmi'
	icon_state = "scythe_projectile"
	hitsound = 'sound/combat/hits/hi_arrow2.ogg'
	range = 8
	damage = 25
	armor_penetration = 30
	damage_type = BRUTE
	woundclass = BCLASS_CUT
	flag =  "piercing"
	speed = 1

/obj/effect/temp_visual/dir_setting/firing_effect/neant
	icon = 'modular_twilight_axis/zizo_cult/icons/effects/effects.dmi'
	icon_state = "scythe_firing"
	duration = 4

/datum/intent/shoot/neant
	name = "shoot"
	icon_state = "inshoot"
	warnie = "aimwarn"
	tranged = TRUE
	chargetime = 2 SECONDS
	no_early_release = TRUE
	noaa = TRUE
	charging_slowdown = 2

/datum/intent/shoot/neant/prewarning()
	if(mastermob)
		mastermob.visible_message(span_warning("[mastermob] draws [masteritem]!"))

/obj/item/rogueweapon/sword/long/zizo/cult
	name = "corrupted avantyne longsword"
	desc = "A longsword of corrupted avantyne, shaped through the rituals of Zizo."

/obj/item/rogueweapon/sword/sabre/zizo
	name = "corrupted avantyne sabre"
	desc = "A sabre of corrupted avantyne that drains life from its victims."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon32.dmi'
	icon_state = "sabre"
	max_blade_int = 300
	max_integrity = 300
	force = 23
	smeltresult = /obj/item/ingot/avantyne/cursed

/obj/item/rogueweapon/sword/sabre/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SWORD")
	AddComponent(/datum/component/lifesteal, 15)

/obj/item/rogueweapon/sword/sabre/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/rogueweapon/huntingknife/idagger/steel/cursed
	name = "corrupted avantyne dagger"
	desc = "A dagger of corrupted avantyne. Its blade can be coated with poison."
	force = 25
	max_blade_int = 250
	max_integrity = 200
	wdefense = 5
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon32.dmi'
	icon_state = "dagger"
	smeltresult = /obj/item/ingot/avantyne/cursed

/obj/item/rogueweapon/huntingknife/idagger/steel/cursed/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "DAGGER")

/obj/item/rogueweapon/huntingknife/idagger/steel/cursed/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/rogueweapon/stoneaxe/battle/zizo
	name = "corrupted avantyne battle axe"
	desc = "A battle axe with a broad head of corrupted avantyne."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon32.dmi'
	icon_state = "battle_axe"
	wdefense = 5
	max_blade_int = 400
	max_integrity = 300
	possible_item_intents = list(/datum/intent/axe/cut/cult, /datum/intent/axe/chop/cult, /datum/intent/axe/bash/battle)
	gripped_intents = list(/datum/intent/axe/cut/cult, /datum/intent/axe/chop/cult, /datum/intent/axe/chop/heavy, /datum/intent/axe/bash/battle)
	smeltresult = /obj/item/ingot/avantyne/cursed
	force = 28
	force_wielded = 32

/datum/intent/axe/chop/cult
	intent_intdamage_factor = 1.3
	demolition_mod = 6
	swingdelay = 5
	damfactor = 1.6

/datum/intent/axe/cut/cult
	demolition_mod = 3
	damfactor = 1.4

/obj/item/rogueweapon/stoneaxe/battle/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "AXE")

/obj/item/rogueweapon/stoneaxe/battle/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/rogueweapon/mace/steel/zizo
	name = "corrupted avantyne mace"
	desc = "A heavy mace of corrupted avantyne."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon32.dmi'
	icon_state = "mace"
	wdefense = 5
	max_integrity = 320
	special = /datum/special_intent/ground_smash/cult
	force = 25
	force_wielded = 30

/datum/special_intent/ground_smash/cult
	requires_wielding = TRUE
	cooldown = 60 SECONDS
	tile_coordinates = list(list(0,0), list(0,1, 0.1 SECONDS), list(0,2, 0.2 SECONDS), list(1,0), list(1,1, 0.1 SECONDS), list(1,2, 0.1 SECONDS), list(-1,0), list(-1,1, 0.1 SECONDS), list(-1,2, 0.1 SECONDS))

/obj/item/rogueweapon/mace/steel/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "MACE")

/obj/item/rogueweapon/mace/steel/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/rogueweapon/shield/tower/zizo
	name = "corrupted avantyne tower shield"
	desc = "A large tower shield reinforced with corrupted avantyne."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon32.dmi'
	icon_state = "tower_shield"
	force = 10
	throwforce = 10
	wdefense = 12
	coverage = 85
	max_integrity = 350
	smeltresult = /obj/item/ingot/avantyne/cursed

/obj/item/rogueweapon/shield/tower/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SHIELD")

/obj/item/rogueweapon/shield/tower/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/rogueweapon/spear/zizo
	name = "corrupted avantyne spear"
	desc = "A spear tipped with corrupted avantyne."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon64.dmi'
	icon_state = "Zspear"
	force = 25
	force_wielded = 35
	wdefense = 6
	max_blade_int = 350
	smeltresult = /obj/item/ingot/avantyne/cursed
	special = /datum/special_intent/zizo_soul_piercer

/obj/item/rogueweapon/spear/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SPEAR")
	AddElement(/datum/element/envenomed_blade)

/obj/item/rogueweapon/spear/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/rogueweapon/greataxe/steel/doublehead/zizo
	name = "corrupted avantyne double-headed greataxe"
	desc = "A two-handed axe with a double head of corrupted avantyne."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon64.dmi'
	icon_state = "greataxe"
	special = /datum/special_intent/wave_swing/vicious
	max_blade_int = 400
	max_integrity = 380
	wdefense = 9
	minstr = 11
	force = 20
	force_wielded = 35

/obj/item/rogueweapon/greataxe/steel/doublehead/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "AXE")

/obj/item/rogueweapon/greataxe/steel/doublehead/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/rogueweapon/halberd/glaive/zizo
	name = "corrupted avantyne glaive"
	desc = "A curved blade of corrupted avantyne mounted on a long pole."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon64.dmi'
	icon_state = "Zglaive"
	force = 20
	force_wielded = 30
	wdefense = 5
	max_blade_int = 400
	smeltresult = /obj/item/ingot/avantyne/cursed
	special = /datum/special_intent/zizo_reaping_crescent

/obj/item/rogueweapon/halberd/glaive/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "GLAIVE")

/obj/item/rogueweapon/halberd/glaive/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/rogueweapon/greatsword/zizo
	name = "corrupted avantyne greatsword"
	desc = "A massive two-handed sword of corrupted avantyne, reforged in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/weapon64.dmi'
	icon_state = "zgtsword"
	force = 15
	force_wielded = 40
	wdefense = 6
	minstr = 10
	max_blade_int = 400
	max_integrity = 350
	sellprice = 80
	gripped_intents = list(/datum/intent/sword/cut/zwei, /datum/intent/sword/thrust/zwei, /datum/intent/rend, /datum/intent/sword/chop)
	special = /datum/special_intent/zizo_ruinous_verdict
	smeltresult = /obj/item/ingot/avantyne/cursed

/obj/item/rogueweapon/greatsword/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SWORD")

/obj/item/rogueweapon/greatsword/zizo/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/datum/special_intent/zizo_ruinous_verdict
	name = "Ruinous Verdict"
	desc = "Deliver a heavy overhead cut against the first foe in a two-tile line ahead. High armor penetration. Requires a two-handed grip and staying on the starting tile until the strike lands. Aims for the targeted zone."
	tile_coordinates = list(list(0,0), list(0,1))
	post_icon_state = "strike"
	sfx_pre_delay = 'sound/combat/wooshes/bladed/wooshlarge (3).ogg'
	sfx_post_delay = 'sound/combat/sp_gsword_hit.ogg'
	requires_wielding = TRUE
	special_armor_penetration = PEN_HEAVY
	delay = 0.7 SECONDS
	cooldown = 30 SECONDS
	stamcost = 25
	range = 2
	var/turf/attack_origin
	var/turf/attack_front
	var/has_hit = FALSE

/datum/special_intent/zizo_ruinous_verdict/npc_use_chance(mob/living/user, atom/target)
	return npc_line_chance(user, 2)

/datum/special_intent/zizo_ruinous_verdict/on_create()
	. = ..()
	attack_origin = get_turf(howner)
	attack_front = get_step(attack_origin, howner.dir)
	has_hit = FALSE
	howner.apply_status_effect(/datum/status_effect/debuff/clickcd, delay)

/datum/special_intent/zizo_ruinous_verdict/post_delay(list/turfs)
	var/turf/origin = attack_origin
	var/turf/front = attack_front
	attack_origin = null
	attack_front = null
	var/obj/item/rogueweapon/W = iparent
	if(QDELETED(howner) || QDELETED(W) || howner.stat || howner.incapacitated() || !(howner.mobility_flags & MOBILITY_STAND))
		return
	if(howner.get_active_held_item() != W || !W.wielded || W.obj_broken || get_turf(howner) != origin)
		return
	if(!front || front.density || !(front in turfs))
		return
	var/list/visible_turfs = view(2, howner)
	if(!(front in visible_turfs))
		return
	var/list/valid_turfs = list(front)
	for(var/turf/T in turfs)
		if(T != front && !T.density && (T in visible_turfs))
			valid_turfs += T
	. = ..(valid_turfs)

/datum/special_intent/zizo_ruinous_verdict/apply_hit(turf/T)
	var/obj/item/rogueweapon/W = iparent
	var/dam = W.force_dynamic * 1.6 * max(howner.STASTR / 10, 0.5)
	if(has_hit)
		return ..()
	for(var/mob/living/L in T)
		if(L == howner || L.stat == DEAD)
			continue
		has_hit = TRUE
		apply_generic_weapon_damage(L, dam, "slash", get_aimed_zone(L), bclass = BCLASS_CUT)
		break
	..()

/datum/special_intent/zizo_soul_piercer
	name = "Soul Piercer"
	desc = "Thrusts through three tiles directly ahead while retreating one tile. Slows struck targets for two seconds. Can be used with one or both hands. Aims for the targeted zone."
	tile_coordinates = list(list(0,0), list(0,1), list(0,2))
	post_icon_state = "stab"
	sfx_pre_delay = 'sound/combat/polearm_woosh.ogg'
	sfx_post_delay = 'sound/combat/parry/bladed/bladedsmall (3).ogg'
	respect_adjacency = FALSE
	delay = 0.5 SECONDS
	cooldown = 20 SECONDS
	stamcost = 15
	var/dam

/datum/special_intent/zizo_soul_piercer/npc_use_chance(mob/living/user, atom/target)
	return npc_line_chance(user, 3)

/datum/special_intent/zizo_soul_piercer/process_attack()
	var/obj/item/rogueweapon/W = iparent
	dam = W.force_dynamic * (W.wielded ? 1 : 1.6) * max(howner.STASTR / 10, 0.5)
	. = ..()
	var/turf/retreat = get_step(get_turf(howner), turn(howner.dir, 180))
	if(retreat && !retreat.density)
		howner.safe_throw_at(retreat, 1, 1, howner, force = MOVE_FORCE_EXTREMELY_STRONG)

/datum/special_intent/zizo_soul_piercer/post_delay(list/turfs)
	if(QDELETED(howner) || QDELETED(iparent) || howner.get_active_held_item() != iparent)
		return
	var/list/visible_turfs = view(4, howner)
	. = ..(turfs & visible_turfs)

/datum/special_intent/zizo_soul_piercer/apply_hit(turf/T)
	for(var/mob/living/L in T)
		if(L == howner)
			continue
		apply_generic_weapon_damage(L, dam, "stab", get_aimed_zone(L), bclass = BCLASS_STAB, no_pen = TRUE)
		if(!QDELETED(L))
			L.apply_status_effect(/datum/status_effect/debuff/vulnerable, 2 SECONDS)
			L.apply_slowdown(3 SECONDS)
	..()

/datum/special_intent/zizo_reaping_crescent
	name = "Reaping Crescent"
	desc = "Sweeps a wide arc up to two tiles ahead and to the sides, cutting foes and pushing them back one tile. Requires a two-handed grip. Aims for the targeted zone."
	tile_coordinates = list(list(-1,-1), list(1,-1), list(-2,0), list(-1,0), list(0,0), list(1,0), list(2,0), list(-1,1), list(0,1), list(1,1))
	post_icon_state = "sweep_fx"
	sfx_pre_delay = 'sound/combat/polearm_woosh.ogg'
	sfx_post_delay = 'sound/combat/sp_gsword_hit.ogg'
	requires_wielding = TRUE
	delay = 0.6 SECONDS
	cooldown = 60 SECONDS
	stamcost = 20
	var/dam
	var/list/hit_targets

/datum/special_intent/zizo_reaping_crescent/npc_use_chance(mob/living/user, atom/target)
	return npc_front_chance(user)

/datum/special_intent/zizo_reaping_crescent/process_attack()
	var/obj/item/rogueweapon/W = iparent
	dam = W.force_dynamic * 1.2 * 0.8 * max(howner.STASTR / 10, 0.5)
	. = ..()

/datum/special_intent/zizo_reaping_crescent/post_delay(list/turfs)
	var/obj/item/rogueweapon/W = iparent
	if(QDELETED(howner) || QDELETED(W) || howner.get_active_held_item() != W || !W.wielded)
		return
	var/list/visible_turfs = view(2, howner)
	hit_targets = list()
	. = ..(turfs & visible_turfs)
	hit_targets = null

/datum/special_intent/zizo_reaping_crescent/apply_hit(turf/T)
	for(var/mob/living/L in T)
		if(L == howner || (L in hit_targets))
			continue
		hit_targets += L
		apply_generic_weapon_damage(L, dam, "slash", get_aimed_zone(L), bclass = BCLASS_CUT, no_pen = TRUE)
		if(QDELETED(L))
			continue
		var/throwdir = get_dir(howner, L)
		if(throwdir)
			var/turf/throwtarget = get_ranged_target_turf(get_turf(L), throwdir, 1)
			if(throwtarget)
				L.safe_throw_at(throwtarget, 1, 1, howner, force = MOVE_FORCE_EXTREMELY_STRONG)
	..()
