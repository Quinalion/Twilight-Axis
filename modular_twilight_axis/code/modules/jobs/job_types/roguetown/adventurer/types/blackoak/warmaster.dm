/datum/advclass/blackoak/warmaster
	name = "Warmaster"
	tutorial = "You are the guiding hand and ruthless commander of the Black Oaken cell. While your brethren bleed in the brush, you direct their wrath, bound by a oath to reclaim what was stolen. You see the False Crown's reign as a disease and its subjects as parasites. Leading your pure-blooded kin through fear, duty, and righteous fury, you spend your daes orchestrating the downfall of foreign invaders. Your only victory is the complete purging of your homeland."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_BLACKOAK)
	outfit = /datum/outfit/job/roguetown/blackoak/warmaster
	category_tags = list(CTAG_BLACKOAK_WARMASTER)
	cmode_music = 'sound/music/combat_blackoak.ogg'
	subclass_choices = list(
		/datum/class_choice/blackoak_cell_warmaster_weapon,
	)
	subclass_languages = list(/datum/language/elvish)
	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_PERFECT_TRACKER)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 1,
		STATKEY_CON = 2,
		STATKEY_INT = 2,
	)
	subclass_skills = list(
		/datum/skill/misc/athletics = SKILL_LEVEL_MASTER,
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/traps = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/blackoak/warmaster/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	head = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/warmaster
	armor = /obj/item/clothing/suit/roguetown/armor/plate/elven_plate
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	beltl = /obj/item/quiver/silver
	beltr = /obj/item/storage/backpack/rogue/satchel
	shoes = /obj/item/clothing/shoes/roguetown/boots/elven_boots
	cloak = /obj/item/clothing/cloak/forrestercloak
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/elven_gloves
	belt = /obj/item/storage/belt/rogue/leather/black
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/blackoak/warmaster
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	pants = /obj/item/clothing/under/roguetown/chainlegs
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish = 1,
		)

/datum/class_choice/blackoak_cell_warmaster_weapon
	name = "Weapon"
	desc = "FOR THE OAKS AND THE PEAKS."
	options = list(
		"Elvish Kriegmesser" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/elfgsword/elvish,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Elvish Glaive" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/halberd/glaive/elvish/silver,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Elvish Curveblade" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/elvish,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Elvish Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/elvish,
			"backl" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Elvish Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/elf,
			"backl" = /obj/item/rogueweapon/scabbard/sword,
		),
	)
