/mob/living/carbon/human/proc/on_examine_face(mob/living/carbon/human/user)
	if(!istype(user))
		return
	if(user.mind && src.client)
		user.mind.i_know_person(src)
	if(user.has_flaw(/datum/charflaw/paranoid))	//The weak should fear the strong..
		if((STASTR - user.STASTR) > 1 && !has_flaw(/datum/charflaw/paranoid))
			user.add_stress(/datum/stressevent/parastr)
	if(HAS_TRAIT(user, TRAIT_JESTERPHOBIA) && job == "Jester")
		user.add_stress(/datum/stressevent/jesterphobia)
	if(HAS_TRAIT(src, TRAIT_BEAUTIFUL) && user != src)
		user.add_stress(/datum/stressevent/beautiful)
	if(HAS_TRAIT(src, TRAIT_UNSEEMLY) && user != src)
		if(!HAS_TRAIT(user, TRAIT_UNSEEMLY))
			user.add_stress(/datum/stressevent/unseemly)
	if(HAS_TRAIT(src, TRAIT_LEPROSY) && user != src)
		user.add_stress(/datum/stressevent/leprosy)
	if(HAS_TRAIT(user, TRAIT_XYLIX) && !user.has_status_effect(/datum/status_effect/buff/xylix_joy) && user.has_stress_event(/datum/stressevent/beautiful))
		user.apply_status_effect(/datum/status_effect/buff/xylix_joy)
		to_chat(user, span_info("Their beauty brings a smile to my face, and fortune to my steps!"))

