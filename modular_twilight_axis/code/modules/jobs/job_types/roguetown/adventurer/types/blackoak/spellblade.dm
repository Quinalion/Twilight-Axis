// WOE: SPELLBLADE DODGE EXPERT POLEARM BUILD UPON YE.
/datum/advclass/blackoak/spellblade
	name = "Spellblade"
	tutorial = "You are a master of ancient Azurian spellbladery. A sacred art meant only for the pure-blooded. To see the False Crown hand your birthright to lesser breeds was a heresy you could not stomach. Now, an outcast from a softened society, you channel the raw, untamed magycks of the Peaks into your blade. You spend your daes weaving spells of ruin and striking down the invaders with elemental fury. Your blade is the true law of the forest, cleansing the rot of civilization with every strike."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_BLACKOAK)
	outfit = /datum/outfit/job/roguetown/blackoak/spellblade
	cmode_music = 'sound/music/combat_blackoak.ogg'
	category_tags = list(CTAG_BLACKOAK)
	subclass_choices = list(
		/datum/class_choice/blackoak_cell_spellblade_discipline,
		/datum/class_choice/blackoak_cell_spellblade_armor,
		/datum/class_choice/blackoak_cell_spellblade_helm,
		/datum/class_choice/blackoak_cell_blade_weapon,
		/datum/class_choice/blackoak_cell_phalangite_weapon,
		/datum/class_choice/blackoak_cell_macebearer_weapon,
	)
	// Dodge Expert or Medium Armor is granted by the discipline picked on spawn.
	traits_applied = list(TRAIT_ARCYNE)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_PER = 1,
		STATKEY_SPD = 1,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 6)
	subclass_languages = list(/datum/language/elvish)
	subclass_skills = list(
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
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
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_NOVICE,
	)
	subclass_stashed_items = list(
		"Sewing Kit" = /obj/item/repair_kit,
	)

/datum/outfit/job/roguetown/blackoak/spellblade/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	shoes = /obj/item/clothing/shoes/roguetown/boots/elven_boots
	cloak = /obj/item/clothing/cloak/forrestercloak
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	gloves = /obj/item/clothing/gloves/roguetown/elven_gloves
	belt = /obj/item/storage/belt/rogue/leather/black
	backl = /obj/item/storage/backpack/rogue/satchel/black
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hatanga
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/elvish
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish = 1,
		/obj/item/rogueweapon/spellbook = 1,
		/obj/item/chalk = 1,
		)

	to_chat(H, span_warning("You start with Bind Weapon. Remember to Bind your weapon so you can use your abilities and build up Arcyne Momentum."))

	// The chant window can time out without an answer.
	var/chant_name = prompt_spellblade_choice(H, get_spellblade_chant_html(src, H, "blackoak"))
	if(!(chant_name in GLOB.spellblade_chants))
		chant_name = "blade"

	var/datum/spellblade_chant/chant = GLOB.spellblade_chants[chant_name]
	chant.apply_chant(H)
	given_class_answers = list("Chant" = chant_name)

	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_1, start_maxed = TRUE)

/datum/class_choice/blackoak_cell_spellblade_discipline
	name = "Discipline"
	desc = "HOW WILL YOU PURGE THEM?"
	options = list(
		"Ambush" = list(
			"traits" = list(TRAIT_DODGEEXPERT),
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants,
			"desc" = "Light armor",
		),
		"Cleansing" = list(
			"traits" = list(TRAIT_MEDIUMARMOR),
			"head" = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm,
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/elven_plate,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
			"desc" = "Medium armor",
		),
	)

/datum/class_choice/blackoak_cell_spellblade_armor
	name = "Armor"
	desc = "THE FOREST CLOAKS YOU."
	requires = list("Discipline" = "Ambush")
	slot = "armor"
	options = list(
		"Woad Elven Maille" = /obj/item/clothing/suit/roguetown/armor/plate/elven_plate/light,
		"Trophy Fur Robes" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven,
	)

/datum/class_choice/blackoak_cell_spellblade_helm
	name = "Helm"
	desc = "LEAVES OVER STEEL."
	requires = list("Discipline" = "Ambush")
	slot = "head"
	options = list(
		"Woad Elven Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/light,
		"Elven Barbute" = /obj/item/clothing/head/roguetown/helmet/elvenbarbute/blackoak,
		"Winged Elven Barbute" = /obj/item/clothing/head/roguetown/helmet/elvenbarbute/winged/blackoak,
	)

/datum/class_choice/blackoak_cell_blade_weapon
	name = "Blade Weapon"
	desc = "FOR THE OAKS AND THE PEAKS."
	requires = list("Chant" = "blade")
	options = list(
		"Elvish Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/elvish,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/shield/tower,
		),
		"Elvish Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/elf,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/shield/tower,
		),
		"Elvish Curveblade" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/elvish,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Elvish Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish,
			"backr" = /obj/item/rogueweapon/shield/tower,
		),
	)

/datum/class_choice/blackoak_cell_phalangite_weapon
	name = "Phalangite Weapon"
	desc = "FOR THE OAKS AND THE PEAKS."
	requires = list("Chant" = "phalangite")
	options = list(
		"Elvish Glaive" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/halberd/glaive/elvish/silver,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/blackoak_cell_macebearer_weapon
	name = "Macebearer Weapon"
	desc = "FOR THE OAKS AND THE PEAKS."
	requires = list("Chant" = "macebearer")
	options = list(
		"Steel Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/steel,
			"backr" = /obj/item/rogueweapon/shield/tower,
		),
		"Steel Warhammer" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/warhammer/steel,
			"backr" = /obj/item/rogueweapon/shield/tower,
		),
		"Grand Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Battle Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
			"backr" = /obj/item/rogueweapon/shield/tower,
		),
		"Steel Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)
