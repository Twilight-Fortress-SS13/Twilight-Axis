// The verification relay can only complete an in-game request for its Discord author.
/datum/config_entry/string/newdawn_verify_key
	protection = CONFIG_ENTRY_LOCKED | CONFIG_ENTRY_HIDDEN

/client/verb/linkdiscord()
	set name = "Link Discord Account"
	set desc = ""
	set category = "OOC"

	if(!CONFIG_GET(flag/sql_enabled) || !SSdiscord || !SSdbcore.Connect() || length(CONFIG_GET(string/newdawn_verify_key)) < 32)
		to_chat(src, span_warning("Привязка Discord сейчас недоступна."))
		return
	var/stored_id = SSdiscord.lookup_id(ckey)
	if(stored_id && alert(src, "Заменить привязку Discord [stored_id]?", "Discord", "Да", "Нет") != "Да")
		return
	var/entered_id = input(src, "В Discord включи режим разработчика и скопируй ID своего профиля.", "Discord ID") as text|null
	if(!entered_id)
		return
	entered_id = trim(entered_id)
	if(nd_discord_id(entered_id) != entered_id)
		to_chat(src, span_warning("Нужен числовой Discord ID."))
		return
	var/code = LOWER_TEXT(random_string(16, GLOB.hex_characters))
	SSdiscord.account_link_cache[ckey] = list("discord" = entered_id, "code" = code, "until" = world.time + 5 MINUTES)
	alert(src, "В течение 5 минут отправь в канал #привязка со своего аккаунта Discord:\n!verify [code]", "Привязка Discord")

/datum/world_topic/nd_verify
	keyword = "nd_verify"
	log = FALSE

/datum/world_topic/nd_verify/Run(list/input)
	var/secret = CONFIG_GET(string/newdawn_verify_key)
	if(length(secret) < 32 || !istext(input["secret"]) || input["secret"] != secret || !SSdiscord)
		return "denied"
	var/target = SSdiscord.find_challenge(input["author"], input[keyword])
	if(!target)
		return "invalid"
	// Consume before any yielding DB operation. A retransmission cannot reuse this ticket.
	SSdiscord.account_link_cache -= target
	if(!SSdiscord.link_account(target, input["author"]))
		return "error"
	var/client/player = GLOB.directory[target]
	if(player)
		to_chat(player, span_notice("Discord успешно привязан к вашему аккаунту."))
	return "linked"

/datum/controller/subsystem/discord/proc/find_challenge(author, code)
	if(!istext(author) || !istext(code) || length(code) != 16)
		return
	for(var/player_key in account_link_cache)
		var/list/request = account_link_cache[player_key]
		if(request["until"] > world.time && request["discord"] == author && request["code"] == code)
			return player_key
