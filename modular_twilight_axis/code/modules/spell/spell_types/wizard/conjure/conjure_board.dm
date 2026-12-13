#define CHESS_RESETTIME (20 SECONDS)
#define CHESS_PACKTIME (15 SECONDS)
#define CHESS_FLIPTIME (7 SECONDS)


/datum/action/cooldown/spell/conjure_board
	name = "Conjure Board"
	desc = "Conjure an arcane folded game board in your hand.\n\
	The board will be unsummoned should you conjure a new one or unbind the spell."
	button_icon = 'icons/mob/actions/mage_conjure.dmi' // icons/mob/actions/roguespells.dmi - test | old and what should be - icons/mob/actions/mage_conjure.dmi
	button_icon_state = "conjboard" // grimace_box, old - conjinstrum
	sound = 'sound/chess/rage_chess.ogg' // alternative - sound/chess/rage_chess.ogg | sound/magic/cosmic_expansion.ogg
	spell_color = GLOW_COLOR_METAL
	glow_intensity = GLOW_INTENSITY_LOW

	click_to_activate = TRUE
	self_cast_possible = TRUE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_CANTRIP

	invocations = list("Ludus mentium!") // Game of minds!
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	charge_time = 1 SECONDS
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_MEDIUM
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 1 MINUTES

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 1

	point_cost = 1
	spell_impact_intensity = SPELL_IMPACT_NONE

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/atom/movable/conjured_board = null


/datum/action/cooldown/spell/conjure_board/cast(list/targets, mob/living/user = usr)
	. = ..()
	if(src.conjured_board)
		qdel(src.conjured_board)

	var/obj/item/chessboard_folded/board = new(user.drop_location())
	if(QDELETED(board))
		return FALSE
	board.AddComponent(/datum/component/conjured_item, GLOW_COLOR_ARCANE, FALSE, user, src)
	user.put_in_hands(board)
	conjured_board = board
	return TRUE

/datum/action/cooldown/spell/conjure_board/Destroy()
	if(conjured_board && !QDELETED(conjured_board))
		qdel(conjured_board)
	conjured_board = null
	return ..()

/datum/action/cooldown/spell/conjure_board/cast(list/targets, mob/living/user = usr)
	. = ..()
	if(conjured_board && !QDELETED(conjured_board))
		qdel(conjured_board)
	var/obj/item/chessboard_folded/arcane/board = new(user.drop_location())
	if(QDELETED(board))
		return FALSE
	board.bind_to_spell(src, user)
	user.put_in_hands(board)
	return TRUE

/obj/item/chessboard_folded/arcane
	name = "сложенная чародейская доска"
	desc = "Сложенная деревянная доска для шахмат, шашек и нард, мерцающая чародейской энергией."
	var/datum/action/cooldown/spell/conjure_board/spell_source
	var/mob/living/creator

/obj/item/chessboard_folded/arcane/proc/bind_to_spell(datum/action/cooldown/spell/conjure_board/source, mob/living/user)
	spell_source = source
	creator = user
	if(spell_source)
		spell_source.conjured_board = src
	AddComponent(/datum/component/conjured_item, GLOW_COLOR_ARCANE, FALSE, user, source)

/obj/item/chessboard_folded/arcane/attack_self(mob/user)
	var/turf/target = get_step(user, user.dir)
	if(!target || target.density)
		target = get_turf(user)
	var/obj/structure/chessboard/arcane/unfolded = new(target)
	unfolded.setup_arcane(spell_source, creator || user)
	user.visible_message(span_notice("[user] раскладывает игровую доску."), span_notice("Вы раскладываете игровую доску."))
	qdel(src)

/obj/item/chessboard_folded/arcane/Destroy()
	if(spell_source && spell_source.conjured_board == src)
		spell_source.conjured_board = null
	spell_source = null
	creator = null
	return ..()

/obj/structure/chessboard/arcane
	name = "чародейская игровая доска"
	desc = "Разложенная деревянная доска для шахмат, шашек и нард, окруженная чародейским свечением."
	var/datum/action/cooldown/spell/conjure_board/spell_source
	var/mob/living/creator

/obj/structure/chessboard/arcane/Initialize(mapload)
	. = ..()
	filters += filter(type = "drop_shadow", x = 0, y = 0, size = 1, offset = 2, color = GLOW_COLOR_ARCANE)
	RegisterSignal(src, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))

/obj/structure/chessboard/arcane/proc/setup_arcane(datum/action/cooldown/spell/conjure_board/source, mob/living/user)
	spell_source = source
	creator = user
	if(spell_source)
		spell_source.conjured_board = src
		RegisterSignal(spell_source, COMSIG_PARENT_QDELETING, PROC_REF(on_binding_destroyed))
	if(creator)
		RegisterSignal(creator, COMSIG_PARENT_QDELETING, PROC_REF(on_binding_destroyed))

/obj/structure/chessboard/arcane/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += "This item crackles with faint arcyne energy. It seems to be conjured."

/obj/structure/chessboard/arcane/proc/on_binding_destroyed(datum/source)
	SIGNAL_HANDLER
	dispel()

/obj/structure/chessboard/arcane/proc/dispel()
	if(QDELETED(src))
		return
	visible_message(span_warning("[src] shimmers and fades away!"))
	playsound(get_turf(src), 'sound/magic/magic_nulled.ogg', 50, TRUE)
	qdel(src)

/obj/structure/chessboard/arcane/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(action == "pack")
		if(!can_pack())
			to_chat(usr, span_warning("Доску можно сложить только вне партии."))
			return FALSE
		var/who = usr.real_name || usr.name
		notify("[who] складывает доску.", usr.ckey)
		usr.visible_message(span_notice("[usr] начинает складывать игровую доску."), span_notice("Вы начинаете складывать доску."))
		if(!do_after(usr, CHESS_PACKTIME, target = src) || QDELETED(src) || !can_pack())
			to_chat(usr, span_warning("Вы прекращаете складывать доску."))
			return FALSE
		playsound(src, CHESS_SOUND_PICKUP, 70, FALSE)
		var/obj/item/chessboard_folded/arcane/folded = new(loc)
		folded.bind_to_spell(spell_source, creator || usr)
		usr.visible_message(span_notice("[usr] складывает игровую доску."), span_notice("Вы складываете игровую доску."))
		qdel(src)
		return FALSE
	return ..()

/obj/structure/chessboard/arcane/Destroy()
	if(spell_source && spell_source.conjured_board == src)
		spell_source.conjured_board = null
	spell_source = null
	creator = null
	return ..()

#undef CHESS_RESETTIME
#undef CHESS_PACKTIME
#undef CHESS_FLIPTIME
