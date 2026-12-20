// Модульно переписываю баффы чтобы их особо не тронули оффы


/datum/action/cooldown/spell/song/accelakathist
	name = "Accelerating Akathist"
	desc = "Accelerate your allies with your bardic song!"
	button_icon_state = "bardsong_t3_base"
	invocations = list("%CASTER plays a blisteringly fast series of notes!")
	song_effect = /datum/status_effect/buff/playing_melody/accelakathist

/datum/status_effect/buff/playing_melody/accelakathist
	effect = /obj/effect/temp_visual/songs/inspiration_bardsongt3
	buff_to_apply = /datum/status_effect/buff/song/accelakathist
	buff_to_apply_full = /datum/status_effect/buff/song/accelakathist/full
	buff_to_apply_full_vaquero = /datum/status_effect/buff/song/accelakathist/full/vaquero

/atom/movable/screen/alert/status_effect/buff/song/accelakathist
	name = "Accelerating Akathist"
	desc = "I can feel the rhythm!"
	icon_state = "buff"

#define ACCELAKATHIST_FILTER "akathist_glow"

/datum/status_effect/buff/song/accelakathist
	var/outline_colour = "#F0E68C"
	id = "haste_song"
	alert_type = /atom/movable/screen/alert/status_effect/buff/song/accelakathist
	effectedstats = list(STATKEY_SPD = 2)
	duration = 15 SECONDS

/datum/status_effect/buff/song/accelakathist/full
	effectedstats = list(STATKEY_SPD = 3)

/datum/status_effect/buff/song/accelakathist/full/vaquero
	effectedstats = list(STATKEY_SPD = 4)

/datum/status_effect/buff/song/accelakathist/on_apply()
	. = ..()
	var/filter = owner.get_filter(ACCELAKATHIST_FILTER)
	if (!filter)
		owner.add_filter(ACCELAKATHIST_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 25, "size" = 1))
	to_chat(owner, span_warning("I am being invited to dance! My heart pounds in my ears as my movements quicken!"))

/datum/status_effect/buff/song/accelakathist/on_remove()
	. = ..()
	owner.remove_filter(ACCELAKATHIST_FILTER)
	to_chat(owner, span_warning("The song ends, and my heartbeat slows back down to a more moderate tempo."))

#undef ACCELAKATHIST_FILTER

/datum/status_effect/buff/song/accelakathist/nextmove_modifier()
	return 0.85

/datum/action/cooldown/spell/song/intellectual_interval
	name = "Intellectual Interval"
	desc = "A song for thinkers that sharpens the mind. Grants INT to audience members."
	button_icon_state = "melody_t1_base"
	invocations = list("%CASTER plays a soft, clinical tune! The world sharpens into focus!")
	song_effect = /datum/status_effect/buff/playing_melody/intellectual_interval

/datum/status_effect/buff/playing_melody/intellectual_interval
	effect = /obj/effect/temp_visual/songs/inspiration_melodyt1
	buff_to_apply = /datum/status_effect/buff/song/intellectual_interval
	buff_to_apply_full = /datum/status_effect/buff/song/intellectual_interval/full
	buff_to_apply_full_vaquero = /datum/status_effect/buff/song/intellectual_interval/full/vaquero

/atom/movable/screen/alert/status_effect/buff/song/intellectual_interval
	name = "Intellectual Interval"
	desc = "This song is soft and clinical. My mind feels clearer, given room to think."
	icon_state = "buff"

/datum/status_effect/buff/song/intellectual_interval
	id = "intellectual_song"
	alert_type = /atom/movable/screen/alert/status_effect/buff/song/intellectual_interval
	duration = 15 SECONDS
	effectedstats = list(STATKEY_INT = 2)

/datum/status_effect/buff/song/intellectual_interval/full
	effectedstats = list(STATKEY_INT = 3)

/datum/status_effect/buff/song/intellectual_interval/full/vaquero
	effectedstats = list(STATKEY_INT = 4)

