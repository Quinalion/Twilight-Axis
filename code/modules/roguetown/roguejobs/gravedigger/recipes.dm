/datum/crafting_recipe/roguetown/grave_decoration
	abstract_type = /datum/crafting_recipe/roguetown/grave_decoration
	category = "Grave Decorations"
	display_category = ITEM_CAT_DECORATION
	verbage_simple = "assemble"
	verbage = "assembles"
	craftsound = 'sound/foley/Building-01.ogg'
	time = 10 SECONDS

/datum/crafting_recipe/roguetown/grave_decoration/masonry
	abstract_type = /datum/crafting_recipe/roguetown/grave_decoration/masonry
	skillcraft = /datum/skill/craft/masonry
	tools = list(/obj/item/rogueweapon/chisel)
	reqs = list(/obj/item/natural/stoneblock = 2)

/datum/crafting_recipe/roguetown/grave_decoration/masonry/fence_block
	name = "chiseled grave fence"
	result = /obj/item/gravedecor/fence/block
	craftdiff = 3

/datum/crafting_recipe/roguetown/grave_decoration/masonry/headstone
	name = "peaked headstone"
	result = /obj/item/gravedecor/headstone
	craftdiff = 2

/datum/crafting_recipe/roguetown/grave_decoration/masonry/headstone_abyssor
	name = "abyssorite headstone"
	result = /obj/item/gravedecor/headstone/abyssor
	craftdiff = 3

/datum/crafting_recipe/roguetown/grave_decoration/masonry/headstone_eora
	name = "eoran headstone"
	result = /obj/item/gravedecor/headstone/eora
	craftdiff = 3
	reqs = list(/obj/item/natural/stoneblock = 2, /obj/item/ingot/copper = 1)

/datum/crafting_recipe/roguetown/grave_decoration/masonry/headstone_malum
	name = "malumite headstone"
	result = /obj/item/gravedecor/headstone/malum
	craftdiff = 3
	reqs = list(/obj/item/natural/stoneblock = 2, /obj/item/ingot/iron = 1)

/datum/crafting_recipe/roguetown/grave_decoration/masonry/headstone_necra
	name = "necran headstone"
	result = /obj/item/gravedecor/headstone/necra
	craftdiff = 3
	reqs = list(/obj/item/natural/stoneblock = 2, /obj/item/natural/glass = 1)

/datum/crafting_recipe/roguetown/grave_decoration/masonry/headstone_obelisk
	name = "headstone obelisk"
	result = /obj/item/gravedecor/headstone/obelisk
	craftdiff = 3
	reqs = list(/obj/item/natural/stoneblock = 2, /obj/item/ingot/iron = 1)

/datum/crafting_recipe/roguetown/grave_decoration/masonry/headstone_pestra
	name = "pestran headstone"
	result = /obj/item/gravedecor/headstone/pestra
	craftdiff = 3

/datum/crafting_recipe/roguetown/grave_decoration/masonry/headstone_psydon
	name = "psydonic headstone"
	result = /obj/item/gravedecor/headstone/psydon
	craftdiff = 3

/datum/crafting_recipe/roguetown/grave_decoration/fence
	name = "rough grave fence"
	result = /obj/item/gravedecor/fence
	reqs = list(/obj/item/natural/stone = 2, /obj/item/rope = 1)
	skillcraft = /datum/skill/craft/masonry
	craftdiff = 1

/datum/crafting_recipe/roguetown/grave_decoration/headstone_crude
	name = "wooden headstone"
	result = /obj/item/gravedecor/headstone/crude
	reqs = list(/obj/item/grown/log/tree/stick = 2)

/datum/crafting_recipe/roguetown/grave_decoration/headstone_hunt
	name = "skull headstone"
	result = /obj/item/gravedecor/headstone/hunt
	reqs = list(/obj/item/skull = 1, /obj/item/grown/log/tree/stake = 1)
	skillcraft = /datum/skill/craft/crafting
	craftdiff = 2

/datum/anvil_recipe/tools/gold/astratan_headstone
	name = "Astratan Headstone (+2 Stone Blocks)"
	category = "Gold"
	req_bar = /obj/item/ingot/gold
	additional_items = list(/obj/item/natural/stoneblock, /obj/item/natural/stoneblock)
	created_item = /obj/item/gravedecor/headstone/astrata

/datum/anvil_recipe/tools/iron/grave_fence
	name = "Iron Grave Fence"
	category = "Iron"
	req_bar = /obj/item/ingot/iron
	created_item = /obj/item/gravedecor/fence/iron

/datum/anvil_recipe/tools/silver/necran_battle_shovel
	name = "Necran Battle Shovel (+1 Small Log)"
	category = "Silver"
	req_bar = /obj/item/ingot/silver
	additional_items = list(/obj/item/grown/log/tree/small)
	created_item = /obj/item/rogueweapon/shovel/silver/necran
	display_category = ITEM_CAT_TOOLS_FIELD
