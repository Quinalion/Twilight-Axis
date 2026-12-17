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
