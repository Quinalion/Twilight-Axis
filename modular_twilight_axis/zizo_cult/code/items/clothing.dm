/obj/item/clothing/suit/roguetown/shirt/robe/unholy/cult
	name = "unholy robes"
	desc = "Robes bound with the enchantments of Zizo."
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	allowed_sex = list(MALE, FEMALE)
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/clothing.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/clothing.dmi'
	icon_state = "robe"
	item_state = "robe"
	allowed_race = ALL_RACES_TYPES
	sleeved = null
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	sellprice = 0
	smeltresult = null

/obj/item/clothing/suit/roguetown/shirt/robe/unholy/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ROBE")

/obj/item/clothing/suit/roguetown/shirt/robe/unholy/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/suit/roguetown/shirt/robe/unholy/cult/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(slot == SLOT_ARMOR)
		user.apply_status_effect(/datum/status_effect/buff/cultlight, src)

/obj/item/clothing/suit/roguetown/shirt/robe/unholy/cult/dropped(mob/living/carbon/human/user)
	. = ..()
	if(!istype(user))
		return
	var/datum/status_effect/buff/cultlight/effect = user.has_status_effect(/datum/status_effect/buff/cultlight)
	if(effect?.source_item == src)
		user.remove_status_effect(/datum/status_effect/buff/cultlight)

/obj/item/clothing/head/roguetown/roguehood/unholy/cult
	name = "unholy hood"
	desc = "A hood bound with the enchantments of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/clothing.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/clothing.dmi'
	icon_state = "hood"
	adjustable = CANT_CADJUST
	toggle_icon_state = FALSE
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR
	smeltresult = null
	sellprice = 0

	body_parts_covered = NECK|HAIR|EARS|HEAD

/obj/item/clothing/head/roguetown/roguehood/unholy/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "HOOD")

/obj/item/clothing/head/roguetown/roguehood/unholy/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/head/roguetown/helmet/skullcap/cult
	name = "ascension's hood"
	desc = "It echoes with ominous laughter. Worn over a skullcap"
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/clothing.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/clothing.dmi'
	icon_state = "hood"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR
	smeltresult = null
	sellprice = 0

	body_parts_covered = NECK|HAIR|EARS|HEAD

/obj/item/clothing/head/roguetown/helmet/skullcap/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "HOOD")

/obj/item/clothing/head/roguetown/helmet/skullcap/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/cult
	name = "cursed coat of plates"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zheavyicon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zheavyonmob.dmi'
	icon_state = "zcoatofplates"
	item_state = "zcoatofplates"
	max_integrity = 600
	armor = list("blunt" = DR_HEAVY, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_HEAVY, "fire" = DR_NONE, "bullet" = DR_HEAVY)
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0
	sleeved = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zheavysleeves.dmi'
	boobed = FALSE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/cult/attack_right(mob/user)
	return

/obj/item/clothing/suit/roguetown/armor/brigandine/cult
	name = "cursed brigandine"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zmediumicons.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zmediumonmob.dmi'
	icon_state = "zbrigantine"
	item_state = "zbrigantine"
	max_integrity = 450
	armor = list("blunt" = DR_HEAVY, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_HEAVY, "fire" = DR_NONE, "bullet" = DR_HEAVY)
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0
	sleeved = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zmediumsleeves.dmi'
	boobed = FALSE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/brigandine/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/brigandine/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/suit/roguetown/armor/brigandine/cult/attack_right(mob/user)
	return

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/cult
	name = "cursed hauberk"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zmediumicons.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zmediumonmob.dmi'
	icon_state = "zhauberk"
	item_state = "zhauberk"
	max_integrity = 400
	armor = list("blunt" = DR_HEAVY, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_MEDIUM, "fire" = DR_NONE, "bullet" = DR_MEDIUM)
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0
	sleeved = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zmediumsleeves.dmi'
	boobed = FALSE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/under/roguetown/chainlegs/cult
	name = "cursed chain chausses"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zmediumicons.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zmediumonmob.dmi'
	icon_state = "zpants"
	item_state = "zpants"
	max_integrity = 400
	armor = list("blunt" = DR_HEAVY, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_MEDIUM, "fire" = DR_NONE, "bullet" = DR_MEDIUM)
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0
	sleeved = null

/obj/item/clothing/under/roguetown/chainlegs/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/under/roguetown/chainlegs/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/suit/roguetown/armor/brigandine/light/cult
	name = "cursed lightweight brigandine"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zlightonmob.dmi'
	icon_state = "zlbrigantine"
	item_state = "zlbrigantine"
	max_integrity = 325
	armor = ARMOR_BRIGANDINE
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0
	sleeved = null
	boobed = TRUE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/brigandine/light/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/brigandine/light/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/suit/roguetown/armor/brigandine/light/cult/attack_right(mob/user)
	return

/obj/item/clothing/suit/roguetown/armor/chainmail/besilked/cult
	name = "cursed besilked haubergeon"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zlightonmob.dmi'
	icon_state = "zhaubergeon"
	item_state = "zhaubergeon"
	max_integrity = 325
	armor = ARMOR_MAILLE
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0
	sleeved = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zlightsleeves.dmi'
	boobed = TRUE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/chainmail/besilked/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/chainmail/besilked/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/under/roguetown/brigandinelegs/cult
	name = "cursed brigandine chausses"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zlightonmob.dmi'
	icon_state = "zbpants"
	item_state = "zbpants"
	max_integrity = 275
	armor = ARMOR_BRIGANDINE
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0
	sleeved = null

/obj/item/clothing/under/roguetown/brigandinelegs/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/under/roguetown/brigandinelegs/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/neck/roguetown/gorget/steel/cult
	name = "cursed gorget"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zlightonmob.dmi'
	icon_state = "zgorget"
	item_state = "zgorget"
	max_integrity = 450
	armor = list("blunt" = DR_MEDIUM, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_HEAVY, "fire" = DR_NONE, "bullet" = DR_HEAVY)
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0

/obj/item/clothing/neck/roguetown/gorget/steel/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/neck/roguetown/gorget/steel/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)

/obj/item/clothing/neck/roguetown/chaincoif/cult
	name = "cursed chain coif"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/zizo_cult/icons/mob/cursed_armor/zlightonmob.dmi'
	icon_state = "zcoif"
	item_state = "zcoif"
	max_integrity = 350
	armor = ARMOR_MAILLE
	smeltresult = /obj/item/ingot/avantyne/cursed
	sellprice = 0
	body_parts_covered = NECK|MOUTH|NOSE|HAIR|EARS|HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	equip_delay_self = 6 SECONDS
	unequip_delay_self = 6 SECONDS

/obj/item/clothing/neck/roguetown/chaincoif/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/neck/roguetown/chaincoif/cult/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR)


/obj/item/clothing/shoes/roguetown/boots/armor/zizo/rite_light
	armor_class = ARMOR_CLASS_LIGHT
	armor = ARMOR_PLATE

/obj/item/clothing/gloves/roguetown/plate/zizo/rite_light
	armor_class = ARMOR_CLASS_LIGHT

/obj/item/clothing/wrists/roguetown/bracers/zizo/rite_light
	armor_class = ARMOR_CLASS_LIGHT
