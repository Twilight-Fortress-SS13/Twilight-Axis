/obj/structure/roguemachine
	destroy_sound = 'sound/foley/breaksound.ogg'
	break_sound = 'sound/foley/machinebreak.ogg'
	anchored = TRUE
	max_integrity = 0
	var/obj/item/roguecoin/matthios_reject_stack // TA EDIT START
	var/matthios_reject_direction
	var/matthios_reject_wall_offset = 0 // TA EDIT END

/obj/structure/roguemachine/proc/shake_on_hit()
	var/oldx = pixel_x
	animate(src, pixel_x = oldx + 2, time = 0.5)
	animate(pixel_x = oldx - 2, time = 0.5)
	animate(pixel_x = oldx, time = 0.5)

/obj/structure/roguemachine/proc/matthios_reject_busy(mob/user) // TA EDIT START
	if(QDELETED(matthios_reject_stack))
		return FALSE
	if(user)
		to_chat(user, span_warning("Механизм занят возвратом поддельных монет."))
	return TRUE // TA EDIT END

/obj/structure/roguemachine/proc/matthios_reject_coin(obj/item/roguecoin/coins, mob/user) // TA EDIT START
	if(!istype(coins) || !coins.matthios_counterfeit || coins.quantity < 1)
		return FALSE
	if(matthios_reject_busy(user))
		return TRUE
	if(!user || !user.Adjacent(src) || coins.loc != user || !user.transferItemToLoc(coins, src))
		return TRUE
	matthios_reject_stack = coins
	matthios_reject_wall_offset = 0
	if(!density)
		if(pixel_y >= 16)
			matthios_reject_wall_offset = NORTH
		else if(pixel_y <= -16)
			matthios_reject_wall_offset = SOUTH
		else if(pixel_x >= 16)
			matthios_reject_wall_offset = EAST
		else if(pixel_x <= -16)
			matthios_reject_wall_offset = WEST
	matthios_reject_direction = matthios_reject_wall_offset ? turn(matthios_reject_wall_offset, 180) : get_dir(src, user)
	if(!matthios_reject_direction)
		matthios_reject_direction = dir
	SStgui.close_uis(src)
	playsound(src, 'sound/misc/coininsert.ogg', 65, FALSE, -1)
	visible_message(span_warning("[src] заглатывает монеты и недовольно скрежещет!"))
	addtimer(CALLBACK(src, PROC_REF(matthios_eject_coin)), 0.6 SECONDS)
	return TRUE // TA EDIT END

/obj/structure/roguemachine/proc/matthios_eject_coin() // TA EDIT START
	if(QDELETED(matthios_reject_stack))
		matthios_reject_stack = null
		return
	var/turf/origin = get_turf(src)
	if(!origin)
		matthios_reject_stack.forceMove(drop_location())
		matthios_reject_stack = null
		return
	if(matthios_reject_wall_offset)
		var/turf/mouth = get_step(origin, matthios_reject_wall_offset)
		if(mouth)
			origin = mouth
	var/obj/item/roguecoin/coin = matthios_reject_stack
	if(coin.quantity > 1)
		var/coin_type = matthios_reject_stack.type
		coin = new coin_type(origin, 1)
		coin.matthios_counterfeit = TRUE
		coin.inherit_matthios_contraband(matthios_reject_stack)
		matthios_reject_stack.set_quantity(matthios_reject_stack.quantity - 1)
	else
		matthios_reject_stack = null
		coin.forceMove(origin)
	playsound(src, 'sound/misc/machineno.ogg', 55, FALSE, -1)
	var/turf/target = get_ranged_target_turf(origin, matthios_reject_direction, 3)
	if(target && target != origin)
		coin.matthios_machine_ejection = TRUE
		if(!coin.throw_at(target, 3, 1, null, FALSE, callback = CALLBACK(coin, TYPE_PROC_REF(/obj/item/roguecoin, matthios_finish_ejection))))
			coin.matthios_machine_ejection = FALSE
	if(matthios_reject_stack)
		addtimer(CALLBACK(src, PROC_REF(matthios_eject_coin)), 0.4 SECONDS) // TA EDIT END

/obj/structure/roguemachine/Destroy() // TA EDIT START
	if(!QDELETED(matthios_reject_stack))
		matthios_reject_stack.forceMove(drop_location())
	matthios_reject_stack = null
	return ..() // TA EDIT END

/obj/structure/roguemachine/ui_status(mob/user, datum/ui_state/state) // TA EDIT START
	if(matthios_reject_busy())
		return UI_CLOSE
	return ..() // TA EDIT END
