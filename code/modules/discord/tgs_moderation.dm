/proc/nd_moderation_key(raw_key)
	if(!istext(raw_key))
		return
	var/static/regex/valid_key = regex(@"^[a-zA-Z0-9]{1,32}$")
	if(valid_key.Find(raw_key) && valid_key.match == raw_key)
		return ckey(raw_key)

/proc/nd_moderation_reason(reason)
	if(!istext(reason))
		return
	reason = trim(reason)
	if(!length(reason) || length_char(reason) > 300 || findtext(reason, "\n") || findtext(reason, ascii2text(13)))
		return
	return html_encode(replacetext(reason, "@", "＠"))

/proc/nd_moderation_protected(target)
	var/client/player = GLOB.directory[target]
	return GLOB.admin_datums[target] || GLOB.deadmins[target] || GLOB.protected_admins[target] || player?.holder

/proc/nd_moderation_log(datum/tgs_chat_user/sender, action, target, reason)
	var/entry = "Discord [sender.mention] | [action] | [target] | Round [GLOB.round_id] | [reason]"
	log_admin_private(entry)
	message_admins(span_adminnotice(entry))

/datum/tgs_chat_command/kick
	name = "kick"
	help_text = "kick <ckey> <reason> — disconnect an online player without banning"
	admin_only = TRUE

/datum/tgs_chat_command/kick/Run(datum/tgs_chat_user/sender, params)
	var/sep = findtext(params, " ")
	var/target = nd_moderation_key(copytext(params, 1, sep))
	var/reason = nd_moderation_reason(copytext(params, sep + 1))
	if(!sep || !target || !reason)
		return "Укажи точный ckey и причину (до 300 символов): !tgs kick ckey причина"
	var/client/player = GLOB.directory[target]
	if(!player || QDELETED(player))
		return "[target] сейчас вне игры."
	if(nd_moderation_protected(target))
		return "Кик администратора через Discord запрещён."
	nd_moderation_log(sender, "kick", target, reason)
	to_chat_immediate(player, span_danger("Администрация отключила вас от сервера. Причина: [reason]"))
	qdel(player)
	return "[target] отключён. Повторный вход разрешён."

/datum/tgs_chat_command/who
	name = "who"
	help_text = "who <character name or ckey> — search the current round"
	admin_only = TRUE

/datum/tgs_chat_command/who/Run(datum/tgs_chat_user/sender, params)
	var/search = trim(params)
	if(!length(search) || length_char(search) > 80)
		return "Поиск в текущем раунде: !tgs who имя или ckey"
	var/list/results = list()
	for(var/character_name in GLOB.character_ckey_list)
		var/player_key = GLOB.character_ckey_list[character_name]
		if(!player_key || (!findtext(character_name, search) && player_key != LOWER_TEXT(search)))
			continue
		var/client/player = GLOB.directory[player_key]
		var/role = player?.mob?.mind?.assigned_role
		results += "[replacetext(character_name, "@", "＠")] — [player_key] ([player ? "онлайн" : "офлайн"][role ? ", [role]" : ""])"
		if(length(results) >= 10)
			results += "Показаны первые 10 совпадений. Уточни имя."
			break
	if(!length(results))
		var/exact = nd_moderation_key(search)
		var/client/online = exact ? GLOB.directory[exact] : null
		if(online)
			return "[exact] — онлайн, в списке персонажей раунда пока нет."
		return "В списке персонажей текущего раунда совпадений нет."
	return "Раунд #[GLOB.round_id]\n[results.Join("\n")]"

/datum/tgs_chat_command/wlcheck
	name = "wlcheck"
	help_text = "wlcheck <ckey> — check whitelist membership and Discord association"
	admin_only = TRUE