/mob/living/carbon/human/examine(mob/user)
	. = list()
	var/top_examine = user.client?.prefs?.top_examine
	if(!top_examine)
		. += span_info("ø ------------ ø")
	var/observer_privilege = isobserver(user)
	var/t_He = p_they(TRUE)
	var/t_his = p_their()
	var/t_has = p_have()
	var/t_is = p_are()
	var/obscure_name = FALSE
	var/race_name = "<a href='?src=[REF(src)];species_lore=1'><u>[dna.species.race_title || dna.species.name]</u></A> "
	var/origin_name = "<a href='?src=[REF(src)];origin_lore=1'><u>[dna.species.origin]</u></A>"
	var/datum/antagonist/maniac/maniac = user.mind?.has_antag_datum(/datum/antagonist/maniac) // TA EDIT START
	var/datum/antagonist/zombie/zombie = user.mind?.has_antag_datum(/datum/antagonist/zombie)
	var/datum/antagonist/skeleton/skeleton = mind?.has_antag_datum(/datum/antagonist/skeleton)
	var/datum/antagonist/lich/lich = mind?.has_antag_datum(/datum/antagonist/lich)
	if(maniac && user != src && !isobserver(user))
		race_name = "disgusting pig"
	if(zombie && user != src && !isobserver(user))
		race_name = span_boldred("[pick("Shambling Thing", "Taut Thing", "Decrepit Thing", "Wyrd thing", "UHHHHHHH...", "Something", "Walking Thing", "Decaying Thing")]")
		origin_name = "[pick("what..", "huh..", "remember..", "home..", "hell..", "heaven..", "where..", "here..", "somewhere..", "where am I..")]"
	if(skeleton && !lich)
		race_name = span_boldred("[pick("Shambling Skeleton", "Ancient Skeleton", "Taut Skeleton", "Decrepit Skeleton")]")
	if(lich)
		race_name = span_boldred("[pick("Ancient Skeleton", "Unnatural Skeleton", "Decrepit Skeleton")]") // TA EDIT END

	var/m1 = "[t_He] [t_is]"
	var/m2 = "[t_his]"
	var/m3 = "[t_He] [t_has]"
	if(user == src)
		m1 = "I am"
		m2 = "my"
		m3 = "I have"

	if(isliving(user))
		var/mob/living/L = user
		if(HAS_TRAIT(L, TRAIT_PROSOPAGNOSIA))
			obscure_name = TRUE

	var/static/list/unknown_names = list(
		"Unknown",
		"Unknown Man",
		"Unknown Woman",
	)
	if(get_face_name("U") != get_unmasked_name()) // 'U' is an impossible name to actually enter; thus, setting that as the default will properly differentiate between having the name 'Unknown' and being masked
		obscure_name = TRUE

	if(observer_privilege)
		obscure_name = FALSE

	if(top_examine)
		. += generate_main_examine_body(user, m1, m2, m3, obscure_name, race_name, origin_name, observer_privilege, unknown_names)

	if(!HAS_TRAIT(src, TRAIT_DETACHED) && has_status_effect(/datum/status_effect/debuff/emberwine))	// TA EDIT
		. += "<span style='color: #ff80b5;'>[m1] looking horny.</span>"	// TA EDIT

	if(user != src && !HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS) && HAS_TRAIT(user, TRAIT_ANTHRAXI))	// TA EDIT START
		if(HAS_TRAIT(src, TRAIT_VAMPBITE) && HAS_TRAIT(src, TRAIT_BLOODRAIDER))
			if(isdarkelf(src))
				. += span_alert("A blood-drinker. Our craft, bent into a thing that thirsts. I do not care for it.")
				user.add_stress(/datum/stressevent/anthraxi_bloodraider)
			else
				. += span_redtext("A surface-dweller, drinking blood and carrying a weapon forged in our depths. Defiler.")
				user.add_stress(/datum/stressevent/anthraxi_bloodraider_outsider) // TA EDIT END

	if(user != src && HAS_TRAIT(user, TRAIT_MATTHIOS_EYES) && !HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
		var/atom/item = get_most_expensive()
		if(item)
			. += span_notice("You get the feeling [src]'s most valuable possession is \a [item].")
		var/mammonsonperson = get_mammons_in_atom(src)
		var/mammonsinbank = SStreasury.get_balance(src)
		var/totalvalue = mammonsonperson + mammonsinbank
		if(totalvalue && HAS_TRAIT(user, TRAIT_GILDED_SIGHT))
			. += span_notice("They carry [mammonsonperson] mammons, with [format_mammon(mammonsinbank)] stored away, totaling [format_mammon(totalvalue)].")
		else if(mammonsonperson && mammonsonperson >= 100)
			. += span_notice("They carry about [mammonsonperson] mammons with them.")
	var/obscured = check_obscured_slots()
	var/skipface = (wear_mask && (wear_mask.flags_inv & HIDEFACE)) || (head && (head.flags_inv & HIDEFACE))
	if(HAS_TRAIT(user, TRAIT_ROYALSERVANT))
		var/datum/job/our_job = SSjob.name_occupations[job]
		if(is_type_in_list(our_job, list(/datum/job/roguetown/lord, /datum/job/roguetown/lady, /datum/job/roguetown/exlady, /datum/job/roguetown/prince)))
			var/list/tastes = list()
			if(favorite_cuisine)
				tastes += "[culinary_flag_name(GLOB.culinary_cuisines, favorite_cuisine)] cuisine"
			if(favorite_dish)
				tastes += culinary_flag_name(GLOB.culinary_dishes, favorite_dish)
			if(favorite_drink)
				tastes += culinary_flag_name(GLOB.culinary_drinks, favorite_drink)
			if(length(tastes))
				. += span_notice("They have a taste for [english_list(tastes)].")

	var/is_stupid = FALSE
	var/is_smart = FALSE
	var/is_normal = FALSE
	var/guarded = FALSE
	if(ishuman(user))
		var/mob/living/carbon/human/H = user

		if(HAS_TRAIT(H, TRAIT_INTELLECTUAL) || H.get_skill_level(H, /datum/skill/craft/blacksmithing) >= SKILL_EXP_EXPERT)
			is_smart = TRUE
		if(((H?.STAINT - 10) + round((H?.STAPER - 10) / 2) + H.get_skill_level(/datum/skill/misc/reading)) < 0 && !is_smart)
			is_stupid = TRUE
		if(((H?.STAINT - 10) + (H?.STAPER - 10) + H.get_skill_level(/datum/skill/misc/reading)) >= 5)
			is_normal = TRUE

		if(user != src)
			if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
				guarded = TRUE

	if(HAS_TRAIT(user, TRAIT_DEADITE) && !HAS_TRAIT(src, TRAIT_ZOMBIE_IMMUNE) && src.stat != DEAD) // TA EDIT
		. += span_cult(pick("KILL IT. KILL IT", "FLESH. HUNGER.", "KILL. CONSUME.", "CONSUME.", "CLAW. BITE. KILL.", "EAT. FLESH. HUNGER.", "KILL THE RASPING THING.", "HUNGER.", "EAT IT.", "MUST HAVE FLESH.")) // TA EDIT

	if(user != src)
		var/datum/mind/Umind = user.mind
		if(Umind && mind)
			for(var/datum/antagonist/aD in mind.antag_datums)
				for(var/datum/antagonist/bD in Umind.antag_datums)
					var/shit = bD.examine_friendorfoe(aD,user,src)
					if(shit)
						. += shit
		if(user.mind?.has_antag_datum(/datum/antagonist/vampire) || user.mind?.has_antag_datum(/datum/antagonist/vampire))
			. += span_userdanger("<a href='?src=[REF(src)];task=bloodpoolinfo;'>Vitae: [(mind && !clan) ? (bloodpool * CLIENT_VITAE_MULTIPLIER) : bloodpool]; Blood: [blood_volume]</a>")

	/*if(SSmapping.config.map_name == "Desert Town")
		var/species_origin = src.dna?.species?.origin
		var/mob/living/carbon/human/H_user = ishuman(user) ? user : null
		var/user_origin = H_user?.dna?.species?.origin
			var/user_is_lg = H_user.mind?.has_antag_datum(/datum/antagonist/bandit/lost_grenzel) // Lost Grenzel comment
			var/target_is_lg = mind?.has_antag_datum(/datum/antagonist/bandit/lost_grenzel)

			if(user_is_lg && species_origin == "Grenzelhoft" && !target_is_lg)
				. += span_userdanger("<b>ПОДЛЫЙ ПРЕДАТЕЛЬ!</b>")
			if(target_is_lg && user_origin == "Grenzelhoft" && !user_is_lg)
				. += span_userdanger("<b>ОБЕЗУМЕВШИЙ В ПЕСКАХ!</b>")
		if(mind?.has_antag_datum(/datum/antagonist/bandit/lost_grenzel) && !HAS_TRAIT(user, TRAIT_OUTLANDER))
			. += span_userdanger("<b>НАЛЁТНИЧЕСКАЯ МРАЗЬ, ДЕТОУБИЙЦА!</b>")*/ // Lost Grenzel comment


	if(is_npc(src) && src.stat == CONSCIOUS) //NPCs always show up if they're mindless.
		. += span_warning("[src]'s hollow expression is filled with mindless anger!")

	if(wear_shirt && !(SLOT_SHIRT in obscured))
		var/str = "[m3] [wear_shirt.generate_tooltip(wear_shirt.get_examine_string(user), user)]. " // TA EDIT
		str += "[wear_shirt.integrity_check(is_smart, guarded)]"
		if(is_stupid)
			str = "[m3] some kind of shirt!"
		. += str

	if(wear_pants && !(SLOT_PANTS in obscured))
		var/accessory_msg
		if(istype(wear_pants, /obj/item/clothing/under))
			var/obj/item/clothing/under/U = wear_pants
			if(U.attached_accessory)
				accessory_msg += " with [icon2html(U.attached_accessory, user)] \a [U.attached_accessory]"
		var/str = "[m3] [wear_pants.generate_tooltip(wear_pants.get_examine_string(user), user)][accessory_msg]. " // TA EDIT
		str += wear_pants.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] a pair of some pants! "
		. += str

	if(head && !(SLOT_HEAD in obscured))
		var/str = "[m3] [head.generate_tooltip(head.get_examine_string(user), user)] on [m2] head. " // TA EDIT
		str += head.integrity_check(is_smart)
		if(is_stupid)
			if(istype(head,/obj/item/clothing/head/roguetown/helmet))
				str = "[m3] some kinda helmet!"
			else
				str = "[m3] some kinda hat!"
		. += str

	if(wear_armor && !(SLOT_ARMOR in obscured))
		var/str = "[m3] [wear_armor.generate_tooltip(wear_armor.get_examine_string(user), user)]. " // TA EDIT
		str += wear_armor.integrity_check(is_smart, guarded)
		if (is_stupid)
			if(istype(wear_armor, /obj/item/clothing/suit/roguetown/armor))
				var/obj/item/clothing/suit/roguetown/armor/examined_armor = wear_armor
				switch(examined_armor.armor_class)
					if(ARMOR_CLASS_LIGHT)
						str = "[m3] some flimsy leathers!"
					if(ARMOR_CLASS_MEDIUM)
						if(!HAS_TRAIT(user, TRAIT_MEDIUMARMOR))
							str = "[m3] some metal and leather!"
					if(ARMOR_CLASS_HEAVY)
						if(!HAS_TRAIT(user, TRAIT_HEAVYARMOR))
							str = "[m3] some heavy metal stuff!"
		. += str
		if(s_store && !(SLOT_S_STORE in obscured))
			if(is_normal || is_smart)
				. += "[m1] carrying [get_item_examine_label(s_store, user)] on [m2] [wear_armor.name]."

	if(cloak && !(SLOT_CLOAK in obscured))
		var/str
		if(istype(cloak, /obj/item/clothing))
			var/obj/item/clothing/CL = cloak
			str = "[m3] [CL.generate_tooltip(CL.get_examine_string(user), user)] on [m2] shoulders. " // TA EDIT
		else
			str = "[m3] [cloak.get_examine_string(user)] on [m2] shoulders. "
		str += cloak.integrity_check(is_smart, guarded)
		if (is_stupid)
			if(!istype(cloak, /obj/item/clothing/cloak/tabard/stabard) && user.get_skill_level(/datum/skill/misc/reading) == 0)
				str = "[m3] some kinda clothy thing on [m2] shoulders!"
		. += str

	if(backr && !(SLOT_BACK_R in obscured))
		var/str = "[m3] [get_item_examine_label(backr, user)] on [m2] back. "
		str += backr.integrity_check(is_smart, guarded)
		. += str

	if(backl && !(SLOT_BACK_L in obscured))
		var/str = "[m3] [get_item_examine_label(backl, user)] on [m2] back. "
		str += backl.integrity_check(is_smart, guarded)
		. += str


	// Knotted effect message
	if(has_status_effect(/datum/status_effect/knot_tied))
		. += span_warning("A knot is locked inside them. They're being pulled around like a pet.")

	// ERP: coating + active partner (hidden-mode aware)
	var/datum/erp_controller/erpC = SSerp?.get_controller_for(src)
	var/erp_hidden = erpC?.hidden_mode
	var/close_enough = Adjacent(user)
	var/can_see_hidden = observer_privilege || close_enough || (user == src)
	if(erpC)
		var/mob/living/partner_mob = erpC._get_partner_effect_mob()
		if(partner_mob && partner_mob != src && erpC.has_active_actions())
			if(erp_hidden)
				if(can_see_hidden)
					. += span_warning("[m1] сплетается с [partner_mob].")
			else
				if(user != src && isliving(user))
					var/mob/living/L = user
					. += (L.STAPER >= 8 && L.STAINT >= 5) ? span_aiprivradio("[m1] сплетается с [partner_mob].") : span_warning("[m1] сплетается с кем-то...")
				else
					. += span_aiprivradio("[m1] сплетается с [partner_mob].")

	if(can_see_hidden)
		var/datum/status_effect/erp_coating/groin/G = null
		if(observer_privilege || get_location_accessible(src, BODY_ZONE_PRECISE_GROIN, skipundies = TRUE))
			G = has_status_effect(/datum/status_effect/erp_coating/groin)

		var/datum/status_effect/erp_coating/chest/CH = null
		if(observer_privilege || get_location_accessible(src, BODY_ZONE_CHEST, skipundies = TRUE))
			CH = has_status_effect(/datum/status_effect/erp_coating/chest)

		var/datum/status_effect/erp_coating/face/B = has_status_effect(/datum/status_effect/erp_coating/face)
		if(G)
			var/txt = !G.has_dried_up ? "имеет влажные стекающие следы выделений на паху" : "имеет влажные подсыхающие следы выделений на паху"
			if(user != src && isliving(user))
				var/mob/living/L = user
				. += (L.STAPER >= 8 && L.STAINT >= 5) ? span_aiprivradio("[m1] [txt].") : span_warning("[m1] выглядит грязно в районе паха.")
			else
				. += span_aiprivradio("[m1] [txt].")

		if(CH)
			var/txt = !CH.has_dried_up ? "имеет влажные следы выделений на груди" : "имеет подсохшие выделения на груди"
			if(user != src && isliving(user))
				var/mob/living/L = user
				. += (L.STAPER >= 8 && L.STAINT >= 5) ? span_aiprivradio("[m1] [txt].") : span_warning("[m1] имеет чем-то запачканную грудь.")
			else
				. += span_aiprivradio("[m1] [txt].")

		if(B)
			var/txt = !B.has_dried_up ? "блестит влажными выделениями" : "имеет сухие следы выделений на лице"
			if(user != src && isliving(user))
				var/mob/living/L = user
				. += (L.STAPER >= 8 && L.STAINT >= 5) ? span_aiprivradio("[m1] [txt].") : span_warning("[m1] выглядит грязно.")
			else
				. += span_aiprivradio("[m1] [txt].")

	//Hands
	for(var/obj/item/I in held_items)
		if(!(I.item_flags & ABSTRACT) && !(I.item_flags & INHANDS_INVISIBLE))
			var/str = "[m1] holding [get_item_examine_label(I, user)] in [m2] [get_held_index_name(get_held_index_of_item(I))]. "
			str += I.integrity_check(is_smart, guarded)
			. += str

	var/datum/component/forensics/FR = GetComponent(/datum/component/forensics)
	if(gloves && !(SLOT_GLOVES in obscured))
		var/str = "[m3] [gloves.generate_tooltip(gloves.get_examine_string(user), user)] on [m2] hands. " // TA EDIT
		str += gloves.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] a pair of gloves of some kind!"
		. += str
	else if(FR && length(FR.blood_DNA))
		var/hand_number = get_num_arms(FALSE)
		if(hand_number)
			if(is_stupid)
				. += "[m3] got weird hands! They don't look right!"
			else
				. += "[m3][hand_number > 1 ? "" : " a"] <span class='bloody'>blood-stained</span> hand[hand_number > 1 ? "s" : ""]!"

	if(belt && !(SLOT_BELT in obscured))
		var/str = "[m3] [get_item_examine_label(belt, user)] about [m2] waist. "
		str += belt.integrity_check(is_smart, guarded)
		. += str

	if(beltr && !(SLOT_BELT_R in obscured))
		var/str = "[m3] [get_item_examine_label(beltr, user)] on [m2] belt. "
		str += beltr.integrity_check(is_smart, guarded)
		. += str

	if(beltl && !(SLOT_BELT_L in obscured))
		var/str = "[m3] [get_item_examine_label(beltl, user)] on [m2] belt. "
		str += beltl.integrity_check(is_smart)
		. += str

	if(shoes && !(SLOT_SHOES in obscured))
		var/str = "[m3] [shoes.generate_tooltip(shoes.get_examine_string(user), user)] on [m2] feet. " // TA EDIT
		str += shoes.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] some shoes on [m2] feet!"
		. += str

	if(wear_mask && !(SLOT_WEAR_MASK in obscured))
		var/str = "[m3] [wear_mask.generate_tooltip(wear_mask.get_examine_string(user), user)] on [m2] face. " // TA EDIT
		str += wear_mask.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] some kinda thing on [m2] face!"
		. += str

	if(mouth && !(SLOT_MOUTH in obscured))
		var/str
		if(istype(mouth, /obj/item/clothing))
			var/obj/item/clothing/CM = mouth
			str = "[m3] [CM.generate_tooltip(CM.get_examine_string(user), user)] in [m2] mouth. " // TA EDIT
		else
			str = "[m3] [get_item_examine_label(mouth, user)] in [m2] mouth. "
		str += mouth.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] some kinda thing on [m2] mouth!"
		. += str

	if(wear_neck && !(SLOT_NECK in obscured))
		var/str = "[m3] [wear_neck.generate_tooltip(wear_neck.get_examine_string(user), user)] around [m2] neck. " // TA EDIT
		str += wear_neck.integrity_check(is_smart, guarded)
		if (is_stupid)
			str = "[m3] something on [m2] neck!"
		. += str

	if(!(SLOT_GLASSES in obscured))
		if(glasses)
			. += "[m3] [get_item_examine_label(glasses, user)] covering [m2] eyes."
		else if(eye_color == BLOODCULT_EYE)
			. += span_warning("<B>[m2] eyes are glowing an unnatural red!</B>")

	if(ears && !(SLOT_HEAD in obscured))
		. += "[m3] [get_item_examine_label(ears, user)] on [m2] ears."

	if(wear_ring && !(SLOT_RING in obscured))
		var/str = "[m3] [wear_ring.generate_tooltip(wear_ring.get_examine_string(user), user)] on [m2] hands. " // TA EDIT
		if(is_smart && istype(wear_ring, /obj/item/clothing/ring/active))
			var/obj/item/clothing/ring/active/AR = wear_ring
			if(AR.cooldowny)
				if(world.time < AR.cooldowny + AR.cdtime)
					str += span_warning("It cannot activate again, yet.")
				else
					str += span_warning("It is ready to use.")
		if(is_stupid)
			str = "[m3] some sort of ring!"
		. += str

	if(wear_wrists && !(SLOT_WRISTS in obscured))
		var/str = "[m3] [wear_wrists.generate_tooltip(wear_wrists.get_examine_string(user), user)] on [m2] wrists." // TA EDIT
		str += wear_wrists.integrity_check(is_smart, guarded)
		if (is_stupid)
			str = "[m3] something on [m2] wrists!"
		. += str

	if(istype(skin_armor, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward))
		var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/ward = skin_armor
		var/str = "[m3] <font color='[ward.ward_color]'>[ward.generate_tooltip(ward.get_examine_string(user), user)] shimmering around [user == src ? "me" : p_them()].</font>" // TA EDIT
		str += ward.integrity_check(is_smart, guarded)
		if (is_stupid)
			str = "[m3] some weird shiny thing!"
		. += str

	if(handcuffed)
		if(user == src)
			. += "<span class='warning'>[m1] tied up with \a [handcuffed]!</span>"
		else
			. += "<A href='?src=[REF(src)];item=[SLOT_HANDCUFFED]'><span class='warning'>[m1] tied up with \a [handcuffed]!</span></A>"

	if(legcuffed)
		. += "<A href='?src=[REF(src)];item=[SLOT_LEGCUFFED]'><span class='warning'>[m3] \a [legcuffed] around [m2] legs!</span></A>"

	var/datum/status_effect/bugged/effect = has_status_effect(/datum/status_effect/bugged)
	if(effect && HAS_TRAIT(user, TRAIT_INQUISITION))
		. += "<A href='?src=[REF(src)];item=[effect.device]'><span class='warning'>[m3] \a [effect.device] implanted.</span></A>"

	if(HAS_TRAIT(src, TRAIT_SILVER_BLESSED) && user.mind?.has_antag_datum(/datum/antagonist/vampire))
		. += span_redtext("SILVER-BLOODED...")


	var/showassess = FALSE
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(get_dist(src, H) <= ((2 + clamp(floor(((H.STAPER - 10))),-1, 4)) + HAS_TRAIT(user, TRAIT_INTELLECTUAL)))
			showassess = TRUE

	var/displayed_headshot
	var/datum/antagonist/vampire/headshot_vampire = src.mind?.has_antag_datum(/datum/antagonist/vampire)
	var/datum/antagonist/lich/headshot_lich = src.mind?.has_antag_datum(/datum/antagonist/lich)
	if(headshot_vampire && (!SEND_SIGNAL(src, COMSIG_DISGUISE_STATUS)) && !isnull(vampire_headshot_link))
		displayed_headshot = src.vampire_headshot_link
	else if(headshot_lich && !isnull(src.lich_headshot_link))
		displayed_headshot = src.lich_headshot_link
	else
		displayed_headshot = src.headshot_link

	var/headshot_text
	var/examine_links_text
	var/can_show_masked_identity = !obscure_name || client?.prefs?.masked_examine || observer_privilege

	if(can_show_masked_identity && (valid_headshot_link(src, displayed_headshot, TRUE)) && (user.client?.prefs.chatheadshot))
		headshot_text = span_info("[chat_headshot(displayed_headshot)]")

	if(headshot_text && top_examine)
		. += headshot_text

	var/medical_text = ""
	if(Adjacent(user))
		if(observer_privilege)
			var/static/list/check_zones = list(
				BODY_ZONE_HEAD,
				BODY_ZONE_CHEST,
				BODY_ZONE_R_ARM,
				BODY_ZONE_L_ARM,
				BODY_ZONE_R_LEG,
				BODY_ZONE_L_LEG,
			)
			for(var/zone in check_zones)
				var/obj/item/bodypart/bodypart = get_bodypart(zone)
				if(!bodypart)
					continue
				. += "<a href='?src=[REF(src)];inspect_limb=[zone]'>Inspect [parse_zone(zone)]</a>"
			. += "<a href='?src=[REF(src)];check_hb=1'>Check Heartbeat</a>"
		else
			var/checked_zone = check_zone(user.zone_selected)
			var/heartbeat
			if(!(mobility_flags & MOBILITY_STAND) && user != src && (user.zone_selected == BODY_ZONE_CHEST))
				heartbeat = "<a href='?src=[REF(src)];check_hb=1'>Listen to Heartbeat</a>"
			medical_text = "[heartbeat ? "[heartbeat] | " : ""]<a href='?src=[REF(src)];inspect_limb=[checked_zone]'>Inspect [parse_zone(checked_zone)]</a>"

	if(length(medical_text))
		. += medical_text

	if(can_show_masked_identity)
		var/list/examine_links = list()
		if(showassess)
			examine_links += "<a href='?src=[REF(src)];task=assess;'>Assess</a>"
		if(flavortext || displayed_headshot || ooc_notes)
			examine_links += "<a href='?src=[REF(src)];task=view_headshot;'>Examine closer</a>"
		if(length(rumour) || length(noble_gossip))
			if(!obscure_name || (obscure_name && client?.prefs.masked_examine) || observer_privilege)
				examine_links += "<a href='?src=[REF(src)];task=view_rumours_gossip;'>Recall Rumours & Gossip</a>"
		if(length(get_examine_secrets_for(user))) // TA EDIT
			examine_links += "<a href='?src=[REF(src)];task=view_secrets;'>Recall Secrets</a>" // TA EDIT
		if(length(examine_links))
			examine_links_text = jointext(examine_links, " | ")

	if(examine_links_text && top_examine)
		. += examine_links_text

	/// Rumours & Gossip
