/datum/advclass/blackoak/wardancer
	name = "Wardancer"
	tutorial = "You are a fearless and unpredictable warrior of the woods. You choose paths that others don't even dare to use. Other kin may see your actions rather wild, but you rejoice once you enact a pattern of lethal movements, complementing your dance in the battle with foes of the Oak. Your body is filled with wild magic, making you resilient to any strikes. Let your deadly dance be remembered by surviving serfs of the False Crown."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_BLACKOAK)
	outfit = /datum/outfit/job/roguetown/blackoak/wardancer
	category_tags = list(CTAG_BLACKOAK)
	cmode_music = 'sound/music/combat_blackoak.ogg'
	subclass_choices = list(
		/datum/class_choice/blackoak_cell_wardancer_weapon,
	)
	subclass_languages = list(/datum/language/elvish)
	traits_applied = list(TRAIT_CRITICAL_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_DUALWIELDER, TRAIT_ARCYNE)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_WIL = 2,
		STATKEY_CON = 3,
		STATKEY_SPD = 1,
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 4)
	subclass_skills = list(
		/datum/skill/misc/athletics = SKILL_LEVEL_MASTER,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_NOVICE,
	)
	subclass_stashed_items = list(
		"Sewing Kit" = /obj/item/repair_kit,
	)

/datum/outfit/job/roguetown/blackoak/wardancer/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	shoes = /obj/item/clothing/shoes/roguetown/boots/elven_boots
	cloak = /obj/item/clothing/cloak/forrestercloak
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	gloves = /obj/item/clothing/gloves/roguetown/elven_gloves
	belt = /obj/item/storage/belt/rogue/leather/black
	backl = /obj/item/storage/backpack/rogue/satchel/black
	armor = /obj/item/clothing/suit/roguetown/armor/manual/emote/wardancer
	shirt = /obj/item/clothing/suit/roguetown/shirt/dress/elven_dress
	head = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/thorns
	mask = /obj/item/clothing/mask/rogue/shepherd/forrestermask
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish = 1,
		)
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/wardance)

/datum/class_choice/blackoak_cell_wardancer_weapon
	name = "Weapon"
	desc = "FOR THE OAKS AND THE PEAKS."
	options = list(
		"Double Elvish Sabres" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/elf,
			"l_hand" = /obj/item/rogueweapon/sword/sabre/elf,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"beltl" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Double Elvish Shortswords" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/short/elvish,
			"l_hand" = /obj/item/rogueweapon/sword/short/elvish,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"beltl" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Double Elvish Daggers" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish,
			"l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath,
			"beltl" = /obj/item/rogueweapon/scabbard/sheath,
		),
	)

/datum/action/cooldown/spell/wardance
	name = "Wardance"
	desc = "Lose yourself in one of the sacred dances of the woods. \
	Ready the dance, pick it with the Alt Mode keybind, then click yourself \
	to begin."
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/blackoakspells.dmi'
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/blackoakspells.dmi'
	button_icon_state = "wardance"
	sound = 'sound/magic/haste.ogg'
	has_visual_effects = FALSE
	associated_skill = null

	click_to_activate = TRUE
	self_cast_possible = TRUE

	primary_resource_type = SPELL_COST_NONE
	primary_resource_cost = 0

	charge_required = FALSE
	cooldown_time = 3 MINUTES

	invocation_type = INVOCATION_SHOUT

	check_flags = AB_CHECK_CONSCIOUS
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	spell_requirements = SPELL_CASTABLE_WITHOUT_INVOCATION

	modes = list(
		list(
			"name" = "Whirling Death",
			"tag" = "WHRL",
			"color" = "#C0392B",
			"invocation" = "Fly, blades of the Oak!",
			"effect" = /datum/status_effect/buff/wardance/whirling_death,
		),
		list(
			"name" = "Storm of Blades",
			"tag" = "STRM",
			"color" = "#B8C4CC",
			"invocation" = "Dance, and let the steel sing!",
			"effect" = /datum/status_effect/buff/wardance/storm_of_blades,
		),
		list(
			"name" = "Shadows' Coil",
			"tag" = "COIL",
			"color" = "#31492C",
			"invocation" = "The shadows of the wood guard me!",
			"effect" = /datum/status_effect/buff/wardance/shadows_coil,
		),
	)

