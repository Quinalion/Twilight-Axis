/datum/advclass/blackoak/ranger
	name = "Ranger"
	tutorial = "A phantom of the deep timber, you are the unseen terror that haunts the settler's nightmares. Disgusted by the lesser races polluting your ancestral homeland, you have taken to the canopy, dealing death from afar. You do not negotiate with invaders; you hunt them like beasts. Armed with your recurve bow and a heart full of righteous venom, you spend your daes stalking the treeline, ensuring every outsider who strays from the road becomes fertilizer for the Black Oaks."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_BLACKOAK)
	outfit = /datum/outfit/job/roguetown/blackoak/ranger
	category_tags = list(CTAG_BLACKOAK)
	cmode_music = 'sound/music/combat_blackoak.ogg'
	subclass_choices = list(
		/datum/class_choice/blackoak_cell_ranger_bow,
		/datum/class_choice/blackoak_cell_ranger_arrows,
		/datum/class_choice/blackoak_cell_ranger_weapon,
		/datum/class_choice/blackoak_cell_ranger_armor,
	)
	subclass_languages = list(/datum/language/elvish)
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_PERFECT_TRACKER)
	subclass_stats = list(
		STATKEY_SPD = 2,
		STATKEY_PER = 2,
		STATKEY_STR = 1,
		STATKEY_CON = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/misc/tracking = SKILL_LEVEL_MASTER,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
	)
	subclass_stashed_items = list(
		"Sewing Kit" = /obj/item/repair_kit,
	)

/datum/outfit/job/roguetown/blackoak/ranger/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	shoes = /obj/item/clothing/shoes/roguetown/boots/elven_boots
	cloak = /obj/item/clothing/cloak/forrestercloak
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	gloves = /obj/item/clothing/gloves/roguetown/elven_gloves
	belt = /obj/item/storage/belt/rogue/leather/black
	backl = /obj/item/storage/backpack/rogue/satchel
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hatanga
	head = /obj/item/clothing/head/roguetown/roguehood/forresterhood
	mask = /obj/item/clothing/mask/rogue/shepherd/forrestermask
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish = 1,
		)

/datum/class_choice/blackoak_cell_ranger_bow
	name = "Bow"
	desc = "DEATH FROM THE CANOPY."
	slot = "backr"
	options = list(
		"Woad Recurve Bow" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/blackoak,
		"Woad Longbow" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/blackoak,
	)

/datum/class_choice/blackoak_cell_ranger_arrows
	name = "Arrows"
	desc = "EVERY SHAFT FINDS A HEART."
	options = list(
		"Bodkin Arrows" = list(
			"beltl" = /obj/item/quiver/bodkin,
		),
		"Iron Arrows and Runic Flask" = list(
			"beltl" = /obj/item/quiver/arrows,
			"backpack_contents" = list(/obj/item/runicflask/charged = 1),
		),
	)

/datum/class_choice/blackoak_cell_ranger_weapon
	name = "Weapon"
	desc = "FOR THE OAKS AND THE PEAKS."
	options = list(
		"Elvish Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath,
		),
		"Elvish Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/elf,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
	)

/datum/class_choice/blackoak_cell_ranger_armor
	name = "Armor"
	desc = "THE FOREST CLOAKS YOU."
	slot = "armor"
	options = list(
		"Woad Elven Maille" = /obj/item/clothing/suit/roguetown/armor/plate/elven_plate/light,
		"Trophy Fur Robes" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven,
	)