//	if(length(rumour) || length(noble_gossip)) TA EDIT START
//		if(!obscure_name || (obscure_name && client?.prefs.masked_examine) || observer_privilege)
//			. += "<a href='?src=[REF(src)];task=view_rumours_gossip;'>Recall Rumours & Gossip</a>" TA EDIT END



	//Gets encapsulated with a warning span
	var/list/msg = list()

	var/appears_dead = FALSE
	if(stat == DEAD || (HAS_TRAIT(src, TRAIT_FAKEDEATH)))
		appears_dead = TRUE

	var/temp = 0
	for(var/obj/item/bodypart/part as anything in bodyparts)
		if(part.max_damage)
			temp = max(temp, part.get_damage() / part.max_damage)
	if(!HAS_TRAIT(src, TRAIT_NOPAIN))
		temp = max(temp, get_complex_pain() / max(pain_threshold, 1))

	if (get_bodypart(BODY_ZONE_HEAD)?.grievously_wounded)
		msg += span_bloody("<b>[p_their(TRUE)] neck is a ghastly ruin of blood and bone, barely hanging on!</b>")

	if(!(user == src && src.hal_screwyhud == SCREWYHUD_HEALTHY))
		switch(temp)
			if(0.05 to 0.25)
				msg += "[m1] a little wounded."
			if(0.25 to 0.5)
				msg += "[m1] wounded."
			if(0.5 to CRIT_DISMEMBER_DAMAGE_THRESHOLD)
				msg += "<B>[m1] severely wounded.</B>"
			if(CRIT_DISMEMBER_DAMAGE_THRESHOLD to INFINITY)
				msg += span_danger("[m1] gravely wounded.")

	switch(blood_volume)
		if(-INFINITY to BLOOD_VOLUME_SURVIVE)
			msg += span_artery("<B>[m1] extremely pale and sickly.</B>")
		if(BLOOD_VOLUME_SURVIVE to BLOOD_VOLUME_BAD)
			msg += span_artery("<B>[m1] very pale.</B>")
		if(BLOOD_VOLUME_BAD to BLOOD_VOLUME_OKAY)
			msg += span_artery("[m1] pale.")
		if(BLOOD_VOLUME_OKAY to BLOOD_VOLUME_SAFE)
			msg += span_artery("[m1] a little pale.")

	var/bleed_rate = get_bleed_rate()
	if(bleed_rate)
		if(!is_stupid)
			bleed_rate *= get_bleed_mod() * physiology.bleed_mod
			var/wording = "gushing blood"
			switch(bleed_rate)
				if(0 to 1)
					wording = "bleeding slightly"
				if(1 to 3)
					wording = "bleeding"
				if(3 to 8)
					wording = "bleeding a lot"
				if(8 to 18)
					wording = "bleeding profusely"
			var/list/bleeding_limbs = list()
			var/static/list/bleed_zones = list(
				BODY_ZONE_HEAD,
				BODY_ZONE_CHEST,
				BODY_ZONE_R_ARM,
				BODY_ZONE_L_ARM,
				BODY_ZONE_R_LEG,
				BODY_ZONE_L_LEG,
			)
			for(var/bleed_zone in bleed_zones)
				var/obj/item/bodypart/bleeder = get_bodypart(bleed_zone)
				if(!bleeder?.get_bleed_rate() || (!observer_privilege && !get_location_accessible(src, bleeder.body_zone)))
					continue
				bleeding_limbs += parse_zone(bleeder.body_zone)
			if(length(bleeding_limbs))
				if(bleed_rate >= 3)
					msg += span_bloody("<B>[capitalize(m2)] [english_list(bleeding_limbs)] [bleeding_limbs.len > 1 ? "are" : "is"] [wording]!</B>")
				else
					msg += span_bloody("[capitalize(m2)] [english_list(bleeding_limbs)] [bleeding_limbs.len > 1 ? "are" : "is"] [wording]!")
			else
				if(bleed_rate >= 3)
					msg += span_bloody("<B>[m1] [wording]</B>!")
				else
					msg += span_bloody("[m1] [wording]!")
		else
			if(isliving(user))
				var/mob/living/M = user
				if(M.patron.type == /datum/patron/inhumen/graggar)
					msg += span_bloody("[m1] shedding lyfe's blood, exposing weakness!")
				else
					msg += span_bloody("[m1] letting out the red stuff!")

	var/missing_head = FALSE
	var/list/missing_limbs = list()
	for(var/missing_zone in get_missing_limbs())
		if(missing_zone == BODY_ZONE_HEAD)
			missing_head = TRUE
			if (isdullahan(src))
				var/datum/species/dullahan/user_species = dna.species
				if(user_species.headless && user != src && !isdullahan(user))
					user.add_stress(/datum/stressevent/headless)
		missing_limbs += parse_zone(missing_zone)

	if(length(missing_limbs))
		var/missing_limb_message = "<B>[capitalize(m2)] [english_list(missing_limbs)] [missing_limbs.len > 1 ? "are" : "is"] gone.</B>"
		if(missing_head)
			missing_limb_message = span_dead("[missing_limb_message]")
		else
			missing_limb_message = span_danger("[missing_limb_message]")
		msg += missing_limb_message

	// Brand marks
	for(var/obj/item/bodypart/BP in bodyparts)
		if(BP.brand_text)
			if(observer_privilege || get_location_accessible(src, BP.body_zone))
				msg += "<span class='warning' style='font-size: 1.15em;'>[m1] branded on [m2] [BP.name]: <b style='font-size: 1.3em; color: #c48e42;'>\"[uppertext(BP.brand_text)]\"</b></span>"
		//TA EDIT START
		if(BP.flesh_written_text)
			if(observer_privilege || get_location_accessible(src, BP.body_zone))
				msg += span_cultbigbold("[capitalize(m2)] [BP.name] has half-knit letters carved into it: [span_red(BP.flesh_written_text)]")
		//TA EDIT END
	//Grabbing
	if(pulledby && pulledby.grab_state)
		msg += "[m1] being grabbed by [pulledby]."

	if(nutrition < (NUTRITION_LEVEL_STARVING - 50))
		msg += "[m1] looking emaciated."

	if(HAS_TRAIT(user, TRAIT_EXTEROCEPTION))
		switch(nutrition)
			if(NUTRITION_LEVEL_HUNGRY to NUTRITION_LEVEL_FED)
				msg += "[m1] looking peckish."
			if(NUTRITION_LEVEL_STARVING to NUTRITION_LEVEL_HUNGRY)
				msg += "[m1] looking hungry."
			if(NUTRITION_LEVEL_STARVING-50 to NUTRITION_LEVEL_STARVING)
				msg += "[m1] looking starved."
		switch(hydration)
			if(HYDRATION_LEVEL_THIRSTY to HYDRATION_LEVEL_SMALLTHIRST)
				msg += "[m1] looking like [m2] mouth is dry."
			if(HYDRATION_LEVEL_DEHYDRATED to HYDRATION_LEVEL_THIRSTY)
				msg += "[m1] looking thirsty for a drink."
			if(0 to HYDRATION_LEVEL_DEHYDRATED)
				msg += "[m1] looking parched."

	if(has_status_effect(/datum/status_effect/fire_handler))
		msg += "[m1] covered in something flammable."
	if(has_status_effect(/datum/status_effect/fire_handler/wet_stacks))
		msg += "[m1] soaked."

	var/list/status_examines = status_effect_examines()
	if(length(status_examines))
		msg += status_examines

	if(islist(stun_absorption))
		for(var/i in stun_absorption)
			if(stun_absorption[i]["end_time"] > world.time && stun_absorption[i]["examine_message"])
				msg += "[m1][stun_absorption[i]["examine_message"]]"

	if(src.skin_armor && istype(src.skin_armor, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed))
		var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/W = src.skin_armor
		var/time_remaining = max(0, W.expires_at - world.time)
		var/total_seconds = round(time_remaining / 10)
		var/minutes = floor(total_seconds / 60)
		var/seconds = total_seconds % 60
		if(minutes > 0)
			msg += "<font color='#ffbd09'>A temporary ward surrounds them. It will last for [minutes] minute[minutes == 1 ? "" : "s"], [seconds] second[seconds == 1 ? "" : "s"].</font>"
		else
			msg += "<font color='#ffbd09'>A temporary ward surrounds them. It will last for [seconds] second[seconds == 1 ? "" : "s"].</font>"

	if(!appears_dead)
		if(!skipface)
			switch(disgust)
				if(DISGUST_LEVEL_SLIGHTLYGROSS to DISGUST_LEVEL_GROSS)
					msg += "[m1] a little disgusted."
				if(DISGUST_LEVEL_GROSS to DISGUST_LEVEL_VERYGROSS)
					msg += "[m1] disgusted."
				if(DISGUST_LEVEL_VERYGROSS to DISGUST_LEVEL_DISGUSTED)
					msg += "[m1] really disgusted."
				if(DISGUST_LEVEL_DISGUSTED to INFINITY)
					msg += "<B>[m1] extremely disgusted.</B>"

			switch(drunkenness)
				if(11 to 21)
					msg += "[m1] slightly flushed."
				if(21.01 to 41)
					msg += "[m1] flushed."
				if(41.01 to 51)
					msg += "[m1] quite flushed and [m2] breath smells of alcohol."
				if(51.01 to 61)
					msg += "[m1] very flushed, with breath reeking of alcohol."
				if(61.01 to 91)
					msg += "[m1] looking like a drunken mess."
				if(91.01 to INFINITY)
					msg += "[m1] a shitfaced, slobbering wreck."

			if(user.has_empath_for(src) && HAS_TRAIT(src, TRAIT_DETACHED))
				msg += "[m1] completely hollow inside, radiating a deep, tragic silence."

			var/stress = get_stress_amount()
			if(user.has_empath_for(src))
				switch(stress)
					if(20 to INFINITY)
						msg += "[m1] extremely stressed."
					if(10 to 19)
						msg += "[m1] very stressed."
					if(1 to 9)
						msg += "[m1] a little stressed."
					if(-9 to 0)
						msg += "[m1] not stressed."
					if(-19 to -10)
						msg += "[m1] somewhat at peace."
					if(-20 to INFINITY)
						msg += "[m1] at peace inside."
			else if(stress > 10)
				msg += "[m3] stress all over [m2] face."

		switch(jitteriness)
			if(300 to INFINITY)
				msg += "<B>[m1] convulsing violently!</B>"
			if(200 to 300)
				msg += "[m1] extremely jittery."
			if(100 to 200)
				msg += "[m1] twitching ever so slightly."

		if(InCritical())
			msg += span_warning("[m1] barely conscious.")
		else if(stat >= UNCONSCIOUS)
			msg += "[m1] [IsSleeping() ? "sleeping" : "unconscious"]."
		else if(eyesclosed)
			msg += "[capitalize(m2)] eyes are closed."
		else if(has_status_effect(/datum/status_effect/debuff/sleepytime))
			msg += "[m1] looking a little tired."

	else
		msg += "[m1] unconscious."

	if(length(msg))
		. += span_warning("[msg.Join("\n")]")

	for(var/obj/item/bodypart/part as anything in bodyparts)
		if(LAZYLEN(part.embedded_objects))
			for(var/obj/item/stuck_thing as anything in part.embedded_objects)
				if(stuck_thing.w_class >= WEIGHT_CLASS_SMALL)
					. += span_bloody("<b>[m3] \a [stuck_thing] stuck in [m2] [part.name]!</b>")

	if((user != src) && isliving(user))
		var/mob/living/L = user
		var/final_str = STASTR
		var/final_con = STACON
		if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
			final_str = L.STASTR - rand(1,2)
			final_con = L.STACON - rand(1,2)
		var/strength_diff = final_str - L.STASTR
		var/con_diff = final_con - L.STACON

		var/str_desc
		var/str_extreme = FALSE
		switch(strength_diff)
			if(5 to INFINITY)
				str_desc = "much stronger"
				str_extreme = TRUE
			if(1 to 5)
				str_desc = "stronger"
			if(-5 to -1)
				str_desc = "weaker"
			if(-INFINITY to -5)
				str_desc = "much weaker"
				str_extreme = TRUE

		var/con_desc
		var/con_extreme = FALSE
		switch(con_diff)
			if(5 to INFINITY)
				con_desc = "much tougher"
				con_extreme = TRUE
			if(1 to 5)
				con_desc = "tougher"
			if(-5 to -1)
				con_desc = "frailer"
			if(-INFINITY to -5)
				con_desc = "much frailer"
				con_extreme = TRUE

		var/is_extreme = str_extreme || con_extreme
		var/phys_msg
		if(str_desc && con_desc)
			var/connector = ((strength_diff > 0) == (con_diff > 0)) ? "and" : "but"
			phys_msg = "[t_He] look[p_s()] [str_desc] [connector] [con_desc] than me."
		else if(str_desc)
			phys_msg = "[t_He] look[p_s()] [str_desc] than me."
		else if(con_desc)
			phys_msg = "[t_He] look[p_s()] [con_desc] than me."
		else
			phys_msg = "[t_He] look[p_s()] about as strong as I."

		if(is_extreme)
			. += span_warning("<B>[phys_msg]</B>")
		else if(str_desc || con_desc)
			. += span_warning(phys_msg)
		else
			. += phys_msg

		if(HAS_TRAIT(src, TRAIT_SLAVE)) // TA EDIT
			var/slave_descriptor
			switch(pronouns)
				if(HE_HIM)
					slave_descriptor = "Он всего лишь жалкий раб..."
				if(SHE_HER)
					slave_descriptor = "Она всего лишь жалкая рабыня..."
				else
					slave_descriptor = "Это всего лишь жалкий раб..."
			if(slave_descriptor)
				. += span_warning(slave_descriptor) // TA EDIT

	if((HAS_TRAIT(user,TRAIT_INTELLECTUAL)))
		var/mob/living/L = user
		var/final_int = STAINT
		if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
			final_int = L.STAINT
		var/int_diff = final_int - L.STAINT
		switch(int_diff)
			if(5 to INFINITY)
				. += span_revenwarning("[t_He] look[p_s()] far more intelligent than me.")
			if(2 to 5)
				. += span_revenminor("[t_He] look[p_s()] smarter than me.")
			if(-1 to 1)
				. += "[t_He] look[p_s()] about as intelligent as I."
			if(-5 to -2)
				. += span_revennotice("[t_He] look[p_s()] dumber than me.")
			if(-INFINITY to -5)
				. += span_revennotice("[t_He] look[p_s()] as blunt-minded as a rock.")

	if(maniac)
		var/obj/item/organ/heart/heart = getorganslot(ORGAN_SLOT_HEART)
		if(heart?.inscryption && (heart.inscryption_key in maniac.key_nums))
			. += span_danger("[t_He] know[p_s()] [heart.inscryption_key], I AM SURE OF IT!")

	if(!HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS) && user != src)
		if(isliving(user))
			var/mob/living/L = user
			if((L.STAINT > 9 && L.STAPER > 9) || HAS_TRAIT(L, TRAIT_INTELLECTUAL))
				if(HAS_TRAIT(src, TRAIT_COMBAT_AWARE))
					. += span_warning("<i>[m1] battle-aware.</i>")
				if(HAS_TRAIT(src, TRAIT_DEATHLESS) && !mind?.has_antag_datum(/datum/antagonist/vampire))
					. += span_warning("<i>[m1] absent of lyfe. [t_He] will linger even without blood.</i>")
				if(HAS_TRAIT(user, TRAIT_COMBAT_AWARE))
					var/obj/item/userheld = user.get_active_held_item()
					var/obj/item/srcheld = get_active_held_item()
					var/skilldiff = round(user.get_wskill(userheld, /datum/skill/combat/unarmed) - get_wskill(srcheld, /datum/skill/combat/unarmed), 1)
					if(!skilldiff)
						. += "<font size = 3><i>[skilldiff_report(skilldiff)] in our wielded skills.</i></font>"
					else
						. += "<font size = 3><i>[skilldiff_report(skilldiff)] in my wielded skill than they are in theirs.</i></font>"

	if(lip_style)
		switch(lip_color)
			if("red")
				. += "<span class='info' style='color: #a81324'>[m1] wearing red lipstick.</span>"
			if("purple")
				. += "<span class='info' style='color: #800080'>[m1] wearing purple lipstick.</span>"
			if("lime")
				. += "<span class='info' style='color: #00FF00'>[m1] wearing lime lipstick.</span>"
			if("black")
				. += "<span class='info' style='color: #313131ff'>[m1] wearing black lipstick.</span>"

	if(show_descriptors)
		var/list/lines
		if((get_face_name("U") != get_unmasked_name()) && !observer_privilege)
			lines = build_cool_description_unknown(get_mob_descriptors_unknown(obscure_name, user), src)
		else
			lines = build_cool_description(get_mob_descriptors(obscure_name, user), src)
		var/enslavement_line = enslavement_preference_description() // TA EDIT START
		if(enslavement_line)
			lines += enslavement_line // TA EDIT END

		var/app_str
		if(!(user.client?.prefs?.full_examine))
			app_str = "<details><summary>[span_info("Details")]</summary>"

		for(var/i in 1 to length(lines))
			app_str += span_info(lines[i])
			if(i != length(lines))
				app_str += "<br>"
		if(!(user.client?.prefs?.full_examine))
			if(length(lines))
				app_str += "</details>"

		. += app_str

	if(dna?.species?.type == /datum/species/gnoll)
		if(istype(user, /mob/living/carbon/human))
			var/mob/living/carbon/human/H = user
			if(H.dna?.species?.type == /datum/species/gnoll)
				if(user.advjob)
					. += span_notice("<i>They are a [advjob] of the pack.</i>")

	var/trait_exam = common_trait_examine()
	if(!isnull(trait_exam))
		. += trait_exam

	if(!top_examine)
		if(headshot_text)
			. += headshot_text
		. += generate_main_examine_body(user, m1, m2, m3, obscure_name, race_name, origin_name, observer_privilege, unknown_names)
		if(examine_links_text)
			. += examine_links_text

	if(pose_text)
		. += fieldset_block("Pose", pose_text, "pose_block")

	if(HAS_TRAIT(user, TRAIT_ASSASSIN) && src.has_flaw(/datum/charflaw/targeted))
		if(ishuman(user))
			var/mob/living/carbon/human/H = user
			if(locate(/obj/item/rogueweapon/huntingknife/idagger/steel/profane) in H.get_all_gear())
				if(HAS_TRAIT(src, TRAIT_CLAIMED_BY_DARKSTAR))
					. += "<span style='color:#3F5C6D'>The profane dagger</span> whispers, " + span_cult("<i>\"That's [src.real_name]! Successfully claimed!\"</i>")
				else if(src.stat != DEAD)
					. += "<span style='color:#3F5C6D'>The profane dagger</span> whispers, " + span_cult("<i>\"That's [src.real_name]! SLAY THEM!\"</i>")

	SEND_SIGNAL(src, COMSIG_PARENT_EXAMINE, user, .)

