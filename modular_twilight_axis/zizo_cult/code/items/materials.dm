/obj/item/ingot/avantyne/cursed
	name = "corrupted avantyne wafer"
	desc = "A thin fragment of corrupted avantyne, formed from steel and bone."
	icon = 'modular_twilight_axis/zizo_cult/icons/obj/ore.dmi'
	icon_state = "ingotavantyne"

/obj/item/ingot/avantyne/cursed/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_MISC)
