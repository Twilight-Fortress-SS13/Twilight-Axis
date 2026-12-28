// Add categories and requisitions as subtypes; the vendor discovers them automatically.
// Each category has an upgrade gate, and an item can require an additional upgrade.
/datum/church_requisition_category
	var/id
	var/name
	var/required_upgrade
	var/locked_message
	var/order = 0

/datum/church_requisition_category/general
	id = "general"
	name = "Общее" // TA EDIT
	required_upgrade = "requisitions"
	locked_message = "Откройте «Церковное снабжение» у алтаря, чтобы заказывать припасы у высшего духовенства." // TA EDIT
	order = 1

/datum/church_requisition_category/medical
	id = "medical"
	name = "Медицина" // TA EDIT
	required_upgrade = "requisitions"
	locked_message = "Откройте «Церковное снабжение» у алтаря, чтобы заказывать припасы у высшего духовенства." // TA EDIT
	order = 2

/datum/church_requisition_category/garments
	id = "garments"
	name = "Одеяния" // TA EDIT
	required_upgrade = "requisitions"
	locked_message = "Откройте «Церковное снабжение» у алтаря, чтобы заказывать припасы у высшего духовенства." // TA EDIT
	order = 3

/datum/church_requisition_category/armory
	id = "armory"
	name = "Доспехи" // TA EDIT
	required_upgrade = "armaments"
	locked_message = "Откройте «Церковное вооружение», чтобы заказывать оружие и доспехи." // TA EDIT
	order = 4

/datum/church_requisition_category/weapons
	id = "weapons"
	name = "Оружие" // TA EDIT
	required_upgrade = "armaments"
	locked_message = "Откройте «Церковное вооружение», чтобы заказывать оружие и доспехи." // TA EDIT
	order = 5

/datum/church_requisition
	var/id
	var/name
	var/category
	var/cost
	var/required_upgrade
	var/item_type
	var/quantity = 1