/// Zombies always show up as deadites to others, even behind masks. OOC hint, not metagaming: you can very clearly tell what this abomination is.
/mob/living/carbon/human/proc/deadite_examine()
	. = list()
	if(HAS_TRAIT(src, TRAIT_DEADITE))
		. += span_userdanger("DEADITE!")
		. += span_warning("Uneasy steps, the sound of profane flesh and bone knitting itself and a stench of rot. A walking corpse!")

/mob/living/carbon/human/proc/generate_main_examine_body(mob/user, m1, m2, m3, obscure_name, race_name, origin_name, observer_privilege, list/unknown_names)
	. = list()
	var/ssd_examine_text = get_ssd_examine_text(m3)
	var/datum/component/hag_name/HN = GetComponent(/datum/component/hag_name)
	if((name in unknown_names) && !HN) // the identity datum can set your name to 'unknown' but we do still want full examine unless they're masked
		. += span_info("ø ------------ ø\nThis is <EM>[name]</EM>.")
		. += deadite_examine()
		if(ssd_examine_text)
			. += ssd_examine_text
	else if(obscure_name) // TA EDIT
		. += span_info("ø ------------ ø\nThis is an unknown <EM>[name]</EM>.")
		. += deadite_examine()
		if(ssd_examine_text)
			. += ssd_examine_text
	else
		on_examine_face(user)
		var/can_identify_face = !obscure_name || observer_privilege
		var/used_name = name
		var/used_title = get_role_title()
		if(HAS_TRAIT(src, TRAIT_WELLKNOWN) && used_title == "Licker" && licker_subclass)
			used_title = licker_subclass.name
		if(tat_pliant_title) // TA EDIT - TAT system
			used_title = tat_pliant_title // TA EDIT - TAT system
		if(GLOB.church_election.is_vicar(src))
			used_title = used_title ? "[used_title] Vicar" : "Vicar"
		if(SSticker.rulermob != src)
			if(SSticker.regentmob == src)
				if(src.mind?.has_antag_datum(/datum/antagonist/vampire/lord))
					used_title = "Ancient Lord Regent"
				else
					used_title = "[used_title] Regent"
			else if(src.mind?.has_antag_datum(/datum/antagonist/lich))
				used_title = "Lich"
			else if(src.mind?.has_antag_datum(/datum/antagonist/vampire/lord))
				used_title = "Ancient Lord"
		var/display_as_wanderer = FALSE
		if(observer_privilege)
			used_name = get_unmasked_name()
		if(migrant_type)
			var/datum/migrant_role/migrant = MIGRANT_ROLE(migrant_type)
			if(migrant?.job_type == /datum/job/roguetown/migrant && migrant.show_wanderer_examine) // TA EDIT
				display_as_wanderer = TRUE
		else if(job)
			var/datum/job/J = SSjob.GetJob(job)
			if(!J || (J.wanderer_examine && !(HAS_TRAIT(src, TRAIT_WELLKNOWN))))
				display_as_wanderer = TRUE
		if(src.mind?.has_antag_datum(/datum/antagonist/lich))
			display_as_wanderer = FALSE
		if(src.mind?.has_antag_datum(/datum/antagonist/vampire/lord) && SSticker.rulermob != src && SSticker.regentmob != src)
			display_as_wanderer = TRUE
		if(fake_title) // TA EDIT START
			used_title = fake_title
			display_as_wanderer = FALSE // TA EDIT END
		var/pq_sapling_html = "" // TA EDIT START
		if(can_show_pq_sapling(user) && user.client)
			var/datum/asset/badge = get_asset_datum(/datum/asset/simple/pq_sapling)
			badge.send(user.client)
			var/sapling_asset = SSassets.transport.get_asset_url("pq-sapling.png")
			pq_sapling_html = {" <img src="[html_encode(sapling_asset)]" width="12" height="12" style="vertical-align:middle" title="They're new to these lands." alt="They're new to these lands.">"} // TA EDIT END
		if(display_as_wanderer)
			. += (span_info("ø ------------ ø\nThis is <EM>[used_name]</EM>, the wandering [race_name].[pq_sapling_html]"))
		else if(used_title)
			. += (span_info("ø ------------ ø\nThis is <EM>[used_name]</EM>, the [race_name] [used_title].[pq_sapling_html]"))
		else
			. += (span_info("ø ------------ ø\nThis is the <EM>[used_name]</EM>, the [race_name].[pq_sapling_html]"))

		if(HN && HN.identity.name == "Unknown")
			. += (span_redtext("Surely they must have a name, but... I can't seem to recall it?")) // freaky

		var/pronoun
		if(!dna.species.use_skin_tone_wording_for_examine)
			if(user == src)
				pronoun = "I"
			else
				pronoun = capitalize(p_they(TRUE))
		else
			pronoun = capitalize(m2)
		var/wording = (dna.species.use_skin_tone_wording_for_examine ? "[LOWER_TEXT(dna.species.skin_tone_wording)]" : "hail[(user == src) ? "" : "s"] from")
		var/origin
		if(dna.species.use_skin_tone_wording_for_examine)
			if(dna.species.origin == "Unknown")
				origin = span_bold("is implacable..")
			else
				origin = "originates in [origin_name]"
		else
			if(dna.species.origin == "Unknown")
				origin = span_bold("nowhere..")
			else
				origin = dna.species.origin
		var/astratan_symbol
		var/astratan_tooltip
		if(HAS_TRAIT(user, TRAIT_ASTRATAN_AFFINITY) && get_dist(user, src) <= 2)
			if(!HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
				if(issunelf(src) || patron?.type == /datum/patron/divine/astrata)
					astratan_symbol = icon2html('icons/misc/language.dmi', world, "celestial")
					astratan_tooltip = SPAN_TOOLTIP("One of Astrata's [issunelf(src) ? "chosen" : "followers"]", astratan_symbol)
		var/origin_suffix = ""
		/*
		if(SSmapping.config.map_name == "Desert Town")
			var/species_origin = dna?.species?.origin
			var/mob/living/carbon/human/H_user = ishuman(user) ? user : null
			var/user_origin = H_user?.dna?.species?.origin
			if(species_origin == "Grenzelhoft" && !HAS_TRAIT(user, TRAIT_OUTLANDER) && user_origin != "Grenzelhoft")
				origin_suffix = " <span class='warning' style='font-size: inherit !important; font-weight: inherit !important;'>Имперский кафир!</span>"
			else if(H_user && user_origin == "Grenzelhoft" && (species_origin == "Raneshan" || species_origin == "Naledi" || species_origin == "Zybantu"))
				origin_suffix = " <span class='warning' style='font-size: inherit !important; font-weight: inherit !important;'>Зибантийский швайнехунд!</span>"
		*/
		. += span_info("[pronoun] [wording] [origin].[origin_suffix] [astratan_tooltip]")	//"He hails from [X / Nowhere]" || "His [word] originates from [X]" || "His [word] is implacable..."

		if(HAS_TRAIT(src, TRAIT_WITCH))
			if(HAS_TRAIT(user, TRAIT_NOBLE) || HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_WITCH))
				. += span_warning("A witch! Their presence brings an unsettling aura.")
			else if(HAS_TRAIT(user, TRAIT_FREEMAN) || HAS_TRAIT(user, TRAIT_CABAL) || HAS_TRAIT(user, TRAIT_HORDE) || HAS_TRAIT(user, TRAIT_DEPRAVED))
				. += span_notice("A practitioner of the old ways.")
			else
				. += span_notice("Something about them seems... different.")

		if((HAS_TRAIT(user, TRAIT_ANCIENT_HAG) || HAS_TRAIT(user, TRAIT_FEYBOUND) || HAS_TRAIT(user, TRAIT_FEYTOUCHED) || istype(user, /mob/living/carbon/human/species/familiar/fae)) && (HAS_TRAIT(src, TRAIT_FEYBOUND) || HAS_TRAIT(src, TRAIT_FEYTOUCHED)))
			. += span_nicegreen("Someone touched by, or created by fey. Perhaps a vessel of the past, or a deeply affected puppet.")

		if((HAS_TRAIT(user, TRAIT_FEYBOUND) || HAS_TRAIT(user, TRAIT_FEYTOUCHED) ||	istype(user, /mob/living/carbon/human/species/familiar/fae)) && HAS_TRAIT(src, TRAIT_ANCIENT_HAG))
			. += span_nicegreen("A true force of the fey, the mossmother speaks to this one closely.")

		if(GLOB.church_election.is_vicar(src))
			. += span_notice("<b>Временно возглавляет Церковь.</b>") // TA EDIT

		var/is_ruler = SSticker.rulermob == src
		var/list/standing = list()
		if(is_ruler)
			standing += "<b>The ruler of this land.</b>"
		else if(GLOB.lord_titles[name])
			. += span_notice("[m3] been granted the title of \"[GLOB.lord_titles[name]]\".")

		if(show_descriptors || observer_privilege)
			var/datum/political_faction/faction = political_faction_seen_by(user)
			var/fellow = user != src && is_political_noble(user)
			if(is_political_noble(src) && !is_ruler)
				var/noble_line = "[fellow ? "A fellow" : "A"] noble"
				if(noble_rank > NOBLE_RANK_NONE)
					noble_line += " (<span class='tooltip' title=\"[GLOB.noble_rank_descs[noble_rank]]\">[GLOB.noble_rank_titles[noble_rank]]</span>)"
				if(faction && !faction.examine_text)
					noble_line += " of the [faction.name] faction"
				var/datum/noble_estate/estate = SSeconomy.estates[src]
				if(estate && (fellow || observer_privilege) && !HAS_TRAIT(src, TRAIT_OUTLAW))
					var/estate_name = estate.estate_name()
					if(estate.region_id == ESTATE_LANDLESS)
						noble_line += ", without any significant estates"
					else if(estate_name)
						noble_line += ", with an estate in [estate_name]"
				standing += "[noble_line]."
				if(faction?.examine_text)
					standing += faction.examine_line(TRUE, user == src)
			else if(faction)
				standing += faction.examine_line(is_political_noble(src), user == src)

		if(length(standing))
			. += span_smallnotice(jointext(standing, " "))

		if(HAS_TRAIT(src, TRAIT_RESIDENT))
			. += span_notice("A chartered resident.")

		if(HAS_TRAIT(src, TRAIT_AGENT_MERCHANT))
			. += span_notice("An agent of the Azurian Trading Company.")

		if(HAS_TRAIT_FROM(src, TRAIT_BADTRAINER, REF(user))) // TA EDIT START
			. += span_nicegreen("This is my protégé.")
		else if(HAS_TRAIT_FROM(user, TRAIT_BADTRAINER, REF(src)))
			. += span_nicegreen("This is my mentor.") // TA EDIT END

		// only bath-house workers and other bath-house agents can recognize bath-house agents
		if(HAS_TRAIT(src, TRAIT_AGENT_BATHHOUSE) && ishuman(user))
			var/mob/living/carbon/human/bath_viewer = user
			if((bath_viewer.job in GLOB.bathhouse_positions) || HAS_TRAIT(bath_viewer, TRAIT_AGENT_BATHHOUSE))
				. += span_notice("[m1] an agent of the Bathhouse.")

		if(HAS_TRAIT(src, TRAIT_ARMOR_BREAK))
			. += span_phobia("[capitalize(m2)] armor hangs on by a thread...")

		if(HAS_TRAIT(src, TRAIT_DEBTOR))
			if(ishuman(user))
				var/mob/living/carbon/human/viewer = user
				var/saw_specific = FALSE
				if(HAS_TRAIT(src, TRAIT_DEBTOR_CHURCH) && (viewer.job in GLOB.church_positions))
					. += span_userdanger("DEFAULT DEBTOR OF THE CHURCH!")
					saw_specific = TRUE
				if(HAS_TRAIT(src, TRAIT_DEBTOR_MERCHANT) && (viewer.job == "Merchant" || viewer.job == "Shophand" || HAS_TRAIT(viewer, TRAIT_AGENT_MERCHANT)))
					. += span_userdanger("DEFAULT DEBTOR OF THE TRADING COMPANY!")
					saw_specific = TRUE
				if(HAS_TRAIT(src, TRAIT_DEBTOR_BATHHOUSE) && (viewer.job == "Bathmaster" || viewer.job == "Bathhouse Attendant" || HAS_TRAIT(viewer, TRAIT_AGENT_BATHHOUSE)))
					. += span_userdanger("DEFAULT DEBTOR OF THE BATHHOUSE!")
					saw_specific = TRUE
				if(!saw_specific && HAS_TRAIT(src, TRAIT_DEBTOR_CROWN))
					if((viewer.job in GLOB.garrison_positions) || (viewer.job in GLOB.retinue_positions) || (viewer.job in GLOB.courtier_positions) || (viewer.job in GLOB.noble_positions))
						. += span_userdanger("DEFAULT DEBTOR OF THE CROWN!")

		if(wear_neck && istype(wear_neck, /obj/item/clothing/neck/roguetown/collar/prisoner)) // TA EDIT START
			var/obj/item/clothing/neck/roguetown/collar/prisoner/castifico_collar = wear_neck
			var/collar_faction = "unknown"
			switch(castifico_collar.issuing_faction)
				if("crown")
					collar_faction = "the Justiciary of Azuria"
				if("church")
					collar_faction = "the Church of the Ten"
				if("inquisition")
					collar_faction = "the Otavan Inquisition"
			. += span_greentext("[m1] wearing a castifico collar with markings belonging to [collar_faction]!") // TA EDIT END

		. += deadite_examine()
		if(ssd_examine_text)
			. += ssd_examine_text

		var/datum/antagonist/vampire/vamp_inspect_vlord = src.mind?.has_antag_datum(/datum/antagonist/vampire/lord)
		if(vamp_inspect_vlord && (!SEND_SIGNAL(src, COMSIG_DISGUISE_STATUS)))
			. += span_userdanger("A MONSTER!")

	//	if(HAS_TRAIT(src, TRAIT_ARMOR_BREAK))
	//		. += span_phobia("[capitalize(m2)] armor hangs on by a thread...")
		if(HAS_TRAIT(src, TRAIT_ARREARS))
			if(ishuman(user))
				var/mob/living/carbon/human/viewer = user
				if((viewer.job in GLOB.garrison_positions) || (viewer.job in GLOB.retinue_positions) || (viewer.job in GLOB.courtier_positions) || (viewer.job in GLOB.noble_positions))
					. += span_smallred("Destitute..")

		if(src.job in GLOB.church_positions)
			. += span_notice("A member of the Church of the Ten.")
		else if(HAS_TRAIT(src, TRAIT_AGENT_CHURCH) || HAS_TRAIT(src, TRAIT_DECLARED_BENEFACTOR))
			. += span_notice("A benefactor of the Church of the Ten.")

		if(src.job in GLOB.inquisition_positions)
			. += span_notice("An adherent of the Holy Otavan Inquisition.")

		if((HAS_TRAIT(src, TRAIT_OUTLANDER) && !HAS_TRAIT(user, TRAIT_OUTLANDER))) //TA EDIT
			. += span_boldred("A foreigner...") //TA EDIT

		if(length(GLOB.tennite_schisms))
			var/datum/tennite_schism/S = GLOB.tennite_schisms[1]
			var/user_side = (WEAKREF(user) in S.supporters_astrata) ? "astrata" : (WEAKREF(user) in S.supporters_challenger) ? "challenger" : null
			var/mob_side = (WEAKREF(src) in S.supporters_astrata) ? "astrata" : (WEAKREF(src) in S.supporters_challenger) ? "challenger" : null

			if(user_side && mob_side)
				var/datum/patron/their_god = (mob_side == "astrata") ? S.astrata_god.resolve() : S.challenger_god.resolve()
				if(their_god)
					. += (user_side == mob_side) ? span_notice("Fellow [their_god.name] supporter!") : span_userdanger("Vile [their_god.name] supporter!")

		if(ishuman(user))
			var/mob/living/carbon/human/H = user
			if(H.marriedto == name) // TA EDIT
				. += span_love("It's my spouse.")

		if((name in GLOB.excommunicated_players) || HAS_TRAIT(src, TRAIT_OATHBREAKER)) //TA EDIT
			. += span_userdanger("HERETIC! SHAME!")

		if(HAS_TRAIT(src, TRAIT_EXCOMMUNICATED))
			. += span_userdanger("EXCOMMUNICATED! SHAME!")//Temporary, probably going to get rid of the trait since it doesn't fit for us.

