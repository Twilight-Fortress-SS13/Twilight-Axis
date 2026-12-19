/datum/component/church_weapon
	dupe_mode = COMPONENT_DUPE_UNIQUE
	///trait that will avoid triggering the curse
	var/required_trait

/datum/component/church_weapon/Initialize(god_trait)
	. = ..()
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	required_trait = god_trait

/datum/component/church_weapon/RegisterWithParent()
    RegisterSignal(parent, COMSIG_ITEM_EQUIPPED, PROC_REF(on_equip))

/datum/component/church_weapon/UnregisterFromParent()
    UnregisterSignal(parent, COMSIG_ITEM_EQUIPPED)

/datum/component/church_weapon/proc/on_equip(datum/source, mob/living/equipper, slot)
    SIGNAL_HANDLER

    var/obj/item/item = parent
    if(!ishuman(item.loc))
        return

    var/mob/living/carbon/human/user = item.loc

    var/found_trait = islist(required_trait) ? check_traits(user) : HAS_TRAIT(user, required_trait)

    if(found_trait)
        return

    тvar/relic_burn = I.church_relic_guarded && equipper == user && user.patron?.type != I.church_relic_patron && (slot == ITEM_SLOT_HANDS || (slot == SLOT_GLOVES && istype(I, /obj/item/clothing/gloves/roguetown/knuckles)))
    INVOKE_ASYNC(src, PROC_REF(punish), user, relic_burn)

/datum/component/church_weapon/proc/check_traits(mob/living/carbon/human/user)
    for(var/trait as anything in required_trait)
        if(!HAS_TRAIT(user, trait))
            continue

        return TRUE

/datum/component/church_weapon/proc/punish(mob/living/carbon/human/user, relic_burn)
    if(istype(user.patron, /datum/patron/inhumen))
        to_chat(user, span_warning("YOU FOOL! IT IS ANATHEMA TO YOU! GET AWAY!"))
        user.Stun(40)
        user.Knockdown(40)
        to_chat(user, span_warning("[user] lets out a painful shriek as the sword lashes out at them!"))
        user.emote("agony")
        if(!relic_burn)
            user.adjust_fire_stacks(5)
            user.ignite_mob()
        return

    to_chat(user, span_warning("A painful jolt across your entire body sends you to the ground. You cannot touch this thing."))
    user.emote("groan")
    user.Stun(10)
