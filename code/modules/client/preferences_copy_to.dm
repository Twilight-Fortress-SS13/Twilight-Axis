/datum/preferences/proc/copy_to(mob/living/carbon/human/character, icon_updates = 1, roundstart_checks = TRUE, character_setup = FALSE, antagonist = FALSE)
	// Bandaid to undo no arm flaw prosthesis. One arm at a time so worn gloves always keep a hand.
	for(var/zone in list(BODY_ZONE_R_ARM, BODY_ZONE_L_ARM))
		var/obj/item/bodypart/O = character.get_bodypart(zone)
		if(istype(O, /obj/item/bodypart/r_arm/prosthetic/woodright) || istype(O, /obj/item/bodypart/l_arm/prosthetic/woodleft))
			O.drop_limb()
			qdel(O)
			character.regenerate_limb(zone)
	var/datum/species/chosen_species
	chosen_species = pref_species.type
	if(!(pref_species.name in GLOB.roundstart_races))
		// this already randomizes
		set_new_race(new /datum/species/human/northern)

	character.age = age
	character.birthday_month = birthday_month //TA EDIT
	character.birthday_day = birthday_day //TA EDIT
	character.dna.features = features.Copy()
	character.gender = gender
	character.set_species(chosen_species, icon_update = FALSE, pref_load = src)
	character.dna.species.race_title = sanitize_inlist_no_pick(race_title, character.dna.species.race_titles, null)
	var/datum/component/ooze_color_shift/color_shift = character.GetComponent(/datum/component/ooze_color_shift)
	if(color_shift)
		color_shift.apply_preferences(src)
	character.dna.update_body_size()
	var/obj/item/organ/breasts/breast_organ = character.getorganslot(ORGAN_SLOT_BREASTS)
	if(breast_organ)
		breast_organ.lactating = lactating
		var/datum/erp_sex_organ/breasts/sex_breasts = breast_organ.sex_organ
		sex_breasts?.refresh_from_organ(breast_organ)
	if(roundstart_checks)
		if(CONFIG_GET(flag/humans_need_surnames) && ((pref_species.id == "human") || (pref_species.id == "humen")))
			var/firstspace = findtext(real_name, " ")
			var/name_length = length(real_name)
			if(!firstspace)	//we need a surname
				real_name += " [pick(GLOB.last_names)]"
			else if(firstspace == name_length)
				real_name += "[pick(GLOB.last_names)]"

	if(real_name != character.real_name && (real_name in GLOB.chosen_names))
		character.real_name = pref_species.random_name(gender)
	else
		character.real_name = real_name
	character.name = character.real_name

	character.domhand = domhand
	character.cmode_music_override = combat_music.musicpath
	character.cmode_music_override_name = combat_music.name
	character.highlight_color = highlight_color
	character.nickname = nickname
	character.voice_color = voice_color
	character.voice_pitch = voice_pitch
	character.skin_tone = skin_tone
	character.vampire_skin = vampire_skin
	character.vampire_eyes = vampire_eyes
	character.vampire_hair = vampire_hair
	character.vampire_ears = vampire_ears
	validate_regional_patron() // TA EDIT START
	character.patron_culture = regional_patron ? virtue_origin?.type : null
	character.regional_patron = regional_patron
	character.set_patron(selected_patron)
	var/datum/political_faction/faction = get_active_political_faction(political_faction) // TA EDIT END
	character.political_faction = faction?.allows_patron(selected_patron) ? faction.id : POLITICAL_FACTION_NEUTRAL

	character.defiant = defiant
	character.enslavement_preference = dt_enslavement_preference_enabled() ? enslavement_preference : null // TA EDIT
	character.check_manor_pref = have_manor
	// done in two loops just in case it matters
	character.charflaws.Cut()
	for(var/cf_type in charflaws)
		character.charflaws += new cf_type()
	for(var/datum/charflaw/cf as anything in character.charflaws)
		cf.on_mob_creation(character)

	character.dna.real_name = character.real_name

	character.headshot_link = headshot_link
	character.headshot_artist_credit = headshot_artist_credit
	character.headshot_artist_link = headshot_artist_link
	character.lich_headshot_link = lich_headshot_link
	character.lich_headshot_artist_credit = lich_headshot_artist_credit
	character.lich_headshot_artist_link = lich_headshot_artist_link
	character.vampire_headshot_link = vampire_headshot_link
	character.vampire_headshot_artist_credit = vampire_headshot_artist_credit
	character.vampire_headshot_artist_link = vampire_headshot_artist_link

	character.statpack = statpack
	character.flavortext = flavortext
	character.pen_name = pen_name
	character.ooc_notes = ooc_notes
	character.nsfwflavortext = nsfwflavortext
	character.nsfw_ooc_extra_img = nsfw_ooc_extra_img
	character.nsfw_ooc_extra_img_link = nsfw_ooc_extra_img_link
	character.erpprefs = erpprefs
	// Rumours / Noble gossip / Secrets
	character.rumour = rumour
	character.noble_gossip = noble_gossip
	character.secrets = secrets?.Copy() // TA EDIT
	// Copy the cached version
	character.flavortext_cached = flavortext_cached
	character.ooc_notes_cached = ooc_notes_cached
	character.nsfwflavortext_cached = nsfwflavortext_cached
	character.erpprefs_cached = erpprefs_cached
	// Rumours / Noble gossip
	character.rumour_cached = rumour_cached
	character.noble_gossip_cached = noble_gossip_cached

	character.img_gallery = img_gallery
	character.nsfw_img_gallery = nsfw_img_gallery

	character.ooc_extra_img = ooc_extra_img
	character.nsfw_ooc_extra_img = nsfw_ooc_extra_img

	character.examine_theme = examine_theme
	character.ooc_extra = ooc_extra
	character.ooc_extra_img = ooc_extra_img
	character.ooc_extra_img_link = ooc_extra_img_link
	character.song_title = song_title

	character.song_artist = song_artist
	// LETHALSTONE ADDITION BEGIN: additional customizations

	character.pronouns = pronouns
	character.titles_pref = titles_pref
	character.clothes_pref = clothes_pref
	character.voice_type = voice_type

	// LETHALSTONE ADDITION END

	character.char_accent = char_accent

	character.d_intent = (char_toggles & CHAR_TOGGLE_DODGE) ? INTENT_DODGE : INTENT_PARRY
	character.freeuse = !!(char_toggles & CHAR_TOGGLE_FREEUSE)

	if(parent)
		var/list/L = get_player_curses(parent.ckey)
		if(L)
			for(var/X in L)
				ADD_TRAIT(character, curse2trait(X), TRAIT_GENERIC)

	if(taur_type)
		character.Taurize(taur_type, taur_color)
	else if(character_setup)
		// This should only ever ~do~ anything for previews
		character.ensure_not_taur()
	if(icon_updates)
		// we have to force a redraw at the end because the way we apply underwear
		// is completely unhinged and causes race conditions with displaying genitals
		character.update_body(TRUE)

	// Customizers are already applied inside set_species() (both the species-change path via
	// on_species_gain, and the same-species short-circuit). Re-applying here doubled the work.
	apply_culinary_preferences(character)
