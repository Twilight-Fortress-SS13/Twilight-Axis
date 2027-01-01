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

// TA ADDITION START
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

// TA ADDITION END

/datum/status_effect/buff/healing/rejuvenationsong/tick()
	if(HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	H.color = "#660759"
	var/list/wCount = owner.get_wounds()
	var/bleeding = owner.bleed_rate > 1 ? TRUE : FALSE
	if(owner.blood_volume < BLOOD_VOLUME_OKAY && !bleeding)
		owner.blood_volume = min(owner.blood_volume + (healing_on_tick + 1), BLOOD_VOLUME_OKAY)
	if(wCount.len > 0)
		owner.heal_wounds(healing_on_tick, list(/datum/wound/slash, /datum/wound/dynamic/slash, /datum/wound/puncture, /datum/wound/dynamic/puncture, /datum/wound/bite, /datum/wound/bruise)) //TA EDIT, Оно должно было лечить НО НЕ ЛЕЧИЛО... из за динамик ваундов
		owner.update_damage_overlays()
	if(!bleeding)
		owner.adjustOxyLoss(-healing_on_tick, 0)
	owner.adjustBruteLoss(-healing_on_tick, 0)
	owner.adjustFireLoss(-healing_on_tick, 0)
	owner.adjustToxLoss(-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -healing_on_tick)
	owner.adjustCloneLoss(-healing_on_tick, 0)