/*
		if(name in GLOB.excommunicated_players)
			var/mob/living/carbon/human/H = src
			switch (H.patron)
				if (istype(H.patron, /datum/patron/divine))
					. += span_userdanger("EXCOMMUNICATED! SHAME!")
				if (istype(H.patron, /datum/patron/inhumen))
					. += span_userdanger("HERETIC! SHAME!")
				if (istype(H.patron, /datum/patron/old_god))
					. += span_userdanger("HEATHEN! SHAME!")
*/
		if(can_identify_face)
			if(name in GLOB.outlawed_players)
				. += span_userdanger("OUTLAW!")

			if(HAS_TRAIT(user, TRAIT_JUSTICARSIGHT) && !HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
				for(var/datum/bounty/b in GLOB.head_bounties) //I hate this.
					if(b.target == real_name)
						. += span_syndradio("[m3] a bounty on [m2] head of [b.amount] mammon for [b.reason], issued by [b.employer].")
						break

		if(name in GLOB.court_agents)
			var/datum/job/J = SSjob.GetJob(user.mind?.assigned_role)
			if(J?.department_flag & GARRISON || J?.department_flag & NOBLEMEN || J?.department_flag & COURTIERS || J?.department_flag & RETINUE)
				. += span_greentext("<b>[m1] an agent of the court!</b>")

		if(user != src && !HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
			if(has_flaw(/datum/charflaw/addiction/lovefiend) && user.has_flaw(/datum/charflaw/addiction/lovefiend))
				. += span_aiprivradio("[m1] as lovesick as I.")

			if(has_flaw(/datum/charflaw/addiction/junkie) && user.has_flaw(/datum/charflaw/addiction/junkie))
				. += span_deadsay("[m1] carrying the same dust marks on their nose as I.")

			if(has_flaw(/datum/charflaw/addiction/smoker) && user.has_flaw(/datum/charflaw/addiction/smoker))
				. += span_suppradio("[m1] enveloped by the familiar, faint stench of smoke. I know it well.")

			if(has_flaw(/datum/charflaw/addiction/alcoholic) && user.has_flaw(/datum/charflaw/addiction/alcoholic))
				. += span_syndradio("[m1] struggling to hide the hangover, and the stench of spirits. We're alike.")

			if(user.has_flaw(/datum/charflaw/addiction/factionalist))
				var/datum/charflaw/addiction/factionalist/pflaw = user.get_flaw(/datum/charflaw/addiction/factionalist)
				if(ishuman(user))
					if(has_flaw(/datum/charflaw/addiction/factionalist))
						. += span_nicegreen("[m1] is the kind who sticks to their own. I understand.")
						user.sate_addiction(/datum/charflaw/addiction/factionalist)
					else if(pflaw)
						if(pflaw.check_faction(src))
							. += span_nicegreen("One of my own.")
							user.sate_addiction(/datum/charflaw/addiction/factionalist)
						else
							user.add_stress(/datum/stressevent/paracrowd)

			if(has_flaw(/datum/charflaw/addiction/masochist) && user.has_flaw(/datum/charflaw/addiction/sadist))
				. += span_secradio("[m1] marked by scars inflicted for pleasure. A delectable target for my urges.")

			if(has_flaw(/datum/charflaw/addiction/sadist) && user.has_flaw(/datum/charflaw/addiction/masochist))
				. += span_secradio("[m1] looking with eyes filled with a desire to inflict pain. So exciting.")

			if(has_flaw(/datum/charflaw/addiction/thrillseeker) && user.has_flaw(/datum/charflaw/addiction/thrillseeker))
				. += span_rose("[m1] twitching for a thrilling fight. So am I.")

			if(user.has_flaw(/datum/charflaw/averse))
				var/datum/charflaw/averse/averseflaw = user.get_flaw(/datum/charflaw/averse)
				if(averseflaw?.check_aversion(user, src))
					user.add_stress(/datum/stressevent/averse)
					. += span_secradio("One of <b>them...</b>")

			if(user.has_flaw(/datum/charflaw/addiction/voyeur) && get_dist(src, user) <= 3)
				if(charflaws.len)
					var/list/vice_desc = list()
					for(var/datum/charflaw/cf in charflaws)
						if(cf.voyeur_descriptor)
							vice_desc.Add(cf.voyeur_descriptor)
					if(length(vice_desc))
						. += span_voyeurvice("[m1] [english_list(vice_desc)]...")

			if(has_flaw(/datum/charflaw/sleepless) && HAS_TRAIT(user, TRAIT_INK_AFFINITY))
				. += span_secradio("[m1] forsaken by the Dream, sleep escapes them entirely.")

			if(HAS_TRAIT(user, TRAIT_EMPATH) && HAS_TRAIT(src, TRAIT_PERMAMUTE))
				. += span_notice("[m3] no voice. [m1] mute!") // [they have] no voice [they are] mute.

		var/villain_text = get_villain_text(user, can_identify_face)
		if(villain_text)
			. += villain_text
		var/heretic_text = get_heretic_text(user)
		if(heretic_text)
			. += span_notice(heretic_text)
		var/inquisition_text = get_inquisition_text(user)
		if(inquisition_text)
			. +=span_notice(inquisition_text)
		var/clergy_text = get_clergy_text(user)
		if(clergy_text)
			. +=span_notice(clergy_text)

		if (HAS_TRAIT(src, TRAIT_LEPROSY))
			. += span_necrosis("A LEPER...")

		var/we_got_spooked
		if (HAS_TRAIT(src, TRAIT_BEAUTIFUL_UNCANNY) && user != src)
			we_got_spooked = prob(50)
			if(we_got_spooked)
				user.add_stress(/datum/stressevent/uncanny)
			else
				user.add_stress(/datum/stressevent/beautiful)

		if (HAS_TRAIT(src, TRAIT_BEAUTIFUL) || HAS_TRAIT(src, TRAIT_BEAUTIFUL_UNCANNY) || (issunelf(src) && issunelf(user)))
			switch (pronouns)
				if (HE_HIM)
					. += span_beautiful_masc("[m1] handsome! [we_got_spooked ? "...Something is deeply wrong." : ""]")
				if (SHE_HER)
					. += span_beautiful_fem("[m1] beautiful! [we_got_spooked ? "...Something is deeply wrong." : ""]")
				if (THEY_THEM, IT_ITS)
					. += span_beautiful_nb("[m1] good-looking! [we_got_spooked ? "...Something is deeply wrong." : ""]")

		if (HAS_TRAIT(src, TRAIT_UNSEEMLY))
			switch (pronouns)
				if (HE_HIM)
					. += span_redtext("[m1] revolting!")
				if (SHE_HER)
					. += span_redtext("[m1] repugnant!")
				if (THEY_THEM, IT_ITS)
					. += span_redtext("[m1] repulsive!")

		var/datum/antagonist/vampire/vamp_inspect =src.mind?.has_antag_datum(/datum/antagonist/vampire)
		if(vamp_inspect && (!SEND_SIGNAL(src, COMSIG_DISGUISE_STATUS)))
			. += span_redtext("[m3] strange glowing eyes and fangs!")

		if(HAS_TRAIT(src, TRAIT_DNR) && src != user)
			if(!HAS_TRAIT(user, TRAIT_DEATHSIGHT))
				if(src.stat == DEAD)
					if(HAS_TRAIT_FROM_ONLY(src, TRAIT_DNR, GRAGGAR_ASSASSINATED))
						. += span_cult("A ghastly red-mist spills from their chest. Their soul yearns to be returned to their body...")
					else
						. += span_danger("Their body holds not even a glimmer of life. No miracle or medicine can bring them back.")
				else if(user.get_skill_level(/datum/skill/misc/medicine) >= SKILL_LEVEL_EXPERT)
					. += span_danger("Their humors are visibly unbalanced. This will be their only chance at lyfe.")
			else if(HAS_TRAIT(user, TRAIT_DEATHSIGHT))
				if(HAS_TRAIT_FROM_ONLY(src, TRAIT_DNR, GRAGGAR_ASSASSINATED))
					. += span_cult("Their soul is screaming! It's been stolen by an Assassin of Graggar! Find and destroy the dagger that contains it to bring them back!")
				else
					. += span_danger("They extrude a pale aura. Their soul [stat == DEAD ? "was not" : "is not"] clean. This [stat == DEAD ? "was" : "is"] their only chance at lyfe.")

	if (HAS_TRAIT(src, TRAIT_CRITICAL_WEAKNESS) && (!HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS)))
		if(isliving(user))
			var/mob/living/L = user
			if(L.STAINT > 9 && L.STAPER > 9)
				. += span_redtext("<i>[m1] critically fragile!</i>")

/mob/living/proc/status_effect_examines(pronoun_replacement) //You can include this in any mob's examine() to show the examine texts of status effects!
	var/list/dat = list()
	if(!pronoun_replacement)
		pronoun_replacement = p_they(TRUE)
	for(var/V in status_effects)
		var/datum/status_effect/E = V
		if(E.examine_text)
			var/new_text = replacetext(E.examine_text, "SUBJECTPRONOUN", pronoun_replacement)
			new_text = replacetext(new_text, "[pronoun_replacement] is", "[pronoun_replacement] [p_are()]")
			dat += "[new_text]\n"
	if(dat.len)
		return dat.Join()

/// Returns patron-related examine text for the mob, if any. Can return null.
/mob/living/proc/get_heretic_text(mob/examiner)
	var/heretic_text = null
	var/seer

	if(HAS_TRAIT(src,TRAIT_DECEIVING_MEEKNESS))
		return null

	if(HAS_TRAIT(examiner, TRAIT_HERETIC_SEER))
		seer = TRUE

	if(HAS_TRAIT(src, TRAIT_DUSTRUNNER))
		var/mob/living/living_examiner = isliving(examiner) ? examiner : null // TA EDIT
		if(HAS_TRAIT(examiner, TRAIT_DUSTRUNNER))
			heretic_text += "Fellow runner. The dust moves."
		else if(isliving(examiner) && living_examiner.patron?.type == /datum/patron/inhumen/matthios)
			heretic_text += "A Guild runner, by the look of them."
		else if(living_examiner?.job in GLOB.bathhouse_positions) // TA EDIT
			heretic_text += "One of the Guild's runners. I know the signs."

	if(HAS_TRAIT(src, TRAIT_FREEMAN))
		if(seer)
			heretic_text += "Matthiosian."
			if(HAS_TRAIT(examiner, TRAIT_FREEMAN))
				heretic_text += " To share with. To take with. For all, and us."
		else if(HAS_TRAIT(examiner, TRAIT_FREEMAN))
			heretic_text += "Fellow Free Man!"

	else if(HAS_TRAIT(src, TRAIT_CABAL))
		if(seer)
			heretic_text += "A member of Zizo's cabal."
			if(HAS_TRAIT(examiner, TRAIT_CABAL))
				heretic_text += " May their ambitions not interfere with mine."
		else if(HAS_TRAIT(examiner, TRAIT_CABAL))
			heretic_text += "<span style='color:#AB2F2F'>A Rival for the Faithful.</span>" // TA EDIT

	else if(HAS_TRAIT(src, TRAIT_HORDE))
		if(seer)
			heretic_text += "Hardened by Graggar's Rituals."
			if(HAS_TRAIT(examiner, TRAIT_HORDE))
				heretic_text += " Mine were a glorious memory."
		else if(HAS_TRAIT(examiner, TRAIT_HORDE))
			heretic_text += "<span style='color:#B30303'>A Rival for Dominion.</span>" // TA EDIT

	else if(HAS_TRAIT(src, TRAIT_DEPRAVED))
		if(seer)
			heretic_text += "Baotha's Touched."
			if(HAS_TRAIT(examiner, TRAIT_DEPRAVED))
				heretic_text += " She leads us to the greatest ends."
		else if(HAS_TRAIT(examiner, TRAIT_DEPRAVED))
			heretic_text += "<span style='color:#E91E63'>A Devotee of Delight.</span>" // TA EDIT
	// TA EDIT start
	else if(xylix_disguise_enabled && HAS_TRAIT(src, TRAIT_XYLIX))
		if(HAS_TRAIT(examiner, TRAIT_FREEMAN))
			if(seer)
				heretic_text += "Matthiosian."
				heretic_text += " To share with. To take with. For all, and us."
			else
				heretic_text += "Fellow Free Man!"
		else if(HAS_TRAIT(examiner, TRAIT_CABAL))
			if(seer)
				heretic_text += "A member of Zizo's cabal."
				heretic_text += " May their ambitions not interfere with mine."
			else
				heretic_text += "<span style='color:#AB2F2F'>A Rival for the Faithful.</span>"
		else if(HAS_TRAIT(examiner, TRAIT_HORDE))
			if(seer)
				heretic_text += "Hardened by Graggar's Rituals."
				heretic_text += " Mine were a glorious memory."
			else
				heretic_text += "<span style='color:#B30303'>A Rival for Dominion.</span>"
		else if(HAS_TRAIT(examiner, TRAIT_DEPRAVED))
			if(seer)
				heretic_text += "Baotha's Touched."
				heretic_text += " She leads us to the greatest ends."
			else
				heretic_text += "<span style='color:#E91E63'>A Devotee of Delight.</span>"
	// TA EDIT END
	return heretic_text

/// Same as get_heretic_text, but returns a simple symbol depending on the type of heretic!
/mob/living/proc/get_heretic_symbol(mob/examiner)
	var/heretic_text
	if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
		return
	if((HAS_TRAIT(src, TRAIT_FREEMAN) || HAS_TRAIT(src, TRAIT_XYLIX)) && HAS_TRAIT(examiner, TRAIT_FREEMAN)) //TA EDIT
		heretic_text += "⚖️" //♠ is the original
	else if((HAS_TRAIT(src, TRAIT_CABAL) || HAS_TRAIT(src, TRAIT_XYLIX)) && HAS_TRAIT(examiner, TRAIT_CABAL)) //TA EDIT
		heretic_text += "♦"
	else if((HAS_TRAIT(src, TRAIT_HORDE) || HAS_TRAIT(src, TRAIT_XYLIX)) && HAS_TRAIT(examiner, TRAIT_HORDE)) //TA EDIT
		heretic_text += "♠"
	else if((HAS_TRAIT(src, TRAIT_DEPRAVED) || HAS_TRAIT(src, TRAIT_XYLIX)) && HAS_TRAIT(examiner, TRAIT_DEPRAVED)) //TA EDIT
		heretic_text += "♥"
	if((HAS_TRAIT(src, TRAIT_FEYTOUCHED) || HAS_TRAIT(src, TRAIT_FEYBOUND)) && (HAS_TRAIT(examiner, TRAIT_ANCIENT_HAG) || HAS_TRAIT(examiner, TRAIT_FEYTOUCHED) || HAS_TRAIT(examiner, TRAIT_FEYBOUND)))
		heretic_text += "🌿"
	if(HAS_TRAIT(src, TRAIT_ANCIENT_HAG) && (HAS_TRAIT(examiner, TRAIT_ANCIENT_HAG) || HAS_TRAIT(examiner, TRAIT_FEYTOUCHED) || HAS_TRAIT(examiner, TRAIT_FEYBOUND)))
		heretic_text += "🌳"

	return heretic_text

/mob/living/proc/get_inquisition_text(mob/examiner)
	var/inquisition_text
	if(!HAS_TRAIT(examiner, TRAIT_INQUISITION))
		return null
	if(HAS_TRAIT(src, TRAIT_INQUISITION) && HAS_TRAIT(examiner, TRAIT_INQUISITION))
		inquisition_text = "A fellow adherent to the Holy Otavan Inquisition's missives."
	if(HAS_TRAIT(src, TRAIT_PURITAN) && HAS_TRAIT(examiner, TRAIT_INQUISITION))
		inquisition_text = "My superior, sent by the Holy Otavan Inquisition to lead our sect."
	if(HAS_TRAIT(src, TRAIT_INQUISITION) && HAS_TRAIT(examiner, TRAIT_PURITAN))
		inquisition_text = "A subordinate to my authority, within the Holy Otavan Inquisition."
	if(HAS_TRAIT(src, TRAIT_PURITAN) && HAS_TRAIT(examiner, TRAIT_PURITAN))
		inquisition_text = "Myself. I lead this sect of the Holy Otavan Inquisition."
	if(HAS_TRAIT(src, TRAIT_MANORKEEPER) && HAS_TRAIT(examiner, TRAIT_INQUISITION))
		inquisition_text = "Our honored priest, this estate's keeper, and my superior's confidant."
	if(HAS_TRAIT(src, TRAIT_MANORKEEPER) && HAS_TRAIT(examiner, TRAIT_PURITAN))
		inquisition_text = "Our honored priest, this estate's keeper, and my trusted confidant."
	if(HAS_TRAIT(src, TRAIT_MANORKEEPER) && HAS_TRAIT(examiner, TRAIT_MANORKEEPER))
		inquisition_text = "Myself. I am a honored priest, this estate's keeper, and the Inquisitor's confidant."
	return inquisition_text

/mob/living/proc/get_clergy_text(mob/examiner)
	var/clergy_text
	if(!HAS_TRAIT(examiner, TRAIT_CLERGY))
		return null
	if(HAS_TRAIT(src, TRAIT_CLERGY) && HAS_TRAIT(examiner, TRAIT_CLERGY))
		clergy_text = "Передо мной другой служитель Церкви Десяти." // TA EDIT
	if(HAS_TRAIT(src, TRAIT_CHOSEN) && HAS_TRAIT(examiner, TRAIT_CLERGY))
		clergy_text = "Епископ, глава моей Церкви и избранник Десяти." // TA EDIT
	if(HAS_TRAIT(src, TRAIT_CLERGY) && HAS_TRAIT(examiner, TRAIT_CHOSEN))
		clergy_text = "Служитель Церкви, вверенный моему попечению волей Десяти." // TA EDIT
	if(HAS_TRAIT(src, TRAIT_CHOSEN) && HAS_TRAIT(examiner, TRAIT_CHOSEN))
		clergy_text = "Это я, Епископ и глас Десяти в этих землях." // TA EDIT

	return clergy_text

/// Returns antagonist-related examine text for the mob, if any. Can return null.
/mob/living/proc/get_villain_text(mob/examiner, can_identify_face = TRUE)
	var/villain_text
	if(mind)
		if(mind.special_role == "Bandit")
			if(HAS_TRAIT(examiner, TRAIT_FREEMAN))
				villain_text = span_notice("Free man!")
			if(can_identify_face && HAS_TRAIT(src,TRAIT_KNOWNCRIMINAL))
				villain_text = span_userdanger("BANDIT!")
		if(mind.assigned_role == "Lunatic")
			villain_text += span_userdanger("LUNATIC!")
	if(HAS_TRAIT(src, TRAIT_ZIZOEYES))
		villain_text += span_userdanger("Their eyes send chills down your spine...")
	return villain_text

/proc/get_blade_dulling_text(obj/item/rogueweapon/I, verbose = FALSE)
	switch(I.blade_dulling)
		if(DULLING_SHAFT_WOOD)
			return "[verbose ? "Wooden" : "(W. shaft)"]"
		if(DULLING_SHAFT_REINFORCED)
			return "[verbose ? "Reinforced" : "(R. shaft)"]"
		if(DULLING_SHAFT_METAL)
			return "[verbose ? "Metal" : "(M. shaft)"]"
		if(DULLING_SHAFT_GRAND)
			return "[verbose ? "Grand" : "(G. shaft)"]"
		if(DULLING_SHAFT_CONJURED)
			return "[verbose ? "Conjured" : "(C. shaft)"]"
		else
			return null

/mob/living/proc/get_item_examine_label(obj/item/I, mob/living/user)
	var/examine_highlight_status = I.get_examine_highlight_status()
	var/item_examine_string = I.get_examine_string(user)
	if(examine_highlight_status)
		var/severity = examine_highlight_status[1]
		if(I.can_reveal_heresy(user, severity)) // TA EDIT START
			var/heresy_examine_tooltip = I.get_examine_highlight_description(examine_highlight_status) + "<br>" + I.get_examine_highlight_explanation(severity)
			item_examine_string = SPAN_TOOLTIP_DANGEROUS_HTML(heresy_examine_tooltip, I.get_examine_highlight_labeled_string(severity, item_examine_string)) // TA EDIT END
	return item_examine_string
