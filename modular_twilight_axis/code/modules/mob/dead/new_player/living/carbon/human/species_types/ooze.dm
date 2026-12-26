/obj/item/organ/tongue/wild_tongue/ooze
	emote_verbs = list(
	/mob/living/carbon/human/proc/emote_meow,
	/mob/living/proc/emote_mrrp,
	/mob/living/carbon/human/proc/emote_caw,
	/mob/living/carbon/human/proc/emote_peep,
	/mob/living/carbon/human/proc/emote_hoot,
	/mob/living/proc/emote_squeak,
	/mob/living/proc/emote_hiss,
	/mob/living/carbon/human/proc/emote_phiss,
	/mob/living/carbon/human/proc/emote_roar,
	/mob/living/carbon/human/proc/emote_howl,
	/mob/living/carbon/human/proc/emote_cackle,
	/mob/living/carbon/human/proc/emote_whine,
	/mob/living/carbon/human/proc/emote_fwhine,
	/mob/living/carbon/human/proc/emote_snort,
	/mob/living/carbon/human/proc/emote_oink,
	/mob/living/carbon/human/proc/emote_trill,
	/mob/living/carbon/human/proc/emote_purr,
	/mob/living/carbon/human/proc/emote_moo,
	/mob/living/carbon/human/proc/emote_bark,
	/mob/living/carbon/human/proc/emote_growl,
	/mob/living/proc/emote_prbt,
	/mob/living/carbon/human/proc/emote_bleat,
	/mob/living/carbon/human/proc/emote_chitter,
	/mob/living/carbon/human/proc/emote_flutter,
	/mob/living/carbon/human/proc/emote_yip,
	/mob/living/carbon/human/proc/emote_lizard_bellow,
	/mob/living/carbon/human/proc/emote_lizard_hiss,
	/mob/living/carbon/human/proc/emote_lizard_squeal,
	/mob/living/carbon/human/proc/emote_lizard_thump,
	/mob/living/carbon/human/proc/emote_lmeow,
	/mob/living/carbon/human/proc/emote_cpurr,
	/mob/living/carbon/human/proc/emote_squish,
	/mob/living/carbon/human/proc/emote_bubbling
	)

/datum/voicepack/male/ooze/get_sound(soundin, modifiers)
	var/used
	switch(soundin)
		if("firescream")
			used = pick('modular_twilight_axis/sound/misc/vo/ooze/slime_scream_m2.ogg')
		if("pain")
			used = list('modular_twilight_axis/sound/misc/vo/ooze/slime_scream_m2.ogg')
		if("painscream")
			used = pick('modular_twilight_axis/sound/misc/vo/ooze/slime_scream_m2.ogg')
		if("scream")
			used = pick('modular_twilight_axis/sound/misc/vo/ooze/scream_jelly_m1.ogg')
		if("laugh")
			used = list('modular_twilight_axis/sound/misc/vo/ooze/manlaugh1.ogg', 'modular_twilight_axis/sound/misc/vo/ooze/manlaugh2.ogg')
		if("chuckle")
			used = list('modular_twilight_axis/sound/misc/vo/ooze/nyahehe.ogg')
	if(!used)
		used = ..(soundin)
	return used

/datum/voicepack/female/ooze/get_sound(soundin, modifiers)
	var/used
	switch(soundin)
		if("firescream")
			used = pick('modular_twilight_axis/sound/misc/vo/ooze/scream_jelly_f2.ogg')
		if("pain")
			used = pick('modular_twilight_axis/sound/misc/vo/ooze/slime_scream_f1.ogg')
		if("painscream")
			used = pick('modular_twilight_axis/sound/misc/vo/ooze/scream_jelly_f2.ogg')
		if("scream")
			used = pick('modular_twilight_axis/sound/misc/vo/ooze/slime_scream_f1.ogg')
		if("hmm")
			used = list('sound/vo/female/elf/hmm (1).ogg','sound/vo/female/elf/hmm (2).ogg')
		if("laugh")
			used = pick('modular_twilight_axis/sound/misc/vo/ooze/womanlaugh.ogg')
		if("chuckle")
			used = list('modular_twilight_axis/sound/misc/vo/ooze/nyahaha1.ogg', 'modular_twilight_axis/sound/misc/vo/ooze/nyahaha2.ogg')

	if(!used)
		used = ..(soundin)
	return used

