/datum/outfit/job/roguetown/wretch/hereticspy/choose_loadout(mob/living/carbon/human/H)
    . = ..()
    if(istype(H.patron, /datum/patron/divine))
        ADD_TRAIT(H, TRAIT_DIVINE_HERETIC, TRAIT_GENERIC)
