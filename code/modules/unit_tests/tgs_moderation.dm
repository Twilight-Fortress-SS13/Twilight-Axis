/datum/unit_test/newdawn_tgs_moderation/Run()
	TEST_ASSERT_EQUAL(nd_discord_id("100000000000000001"), "100000000000000001", "Numeric ID lost precision")
	TEST_ASSERT_EQUAL(nd_discord_id("<@!100000000000000002>"), "100000000000000002", "Mention failed")
	TEST_ASSERT_NULL(nd_discord_id("NotAnId"), "Username accepted")
	var/list/operators = list("100000000000000001" = TRUE, "100000000000000002" = TRUE)
	var/datum/tgs_chat_user/sender = new
	sender.channel = new
	sender.channel.custom_tag = "nd-admin"
	sender.channel.is_admin_channel = TRUE
	sender.mention = "<@100000000000000001>"
	TEST_ASSERT_EQUAL(nd_tgs_operator(sender, operators), "100000000000000001", "Unexpected parsed value")
	sender.mention = "<@!100000000000000002>"
	TEST_ASSERT_EQUAL(nd_tgs_operator(sender, operators), "100000000000000002", "Unexpected parsed value")
	TEST_ASSERT_NULL(nd_tgs_operator(sender, list()), "Expected rejection")
	TEST_ASSERT_NULL(nd_tgs_operator(sender, list("100000000000000002")), "Expected rejection")
	TEST_ASSERT_NULL(nd_tgs_operator(sender, list("100000000000000002" = TRUE, "bad" = TRUE)), "Malformed second ID")
	sender.mention = "100000000000000001"
	TEST_ASSERT_NULL(nd_tgs_operator(sender, operators), "Non-Discord identity accepted")
	sender.id = "100000000000000001"
	sender.mention = "<@100000000000000003>"
	TEST_ASSERT_NULL(nd_tgs_operator(sender, operators), "Expected rejection")
	sender.mention = "<@100000000000000001> extra"
	TEST_ASSERT_NULL(nd_tgs_operator(sender, operators), "Expected rejection")
	sender.mention = "<@100000000000000001>"
	sender.channel.is_private_channel = TRUE
	TEST_ASSERT_NULL(nd_tgs_operator(sender, operators), "Expected rejection")
	sender.channel.is_private_channel = FALSE
	sender.channel.custom_tag = "game-connections"
	TEST_ASSERT_NULL(nd_tgs_operator(sender, operators), "Expected rejection")
	sender.channel.custom_tag = "nd-admin"
	sender.channel.is_admin_channel = FALSE
	TEST_ASSERT_NULL(nd_tgs_operator(sender, operators), "Expected rejection")
	sender.channel = null
	TEST_ASSERT_NULL(nd_tgs_operator(sender, operators), "Expected rejection")
	TEST_ASSERT_NULL(nd_tgs_operator(null, operators), "Expected rejection")
	TEST_ASSERT_EQUAL(nd_moderation_key("SomeUser42"), "someuser42", "Unexpected parsed value")
	TEST_ASSERT_NULL(nd_moderation_key("Some User42"), "Expected rejection")
	TEST_ASSERT_NULL(nd_moderation_key("Some_User"), "Expected rejection")
	TEST_ASSERT_NULL(nd_moderation_reason("  "), "Expected rejection")
	TEST_ASSERT_NULL(nd_moderation_reason("reason\nsecond"), "Expected rejection")
	TEST_ASSERT_EQUAL(nd_ban_minutes("30m"), 30, "Unexpected parsed value")
	TEST_ASSERT_EQUAL(nd_ban_minutes("24h"), 1440, "Unexpected parsed value")
	TEST_ASSERT_EQUAL(nd_ban_minutes("30d"), 43200, "Unexpected parsed value")
	for(var/invalid in list("31d", "-1h", "0h", "forever", "1.5h", "24", "1m;"))
		TEST_ASSERT_NULL(nd_ban_minutes(invalid), "Expected rejection")
	var/datum/tgs_chat_command/ban/command = new
	TEST_ASSERT(findtext(command.Run(sender, "testplayer perm test"), "ban confirm testplayer"), "Missing confirmation")
	var/list/ticket = command.pending["tgs100000000000000001"]
	TEST_ASSERT(ticket, "Missing confirmation state")
	sender.mention = "<@100000000000000002>"
	TEST_ASSERT(findtext(command.Run(sender, "confirm testplayer [ticket["code"]]"), "недействительно"), "Another operator could confirm")
	sender.mention = "<@100000000000000001>"
	TEST_ASSERT(findtext(command.Run(sender, "confirm wrongplayer [ticket["code"]]"), "недействительно"), "Wrong target accepted")
	TEST_ASSERT(!length(command.pending), "Confirmation should be consumed")

/datum/unit_test/newdawn_discord_verification/Run()
	var/key = "newdawnunittest"
	var/author = "100000000000000002"
	var/token = "1234567890abcdef"
	var/list/requests = SSdiscord.account_link_cache
	var/old = requests[key]
	requests[key] = list("until" = world.time + 1 MINUTES, "discord" = author, "code" = token)
	TEST_ASSERT_NULL(SSdiscord.find_challenge("100000000000000001", token), "Wrong Discord user accepted")
	TEST_ASSERT_NULL(SSdiscord.find_challenge(author, "aaaaaaaaaaaaaaaa"), "Wrong code accepted")
	TEST_ASSERT_EQUAL(SSdiscord.find_challenge(author, token), key, "Failed to match a valid request")
	requests[key]["until"] = world.time
	TEST_ASSERT_NULL(SSdiscord.find_challenge(author, token), "Expired verification accepted")
	requests -= key
	if(old)
		requests[key] = old