/datum/action/cooldown/spell/song/fervor_song
	name = "Fervorous Fantasia"
	desc = "Inspire the rhythm of battle, sharpening your allies' senses in combat!"
	button_icon_state = "bardsong_t2_base"
	invocations = list("%CASTER plays a bombastic, rhythmic march! The world feels grounded!")
	song_effect = /datum/status_effect/buff/playing_melody/fervor

/datum/status_effect/buff/playing_melody/fervor
	effect = /obj/effect/temp_visual/songs/inspiration_bardsongt2
	buff_to_apply = /datum/status_effect/buff/song/fervor
	buff_to_apply_full = /datum/status_effect/buff/song/fervor/full
	buff_to_apply_full_vaquero = /datum/status_effect/buff/song/fervor/full/vaquero

#define FERVOR_FILTER "fervor_glow"

/atom/movable/screen/alert/status_effect/buff/song/fervor
	name = "Musical Fervor"
	desc = "Musical assistance guides my hands."
	icon_state = "buff"

/datum/status_effect/buff/song/fervor
	var/outline_colour = "#f58e2d"
	id = "fervor_song"
	alert_type = /atom/movable/screen/alert/status_effect/buff/song/fervor
	duration = 15 SECONDS
	effectedstats = list(STATKEY_PER = 2)

/datum/status_effect/buff/song/fervor/full
	effectedstats = list(STATKEY_PER = 3)

/datum/status_effect/buff/song/fervor/full/vaquero
	effectedstats = list(STATKEY_PER = 4)

/datum/status_effect/buff/song/fervor/on_apply()
	. = ..()
	var/filter = owner.get_filter(FERVOR_FILTER)
	if (!filter)
		owner.add_filter(FERVOR_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 50, "size" = 1))
	to_chat(owner, span_warning("I feel as if I truly understand combat! This is a tune worth fighting for!"))

/datum/status_effect/buff/song/fervor/on_remove()
	. = ..()
	to_chat(owner, span_warning("The buzzing in my head softens, as does my adrenaline."))
	owner.remove_filter(FERVOR_FILTER)

#undef FERVOR_FILTER

/datum/action/cooldown/spell/song/rejuvenation_song
	name = "Healing Hymn"
	desc = "Recuperate your allies' bodies with your song! Refills health slowly over time!"
	button_icon_state = "melody_t3_base"
	invocations = list("%CASTER plays a beautiful, stirring song. The world around them becomes more vivid.")
	song_effect = /datum/status_effect/buff/playing_melody/rejuvenation

/datum/status_effect/buff/playing_melody/rejuvenation
	effect = /obj/effect/temp_visual/songs/inspiration_melodyt3
	buff_to_apply = /datum/status_effect/buff/healing/rejuvenationsong
	buff_to_apply_full = /datum/status_effect/buff/healing/rejuvenationsong/full
	buff_to_apply_full_vaquero = /datum/status_effect/buff/healing/rejuvenationsong/full/vaquero

/datum/status_effect/buff/healing/rejuvenationsong
	id = "rejuvination_song"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing
	duration = 15 SECONDS
	healing_on_tick = 0.6 // Lesser bard (66%)
	outline_colour = "#c92f2f"
	effectedstats = list(STATKEY_CON = BARD_STAT_LESSER)

/datum/status_effect/buff/healing/rejuvenationsong/full
	healing_on_tick = 1 // Full bard (100%)
	effectedstats = list(STATKEY_CON = BARD_STAT_FULL)

/datum/status_effect/buff/healing/rejuvenationsong/full/vaquero
	healing_on_tick = 1.5 //Vaquero
	effectedstats = list(STATKEY_CON = BARD_STAT_FULL)

