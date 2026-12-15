/proc/ta_oneway_at(turf/T)
	return T && (locate(/obj/effect/oneway) in T)

/proc/ta_oneway_blocks_magic(atom/source, atom/target)
	if(!source || !target || source == target)
		return FALSE
	var/turf/start = get_turf(source)
	var/turf/destination = get_turf(target)
	if(!start || !destination || start == destination)
		return FALSE
	if(ta_oneway_at(start) || ta_oneway_at(destination))
		return TRUE
	if(start.z != destination.z)
		return FALSE

	var/x = start.x
	var/y = start.y
	var/z = start.z
	var/dx = abs(destination.x - x)
	var/dy = abs(destination.y - y)
	var/sx = SIGN(destination.x - x)
	var/sy = SIGN(destination.y - y)
	var/ix = 0
	var/iy = 0
	while(ix < dx || iy < dy)
		var/horizontal = (1 + 2 * ix) * dy
		var/vertical = (1 + 2 * iy) * dx
		if(horizontal == vertical)
			if(ta_oneway_at(locate(x + sx, y, z)) || ta_oneway_at(locate(x, y + sy, z)))
				return TRUE
			x += sx
			y += sy
			ix++
			iy++
		else if(horizontal < vertical)
			x += sx
			ix++
		else
			y += sy
			iy++
		if(ta_oneway_at(locate(x, y, z)))
			return TRUE
	return FALSE

/proc/ta_oneway_magic_range(radius, atom/center)
	. = list()
	if(!center)
		return
	var/turf/origin = get_turf(center)
	if(!origin)
		return
	for(var/turf/T in range(radius, origin))
		if(!ta_oneway_blocks_magic(origin, T))
			. += T