/datum/tgs_chat_command/wlcheck/Run(datum/tgs_chat_user/sender, params)
	var/target = nd_moderation_key(params)
	if(!target)
		return help_text
	if(!SSdbcore.Connect())
		return "База недоступна."
	var/datum/DBQuery/query = SSdbcore.NewQuery({"
		SELECT EXISTS(SELECT 1 FROM [format_table_name("whitelist")] WHERE ckey = :target),
			EXISTS(SELECT 1 FROM [format_table_name("discord_ckey_assoc")] WHERE ckey = :target),
			EXISTS(SELECT 1 FROM [format_table_name("player")] WHERE ckey = :target AND discord_id IS NOT NULL AND discord_id <> 0)
	"}, list("target" = target))
	if(query.Execute() && query.NextRow())
		. = "[target] | WL [CONFIG_GET(flag/usewhitelist) ? "включён" : "отключён"] | В списке: [text2num(query.item[1]) ? "да" : "нет"] | Discord в WL: [text2num(query.item[2]) ? "да" : "нет"] | Привязка в игре: [text2num(query.item[3]) ? "да" : "нет"]"
	else
		. = "Ошибка проверки WL. Проверь таблицы whitelist и discord_ckey_assoc."
	qdel(query)

// Strict syntax prevents a misspelled duration from becoming a permanent ban.
/proc/nd_ban_minutes(duration)
	var/static/regex/duration_pattern = regex(@"^([1-9][0-9]{0,4})(m|h|d)$")
	if(!istext(duration) || !duration_pattern.Find(duration) || duration_pattern.match != duration)
		return
	var/minutes = text2num(duration_pattern.group[1])
	switch(duration_pattern.group[2])
		if("h")
			minutes *= 60
		if("d")
			minutes *= 1440
	if(minutes <= 43200)
		return minutes

/datum/tgs_chat_command/bancheck
	name = "bancheck"
	help_text = "bancheck <ckey> — active server bans on the account"
	admin_only = TRUE

/datum/tgs_chat_command/bancheck/Run(datum/tgs_chat_user/sender, params)
	var/target = nd_moderation_key(params)
	if(!target)
		return help_text
	if(!SSdbcore.Connect())
		return "База недоступна."
	var/datum/DBQuery/query = SSdbcore.NewQuery({"
		SELECT id, expiration_time, reason, ip IS NOT NULL OR computerid IS NOT NULL, applies_to_admins
		FROM [format_table_name("ban")] WHERE ckey = :target AND role = 'Server'
		AND unbanned_datetime IS NULL AND (expiration_time IS NULL OR expiration_time > NOW())
		ORDER BY id DESC LIMIT 5
	"}, list("target" = target))
	if(!query.Execute())
		qdel(query)
		return "Ошибка чтения банов."
	var/list/lines = list()
	while(query.NextRow())
		var/reason = copytext_char(query.item[3], 1, 220)
		reason = replacetext(replacetext(reason, "@", "＠"), "`", "'")
		var/restricted = text2num(query.item[4]) || text2num(query.item[5])
		lines += "#[query.item[1]] — [query.item[2] || "бессрочно"] — [reason][restricted ? " (снятие через Banning Panel)" : ""]"
	qdel(query)
	return length(lines) ? "[target] — активные баны по ckey (до 5):\n[lines.Join("\n")]" : "[target] — активных серверных банов по ckey нет."

/datum/tgs_chat_command/ban
	name = "ban"
	help_text = "ban <ckey> <30m|24h|7d|perm> <reason> — server ban by ckey, up to 30 days or perm"
	admin_only = TRUE
	// One expiring confirmation per operator. Never carry it across a restart.
	var/list/pending = list()
	var/list/busy = list()

/datum/tgs_chat_command/ban/Run(datum/tgs_chat_user/sender, params)
	var/actor = "tgs[nd_discord_id(sender.mention)]"
	var/list/parts = splittext(params, " ")
	if(length(parts) < 3)
		return help_text
	var/target = nd_moderation_key(parts[1])
	var/duration = parts[2]
	var/reason = nd_moderation_reason(parts.Join(" ", 3))
	if(parts[1] == "confirm")
		var/list/request = pending[actor]
		pending -= actor
		target = nd_moderation_key(parts[2])
		if(!request || request["until"] <= world.time || request["target"] != target || request["code"] != parts[3] || length(parts) != 3)
			return "Подтверждение недействительно. Повтори запрос на пермабан."
		duration = "perm"
		reason = request["reason"]
	else
		pending -= actor
	var/minutes = nd_ban_minutes(duration)
	if(!target || !reason || (!minutes && duration != "perm"))
		return help_text
	if(nd_moderation_protected(target))
		return "Бан администратора через Discord запрещён."
	if(duration == "perm" && parts[1] != "confirm")
		var/token = "[rand(100000, 999999)]"
		pending[actor] = list("until" = world.time + 60 SECONDS, "target" = target, "reason" = reason, "code" = token)
		return "Пермабан [target]. Причина: [reason]. В течение 60 секунд подтверди: !tgs ban confirm [target] [token]"
	if(busy[target])
		return "Выдача бана для [target] уже выполняется."
	busy[target] = TRUE
	try
		. = issue(sender, actor, target, minutes, reason)
	catch(var/exception/error)
		busy -= target
		throw error
	busy -= target

/datum/tgs_chat_command/ban/proc/issue(datum/tgs_chat_user/sender, actor, target, minutes, reason)
	if(!CONFIG_GET(flag/sql_enabled) || !SSdbcore.Connect() || !GLOB.round_id)
		return "Проверь SQL и номер раунда."
	// Only previously seen accounts. Do not extend or replace an existing ban.
	var/datum/DBQuery/query = SSdbcore.NewQuery({"
		INSERT INTO [format_table_name("ban")]
			(bantime, server_ip, server_port, round_id, role, expiration_time, applies_to_admins,
			 reason, ckey, a_ckey, a_ip, a_computerid, who, adminwho)
		SELECT NOW(), COALESCE(INET_ATON(:server_ip), 0), :port, :round_id, 'Server',
			IF(:minutes IS NULL, NULL, NOW() + INTERVAL :minutes MINUTE), 0,
			:reason, :target, :actor, 0, '', '', ''
		FROM [format_table_name("player")] WHERE ckey = :target
		AND NOT EXISTS (SELECT 1 FROM [format_table_name("admin")] WHERE ckey = :target)
		AND NOT EXISTS (SELECT 1 FROM [format_table_name("ban")] WHERE ckey = :target
			AND role = 'Server' AND unbanned_datetime IS NULL
			AND (expiration_time IS NULL OR expiration_time > NOW()))
		LIMIT 1
	"}, list("server_ip" = world.internet_address || "0.0.0.0", "port" = world.port, "round_id" = GLOB.round_id,
		"minutes" = minutes, "target" = target, "actor" = actor, "reason" = reason))
	if(!query.Execute())
		qdel(query)
		return "Ошибка записи. Проверь !tgs bancheck [target] перед повтором."
	var/ban_id = query.last_insert_id
	var/created = query.affected == 1
	qdel(query)
	if(!created)
		return "У [target] уже есть серверный бан, игрок защищён или отсутствует в базе."
	var/period = minutes ? "[minutes] мин." : "бессрочно"
	nd_moderation_log(sender, "ban #[ban_id] [period]", target, reason)
	var/client/player = GLOB.directory[target]
	if(player && !nd_moderation_protected(target))
		to_chat_immediate(player, span_danger("Бан #[ban_id] ([period]). Причина: [reason]"))
		qdel(player)
	return "Серверный бан #[ban_id] для [target] ([period]). Причина: [reason]"

/datum/tgs_chat_command/unban
	name = "unban"
	help_text = "unban <ban ID> <reason> — revoke one active ckey-only server ban"
	admin_only = TRUE

/datum/tgs_chat_command/unban/Run(datum/tgs_chat_user/sender, params)
	var/sep = findtext(params, " ")
	var/ban_id = copytext(params, 1, sep)
	var/reason = nd_moderation_reason(copytext(params, sep + 1))
	var/static/regex/valid_id = regex(@"^[1-9][0-9]{0,9}$")
	if(!sep || !valid_id.Find(ban_id) || valid_id.match != ban_id || !reason)
		return help_text
	if(!SSdbcore.Connect())
		return "База недоступна."
	var/actor = "tgs[nd_discord_id(sender.mention)]"
	var/datum/DBQuery/query = SSdbcore.NewQuery({"
		SELECT ckey FROM [format_table_name("ban")] WHERE id = :id AND role = 'Server'
		AND ckey IS NOT NULL AND ip IS NULL AND computerid IS NULL AND applies_to_admins = 0
		AND unbanned_datetime IS NULL AND (expiration_time IS NULL OR expiration_time > NOW())
	"}, list("id" = ban_id))
	if(!query.Execute())
		qdel(query)
		return "Ошибка проверки бана."
	var/target = query.NextRow() ? query.item[1] : null
	qdel(query)
	if(!target || nd_moderation_protected(target))
		return "Активный бан по ckey с этим ID не найден или требует снятия в игре."
	query = SSdbcore.NewQuery({"
		UPDATE [format_table_name("ban")] SET unbanned_datetime = NOW(), unbanned_ckey = :actor,
			unbanned_round_id = :round_id, unbanned_ip = 0, unbanned_computerid = ''
		WHERE id = :id AND role = 'Server' AND ckey = :target
		AND ip IS NULL AND computerid IS NULL AND applies_to_admins = 0
		AND unbanned_datetime IS NULL AND (expiration_time IS NULL OR expiration_time > NOW())
	"}, list("id" = ban_id, "actor" = actor, "target" = target, "round_id" = GLOB.round_id))
	var/changed = query.Execute() && query.affected == 1
	qdel(query)
	if(!changed)
		return "Снятие бана не подтверждено. Проверь !tgs bancheck [target]."
	nd_moderation_log(sender, "unban #[ban_id]", target, reason)
	if(GLOB.directory[target])
		build_ban_cache(GLOB.directory[target])
	return "Снят серверный бан #[ban_id] с [target]."
