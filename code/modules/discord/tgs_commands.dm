// TGS numeric IDs can lose precision in DM. Match the entire Discord mention as text.
/datum/config_entry/keyed_list/newdawn_tgs_operator
	key_mode = KEY_MODE_TEXT
	value_mode = VALUE_MODE_FLAG
	protection = CONFIG_ENTRY_LOCKED | CONFIG_ENTRY_HIDDEN

// Discord snowflakes must stay textual, including IDs pasted for whitelist commands.
/proc/nd_discord_id(raw_id)
	if(!istext(raw_id))
		return null
	var/static/regex/valid_id = regex(@"^[1-9][0-9]{16,19}$")
	if(valid_id.Find(raw_id) && valid_id.match == raw_id)
		return raw_id
	var/static/regex/mention = regex(@"^<@!?([1-9][0-9]{16,19})>$")
	if(mention.Find(raw_id) && mention.match == raw_id)
		return mention.group[1]

/proc/nd_tgs_operator(datum/tgs_chat_user/sender, list/operators)
	var/datum/tgs_chat_channel/channel = sender?.channel
	if(!channel || !channel.is_admin_channel || channel.is_private_channel || channel.custom_tag != "nd-admin")
		return null
	if(!istext(sender.mention) || length(operators) != 2)
		return null
	if(copytext(sender.mention, 1, 3) != "<@")
		return null
	for(var/entry in operators)
		if(!istext(entry) || nd_discord_id(entry) != entry)
			return null
	var/discord_id = nd_discord_id(sender.mention)
	if(discord_id && operators[discord_id])
		return discord_id

// All game commands, including legacy commands, pass through this guard.
/datum/tgs_chat_command/proc/RunChecked(datum/tgs_chat_user/sender, params)
	var/operator = nd_tgs_operator(sender, CONFIG_GET(keyed_list/newdawn_tgs_operator))
	if(!operator)
		return new /datum/tgs_message_content("Access denied.")
	log_admin_private("TGS Discord [operator] invoked [name]")
	return Run(sender, params)
