/obj/item/organ/breasts
	name = "breasts"
	icon = 'modular_twilight_axis/icons/roguetown/items/surgery.dmi' //TA_EDIT
	icon_state = "breasts" //TA_EDIT
	visible_organ = TRUE
	zone = BODY_ZONE_CHEST
	slot = ORGAN_SLOT_BREASTS
	organ_dna_type = /datum/organ_dna/breasts
	accessory_type = /datum/sprite_accessory/breasts/pair
	var/breast_size = DEFAULT_BREASTS_SIZE

/obj/item/organ/breasts/get_cache_key()
	return "[..()]-[breast_size]"

/obj/item/organ/breasts/update_overlays() // TA EDIT START
	. = ..()
	if(icon_state != "breasts")
		return .

	var/list/colors = color_string_to_list(accessory_colors)
	var/mutable_appearance/detail_overlay = mutable_appearance(icon, "breasts_detail")
	detail_overlay.color = length(colors) ? colors[1] : "#FFFFFF"
	. += detail_overlay

/obj/item/organ/breasts/update_accessory_colors()
	. = ..()
	update_icon()
// TA EDIT END