/datum/status_effect/buff/healing/rejuvenationsong/on_apply()
	. = ..()
	for(var/S in effectedstats)
		if(effectedstats[S] < 0)	//We only care about negative bonuses here
			if((owner.get_stat(S) + effectedstats[S]) < 1)	//The status effect would reduce our stats beyond the limit of !1! Not 0.
				for(var/i in 1 to abs(effectedstats[S]))
					if((owner.get_stat(S) + (effectedstats[S] + i)) == 1)	//We keep incrementing the status effect until it will reduce it to 1.
						effectedstats[S] = (effectedstats[S] + i)
						break
		else
			if((owner.get_stat(S) + effectedstats[S]) > 20)	//We check for overflow as well.
				effectedstats[S] = 20 - owner.get_stat(S)
		owner.change_stat(S, effectedstats[S])
	return TRUE

/datum/status_effect/buff/healing/rejuvenationsong/on_remove() //Called whenever the buff expires or is removed; do note that at the point this is called, it is out of the owner's status_effects but owner is not yet null
	. = ..()
	for(var/S in effectedstats)
		owner.change_stat(S, -(effectedstats[S]))
	if(mob_effect)
		owner.clear_overhead_indicator(mob_effect, mob_effect_layer)

/datum/status_effect/buff/healing/rejuvenationsong/be_replaced()
	. = ..()
	for(var/S in effectedstats)
		owner.change_stat(S, -(effectedstats[S]))
	owner.clear_alert(id)

	if(owner)
		LAZYREMOVE(owner.status_effects, src)
		if(owner.status_effects_by_id && owner.status_effects_by_id[id] == src)
			owner.status_effects_by_id -= id
		owner = null

	qdel(src)


/datum/status_effect/buff/healing/rejuvenationsong/tick()
	if(HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	H.color = "#660759"
	var/list/wCount = owner.get_wounds()
	var/bleeding = owner.bleed_rate > 1 ? TRUE : FALSE
	if(owner.blood_volume < BLOOD_VOLUME_OKAY && bleeding)
		owner.blood_volume = min(owner.blood_volume + (healing_on_tick + 1), BLOOD_VOLUME_OKAY)
	if(wCount.len > 0)
		owner.heal_wounds(healing_on_tick, list(/datum/wound/slash, /datum/wound/puncture, /datum/wound/puncture/small, /datum/wound/dynamic/puncture, /datum/wound/bite, /datum/wound/bruise))
		owner.update_damage_overlays()
	if(bleeding)
		owner.adjustOxyLoss(-healing_on_tick, 0)
	owner.adjustBruteLoss(-healing_on_tick, 0)
	owner.adjustFireLoss(-healing_on_tick, 0)
	owner.adjustToxLoss(-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -healing_on_tick)
	owner.adjustCloneLoss(-healing_on_tick, 0)

/datum/action/cooldown/spell/song/recovery_song
	name = "Resting Rhapsody"
	desc = "Recuperate your allies' spirits with your song! Refills stamina over time!"
	button_icon_state = "melody_t2_base"
	invocations = list("%CASTER plays a gentle-yet-refreshing tune. The nearby air clears.")
	song_effect = /datum/status_effect/buff/playing_melody/recovery

/datum/status_effect/buff/playing_melody/recovery
	effect = /obj/effect/temp_visual/songs/inspiration_melodyt2
	buff_to_apply = /datum/status_effect/buff/song/recovery
	buff_to_apply_full = /datum/status_effect/buff/song/recovery/full
	buff_to_apply_full_vaquero = /datum/status_effect/buff/song/recovery/full/vaquero

/atom/movable/screen/alert/status_effect/buff/song/recovery
	name = "Musical Recovery"
	desc = "I breathe deeply. This melody refreshes me - I could run for hours."
	icon_state = "buff"

/datum/status_effect/buff/song/recovery
	id = "recovery_song"
	alert_type = /atom/movable/screen/alert/status_effect/buff/song/recovery
	duration = 15 SECONDS
	var/stamina_recovery = -4 // Lesser bard (66% of 6)

/datum/status_effect/buff/song/recovery/full
	stamina_recovery = -6 // Full bard (100%)

/datum/status_effect/buff/song/recovery/full/vaquero
	stamina_recovery = -7 // Vaquero

/datum/status_effect/buff/song/recovery/tick()
	owner.stamina_add(stamina_recovery)
