/obj/item/ammo_casing/caseless/rogue/arrow/Initialize(mapload)
	. = ..()
	// Keep loose arrows distinguishable without scattering them as far as spent casings.
	pixel_x = rand(-5, 5)
	pixel_y = rand(-5, 5)

/obj/item/ammo_casing/caseless/rogue/arrow/generateonmob(tag, prop, behind, mirrored, icon/source_frame = null)
	if(source_frame || icon != initial(icon))
		return ..()

	// Blood and damage decals use the 32x32 item icon. Center them before rotating the 64x64 hand frame.
	source_frame = icon('modular_twilight_axis/icons/roguetown/weapons/ranged/arrow_mob.dmi', icon_state)
	return ..(tag, prop, behind, mirrored, source_frame, TRUE)
