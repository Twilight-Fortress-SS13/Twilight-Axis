/datum/component/darksteel_rejection
	dupe_mode = COMPONENT_DUPE_UNIQUE

/datum/component/darksteel_rejection/Initialize()
	. = ..()
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE

	var/datum/component/cursed_item/inherited_curse
	inherited_curse = parent.GetComponent(/datum/component/cursed_item)
	if(inherited_curse)
		qdel(inherited_curse)

	RegisterSignal(parent, COMSIG_ITEM_EQUIPPED, PROC_REF(on_equip))
	RegisterSignal(parent, COMSIG_ITEM_DROPPED, PROC_REF(on_drop))

/datum/component/darksteel_rejection/proc/on_equip(datum/source, mob/living/equipper, slot)
	SIGNAL_HANDLER

	var/obj/item/item = parent
	if(ishuman(item.loc))
		update_debuff(item.loc)

/datum/component/darksteel_rejection/proc/on_drop(datum/source, mob/living/user)
	SIGNAL_HANDLER

	if(ishuman(user))
		update_debuff(user, parent)

/datum/component/darksteel_rejection/proc/update_debuff(mob/living/carbon/human/user, obj/item/removed_item)
	if(HAS_TRAIT(user, TRAIT_BLOODRAIDER))
		return

	var/list/held_items = user.get_held_items()
	for(var/obj/item/worn_item in user.get_equipped_items())
		if(worn_item == removed_item)
			continue
		if(worn_item in held_items)
			continue
		if(!worn_item.GetComponent(/datum/component/darksteel_rejection))
			continue

		if(!user.has_status_effect(/datum/status_effect/debuff/darksteel_rejection))
			user.apply_status_effect(/datum/status_effect/debuff/darksteel_rejection)
			to_chat(user, span_warning("The darksteel grows cold against my skin. It was not forged for me."))
		return

	if(user.has_status_effect(/datum/status_effect/debuff/darksteel_rejection))
		user.remove_status_effect(/datum/status_effect/debuff/darksteel_rejection)
		to_chat(user, span_notice("The cold weight of the darksteel finally leaves me."))