/datum/action/cooldown/spell/wardance/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!isliving(user))
		return FALSE

	var/dance_type = modes[current_mode]["effect"]
	user.apply_status_effect(dance_type)
	return TRUE

/atom/movable/screen/alert/status_effect/buff/wardance
	name = "Wardance"
	desc = "The dance carries me."
	icon_state = "buff"

#define WARDANCE_FILTER "wardance_outline"
#define STAMINA_AFTER_WARDANCE_PERCENT 0.8

/datum/status_effect/buff/wardance
	id = "wardance"
	alert_type = /atom/movable/screen/alert/status_effect/buff/wardance
	duration = 30 SECONDS
	var/outline_colour = "#31492C"
	var/start_message = "I begin the dance."
	var/list/dance_traits = list()

/datum/status_effect/buff/wardance/on_apply()
	. = ..()
	if(!owner.get_filter(WARDANCE_FILTER))
		var/list/outline = list(
			"type" = "outline",
			"color" = outline_colour,
			"alpha" = 50,
			"size" = 1,
		)
		owner.add_filter(WARDANCE_FILTER, 2, outline)

	to_chat(owner, span_warning(start_message))
	for(var/trait in dance_traits)
		ADD_TRAIT(owner, trait, STATUS_EFFECT_TRAIT)

/datum/status_effect/buff/wardance/on_remove()
	. = ..()
	to_chat(owner, span_warning("The dance ends. My limbs grow heavy."))
	owner.remove_filter(WARDANCE_FILTER)
	for(var/trait in dance_traits)
		REMOVE_TRAIT(owner, trait, STATUS_EFFECT_TRAIT)

	owner.apply_status_effect(/datum/status_effect/debuff/wardance_exhaustion)
	owner.stamina = owner.max_stamina * STAMINA_AFTER_WARDANCE_PERCENT

#undef STAMINA_AFTER_WARDANCE_PERCENT
#undef WARDANCE_FILTER

/atom/movable/screen/alert/status_effect/buff/wardance/whirling_death
	name = "Whirling Death"
	desc = span_bloody("Every strike seeks a killing blow.")

/datum/status_effect/buff/wardance/whirling_death
	alert_type = /atom/movable/screen/alert/status_effect/buff/wardance/whirling_death
	outline_colour = "#C0392B"
	start_message = "Whirling Death! Every strike seeks a killing blow!"
	effectedstats = list(STATKEY_STR = 2, STATKEY_SPD = 2)
	dance_traits = list(
		TRAIT_STRENGTH_UNCAPPED,
		TRAIT_NODEF,
	)

/atom/movable/screen/alert/status_effect/buff/wardance/storm_of_blades
	name = "Storm of Blades"
	desc = "My blades fall like rain."

/datum/status_effect/buff/wardance/storm_of_blades
	alert_type = /atom/movable/screen/alert/status_effect/buff/wardance/storm_of_blades
	outline_colour = "#B8C4CC"
	start_message = "Storm of Blades! My blades fall like rain!"
	effectedstats = list(STATKEY_SPD = 2, STATKEY_PER = 2)
	dance_traits = list(TRAIT_INFINITE_STAMINA)

/atom/movable/screen/alert/status_effect/buff/wardance/shadows_coil
	name = "Shadows' Coil"
	desc = "Blows slide past me like shadows."

/datum/status_effect/buff/wardance/shadows_coil
	alert_type = /atom/movable/screen/alert/status_effect/buff/wardance/shadows_coil
	outline_colour = "#4E7A4A"
	start_message = "Shadows' Coil! Blows slide past me like shadows!"
	effectedstats = list(STATKEY_SPD = 2, STATKEY_CON = 2, STATKEY_WIL = 2)
	dance_traits = list(
		TRAIT_DODGEEXPERT,
		TRAIT_HARDDISMEMBER,
	)

/atom/movable/screen/alert/status_effect/debuff/wardance_exhaustion
	name = "Wardance exhaustion"
	desc = "My body is recovering from the wardance."
	icon_state = "debuff"

/datum/status_effect/debuff/wardance_exhaustion
	id = "wardance_exhaustion"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/wardance_exhaustion
	duration = 15 SECONDS
	effectedstats = list(STATKEY_SPD = -4)
