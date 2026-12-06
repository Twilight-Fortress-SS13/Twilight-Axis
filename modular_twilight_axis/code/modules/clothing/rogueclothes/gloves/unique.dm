/obj/item/clothing/gloves/roguetown/knuckles/silver/psy/relic
	name = "\"Penance\""
	desc = "Forged in the workshops of Otava from silver-blessed steel, these brutal knuckles were carried by an inquisitor \
	who made a practice of delivering judgement without drawing a blade. The three crowned studs bear the mark of Psydon, \
	and each blow is said to serve as a reminder that faith need not wield a sword to break the bones of the wicked."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/unarmed32.dmi'
	icon_state = "psyknuckle"
	unarmed_bonus = 10

/obj/item/clothing/gloves/roguetown/knuckles/silver/psy/relic/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_PSYDONIAN,\
		silver_type = SILVER_PSYDONIAN,\
	)

/obj/item/clothing/gloves/roguetown/knuckles/silver/psy/relic/attack_self(mob/living/user)
	if(!user.is_holding(src))
		return
	user.visible_message(span_warning("[user] starts adjusting their grip on [src]."))
	if(!do_after(user, 3 SECONDS, target = src))
		user.visible_message(span_warning("[user] stops adjusting their grip on [src]."))
		return
	if(QDELETED(src) || !user.is_holding(src))
		return
	var/turf/drop_location = get_turf(user)
	if(!drop_location)
		return
	var/integrity_ratio = src.obj_integrity / max(1, src.max_integrity)
	user.dropItemToGround(src)
	if(QDELETED(src) || user.is_holding(src))
		return
	var/obj/item/P = new /obj/item/rogueweapon/knuckledusters/psy/relic(drop_location)
	P.obj_integrity = P.max_integrity * integrity_ratio
	qdel(src)
	user.put_in_hands(P)
