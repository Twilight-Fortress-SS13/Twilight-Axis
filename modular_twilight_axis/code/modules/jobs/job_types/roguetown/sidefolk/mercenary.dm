/datum/job/roguetown/mercenary/New()
	job_traits += list(TRAIT_OUTLANDER)
	job_subclasses += list(
		/datum/advclass/mercenary/anthrax_paladin,
		/datum/advclass/mercenary/twilight_gunslinger,
		/datum/advclass/mercenary/twilight_heishi,
		/datum/advclass/mercenary/twilight_yohei,
		/datum/advclass/mercenary/twilight_miragefen_rogue,
		/datum/advclass/mercenary/twilight_desert_rider_cataphract,
		/datum/advclass/mercenary/twilight_conquistador,
		/datum/advclass/mercenary/twilight_hussar,
		/datum/advclass/mercenary/twilight_noctite_spellblade,
		/datum/advclass/mercenary/twilight_republican_troublemaker,
		/datum/advclass/mercenary/twilight_republican_comendant,
		/datum/advclass/mercenary/twilight_witcher
	)
	. = ..()
