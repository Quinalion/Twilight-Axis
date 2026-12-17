/obj/item/clothing/suit/roguetown/shirt/robe/spellcasterrobe/soundbreakerrobe
	slot_flags = ITEM_SLOT_ARMOR
	name = "soundbreaker robes"
	desc = "A set of reinforced, leather-padded robes worn by soundbreakers."
	color = CLOTHING_RED
	icon_state = "soundbreaker"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/armor.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/armor.dmi'
	body_parts_covered = CHEST | GROIN | LEGS | ARMS

/obj/item/clothing/suit/roguetown/armor/basiceast/yohei
	name = "black dobo robe"
	desc = "A dark dobo robe with reinforced leather inlays. Offers decent protection while allowing for ease of movement."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/armor.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/armor.dmi'
	icon_state = "yoheisuit"
	armor = ARMOR_BRIGANDINE
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + 25

/obj/item/clothing/suit/roguetown/armor/manual/emote/wardancer
	name = "wardancer's warpaint"
	desc = "Swirling sigils of the old woods, painted in sap and ash. \
	Wild magic courses through them, hardening the skin against blows. \
	</br>The dance renews them."
	slot_flags = ITEM_SLOT_ARMOR
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	repair_emotes = list("dance" = 'sound/magic/haste.ogg')
	repairmsg_end = "The warpaint glows with renewed vigor!"
	repairmsg_continue = "The sigils knit themselves back together."
