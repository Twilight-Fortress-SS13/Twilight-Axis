/datum/voicepack/male/moth/get_sound(soundin, modifiers)
	var/used
	switch(soundin)
		if("deathgurgle")
			used = pick('sound/vo/moth/moth_death.ogg')
		if("firescream")
			used = pick('sound/vo/moth/moth_scream.ogg')
		if("pain")
			used = list('sound/vo/male/elf/pain (1).ogg','sound/vo/male/elf/pain (2).ogg','sound/vo/male/elf/pain (3).ogg')
		if("painscream")
			used = pick('sound/vo/moth/moth_scream.ogg')
		if("scream")
			used = pick('sound/vo/moth/moth_scream.ogg')
		if("laugh")
			used = list('sound/vo/moth/moth_laugh1.ogg')
		if("huh") //TA EDIT
			used = pick('modular_twilight_axis/sound/misc/vo/moth/moth_a.ogg')
		if("squeak") // TA EDIT
			used = list('modular_twilight_axis/sound/misc/vo/moth/moth_squeak.ogg', 'modular_twilight_axis/sound/misc/vo/moth/moth_squeak2.ogg')
		if("hiss") // TA EDIT
			used = pick('modular_twilight_axis/sound/misc/vo/moth/moth_hiss.ogg')
		if("mhappy") //TA EDIT
			used = list('modular_twilight_axis/sound/misc/vo/moth/mothsqueak.ogg')
		if("msaddly") //TA EDIT
			used = list('modular_twilight_axis/sound/misc/vo/moth/moth_bwa.ogg')
	if(!used) //we haven't found a racial specific sound so use generic
		used = ..(soundin)
	return used

/datum/voicepack/female/moth/get_sound(soundin, modifiers)
	var/used
	switch(soundin)
		if("deathgurgle")
			used = pick('sound/vo/moth/moth_death.ogg')
		if("firescream")
			used = pick('sound/vo/moth/moth_scream.ogg')
		if("pain")
			used = pick('sound/vo/female/elf/pain (1).ogg','sound/vo/female/elf/pain (2).ogg','sound/vo/female/elf/pain (3).ogg','sound/vo/female/elf/pain (4).ogg')
		if("painscream")
			used = pick('sound/vo/moth/moth_scream.ogg')
		if("scream")
			used = pick('sound/vo/moth/moth_scream.ogg')
		if("hmm")
			used = list('sound/vo/female/elf/hmm (1).ogg','sound/vo/female/elf/hmm (2).ogg')
		if("laugh")
			used = list('sound/vo/moth/moth_laugh1.ogg')
		if("huh") //TA EDIT
			used = pick('modular_twilight_axis/sound/misc/vo/moth/moth_a.ogg')
		if("squeak") // TA EDIT
			used = list('modular_twilight_axis/sound/misc/vo/moth/moth_squeak.ogg', 'modular_twilight_axis/sound/misc/vo/moth/moth_squeak2.ogg')
		if("hiss") // TA EDIT
			used = pick('modular_twilight_axis/sound/misc/vo/moth/moth_hiss.ogg')
		if("mhappy") //TA EDIT
			used = list('modular_twilight_axis/sound/misc/vo/moth/mothsqueak.ogg')
		if("msaddly") //TA EDIT
			used = list('modular_twilight_axis/sound/misc/vo/moth/moth_bwa.ogg')

	if(!used) //we haven't found a racial specific sound so use generic
		used = ..(soundin)
	return used
