// Модульно оверрайдим оффовский селектор гемов, превращая его в селектор скинов из staff_skins.dm

/datum/class_choice/implement
	name = "Staff Appearance"
	desc = "Choose how your staff looks."
	slot = "backr"

	// У оффов тип посоха записывается в option, для оверрайда мы записываем его в отдельную переменную
	var/staff_type
	// Ключ для GLOB.implement_choices[tier], чтобы спавнить посохи с конкретным гемом
	var/staff_key

	// Ключ скинсета в GLOB.staff_skins
	var/skin_set = "wooden"

/datum/class_choice/implement/New()
	..()

	var/list/staffs = GLOB.implement_choices[tier]
	staff_type = staffs[staff_key || staffs[1]]

	// Заменяем options из базового класса на скины
	options = get_staff_skin_choices(skin_set)

// Вместо option возвращаем фиксированный staff_type, наша option роляет только в post_equip
/datum/class_choice/implement/get_row(option)
	var/list/row = list()
	row[slot] = staff_type
	return row

// Этот метод рассчитывает, что посох будет гарантированно появляться в SLOT_BACK_R
// Если скины не будут работать, то его стоит проверять в первую очередь
/datum/class_choice/implement/post_equip(mob/living/carbon/human/H, option)
	var/obj/item/rogueweapon/woodstaff/implement/staff = H.get_item_by_slot(SLOT_BACK_R)
	if(!istype(staff) || !staff.get_skin_set())
		return

	var/key = get_staff_skin_choices(skin_set)[option]
	if(key)
		staff.apply_staff_skin(key)

// Некоторые класс выбирают скин для посоха с определенным камнем
/datum/class_choice/implement/ruby
	tier = "greater"
	staff_key = "Rontz Staff"

/datum/class_choice/implement/saffira
	tier = "greater"
	staff_key = "Saffira Staff"

// Desert Rider Sahir имеет условие для выбора скина аналогично классу Witch с Old Magick
/datum/class_choice/implement/desert_rider
	tier = "greater"
	staff_key = "Rontz Staff"
	requires = list("Weapon" = "Rontz Staff")
