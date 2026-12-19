/datum/species
	var/amtfail = 0

/mob/living/carbon/human
	var/char_accent = "No accent"

/datum/species/proc/get_accent_list(mob/living/carbon/human/H, type)
	var/list/accents = list(
	//	"Dwarven accent" = "dwarf_replacement.json",
	//	"Dwarf Gibberish accent" = "dwarf_replacement.json",
		"Otavan accent" = "french_replacement.json",
		"North Elven accent" = "russian_replacement.json",
	//	"East Elven accent" = "korean_replacement.json",
		"Old Imperial accent" = "empire_replacement.json",
		"Grenzelhoftian accent" = "german_replacement.json",
		"Kazengunese accent" = "kazengunese_accent.json",
		"Zybantine (Traditional) accent" = "arabic_replacement.json",
	//	"Otavian accent" = "russian_replacement.json",
		"Hammerholdian accent" = "Anglish.json",
	//	"Aasimari accent" = "proper_replacement.json",
	//	"Sissean accent" = "brazillian_replacement.json",
		"Etruscan accent" = "spanish_replacement.json",
	//	"Half Orc accent" = "middlespeak.json",
	//	"Lupian accent" = "polish_replacement.json",
	//	"Gronn accent" = "mongolian_replacement.json",
	//	"Urban Orc accent" = "norf_replacement.json",
		"Drakian accent" = "hissy_replacement.json",
	//	"Inzectoid accent" = "inzectoid_replacement.json",
	//	"Feline accent" = "feline_replacement.json",
	//	"Slopes accent" = "welsh_replacement.json",
	//	"Axian accent" = "welsh_replacement.json",
		"Abyssal accent" = "abyssal_accent.json",
		"Gyedzenese Accent" = "chinece_replacement.json" // TA ADDITION
	)

	var/filename = accents[H.char_accent]
	if(!filename)
		return null
	if(GLOB.string_cache[filename])
		return GLOB.string_cache[filename]
	strings(filename, "full") //populate glob
	return GLOB.string_cache[filename]

/datum/species/proc/get_accent(mob/living/carbon/human/H)
	return get_accent_list(H)

/datum/species/proc/accent_ignores_language(mob/living/carbon/human/H, spoken_language)
	if(!istype(H) || !H.char_accent || !spoken_language)
		return FALSE

	var/static/list/accent_native_languages = list(
	//	"Dwarven accent"					= list(/datum/language/dwarvish),
	//	"Dwarf Gibberish accent"			= list(/datum/language/dwarvish),
		"Otavan accent"						= list(/datum/language/otavan),
		"North Elven accent"				= list(/datum/language/elvish),
	//	"East Elven accent"					= list(/datum/language/elvish),
	//	"Old Imperial accent"				= list(/datum/language/oldazurian),
		"Grenzelhoftian accent"				= list(/datum/language/grenzelhoftian),
		"Kazengunese accent"				= list(/datum/language/kazengunese),
		"Zybantine (Traditional) accent"	= list(/datum/language/raneshi),
	//	"Otavian accent"					= list(/datum/language/otavan),
		"Hammerholdian accent"				= list(/datum/language/elvish),
	//	"Aasimari accent"					= list(/datum/language/celestial),
	//	"Sissean accent"					= list(/datum/language/sissean),
		"Etruscan accent"					= list(/datum/language/etruscan),
	//	"Half Orc accent"					= list(/datum/language/orcish),
	//	"Lupian accent"						= list(/datum/language/aavnic),
	//	"Gronn accent"						= list(/datum/language/gronnic),
	//	"Urban Orc accent"					= list(/datum/language/orcish),
		"Drakian accent"					= list(/datum/language/draconic),
	//	"Inzectoid accent"					= list(/datum/language/beast),
	//	"Feline accent"						= list(/datum/language/feline),
	//	"Slopes accent"						= list(/datum/language/slopes),
	//	"Axian accent"						= list(/datum/language/axian)
		"Abyssal accent"					= list(/datum/language/abyssal),
		"Gyedzenese accent"					= list(/datum/language/lingyuese)
	)

	var/list/native_languages = accent_native_languages[H.char_accent]
	if(!native_languages)
		return FALSE

	for(var/native_language in native_languages)
		if(ispath(spoken_language))
			if(spoken_language == native_language || ispath(spoken_language, native_language))
				return TRUE
		else if(istype(spoken_language, native_language))
			return TRUE

	return FALSE

#define UNIVERSAL_ACCENT_FILENAME "accent_universal.json"

/datum/species/proc/handle_speech(datum/source, list/speech_args)
	var/mob/living/carbon/human/H = source
	var/message = speech_args[SPEECH_MESSAGE]

	if(!GLOB.string_cache[UNIVERSAL_ACCENT_FILENAME])
		strings(UNIVERSAL_ACCENT_FILENAME, "full") //populate glob
	message = treat_message_accent(message, GLOB.string_cache[UNIVERSAL_ACCENT_FILENAME])

	if(istype(H) && !accent_ignores_language(H, speech_args[SPEECH_LANGUAGE]))
		message = treat_message_accent(message, get_accent(H))

	message = autopunct_bare(message)
	speech_args[SPEECH_MESSAGE] = trim(message)

// TA EDIT START

// Splits a token into prefix punctuation, the word body, and postfix punctuation for accent lookups.
/proc/split_token_affixes(tosplice)
	var/static/list/accent_punctuation = list(
		",", ".", "!", "?", ";", ":", "'", "\"",
		"(", ")", "[", "]", "{", "}",
		"«", "»", "…", "—", "-",
	)
	var/prefix = ""
	var/postfix = ""

	while(length_char(tosplice))
		var/curchar = copytext_char(tosplice, 1, 2)
		if(!(curchar in accent_punctuation))
			break
		prefix += curchar
		tosplice = copytext_char(tosplice, 2)

	while(length_char(tosplice))
		var/curchar = copytext_char(tosplice, length_char(tosplice))
		if(!(curchar in accent_punctuation))
			break
		postfix = curchar + postfix
		tosplice = copytext_char(tosplice, 1, length_char(tosplice))

	return list("prefix" = prefix, "mainpart" = tosplice, "postfix" = postfix)

/proc/treat_message_accent(message, list/accent_list)
	if(!message || !accent_list)
		return message
	if(message[1] == "*") //this is to ignore emotes
		return message

	message = UNLINT(html_decode(message)) // TA EDIT
	var/list/tokens = splittext_char(message, " ")
	var/list/modded_tokens = list()
	var/total_tokens = length_char(tokens)
	var/i = 1

	while(i <= total_tokens)
		var/original_word = tokens[i]
		var/modified_token = original_word
		var/list/split_token = split_token_affixes(original_word)
		var/list/cores = list(split_token["mainpart"])
		var/prefix = split_token["prefix"]
		var/postfix = split_token["postfix"]

		var/matched_hyphenated_phrase = FALSE
		var/skip_accent_modifications = FALSE
		if(accent_list["match_hyphenated_phrases"] && i < total_tokens && length_char(split_token["mainpart"]) && !length_char(postfix))
			var/phrase = split_token["mainpart"]
			var/matched_phrase
			var/matched_phrase_text
			var/matched_postfix
			var/matched_words = 0
			for(var/j = 1; j <= 2 && i + j <= total_tokens; j++)
				var/list/next_token = split_token_affixes(tokens[i + j])
				if(!length_char(next_token["mainpart"]) || length_char(next_token["prefix"]))
					break
				phrase += "-" + next_token["mainpart"]
				var/matching_phrase = accent_list["full"][LOWER_TEXT(phrase)]
				if(matching_phrase)
					matched_phrase = matching_phrase
					matched_phrase_text = phrase
					matched_postfix = next_token["postfix"]
					matched_words = j
				if(length_char(next_token["postfix"]))
					break
			if(matched_phrase)
				if(islist(matched_phrase))
					matched_phrase = pick(matched_phrase)
				modified_token = prefix + match_case(matched_phrase_text, matched_phrase) + matched_postfix
				matched_hyphenated_phrase = TRUE
				i += matched_words

		// multi-words (max 2 words)
		if(!matched_hyphenated_phrase && accent_list["multi"])
			for(var/j = 1; j <= 2 && (i + j - 1) <= total_tokens; j++)
				if(j > 1)
					var/list/next_part = split_token_affixes(tokens[i + j - 1])
					cores += next_part["mainpart"]
					postfix = next_part["postfix"]

				var/phrase = jointext(cores, " ")
				if(!phrase)
					continue

				var/matching_phrase = accent_list["multi"][LOWER_TEXT(phrase)]
				if(islist(matching_phrase)) //delete this and all corresponding list entries from json if perf is an issue
					matching_phrase = pick(matching_phrase)

				if(matching_phrase)
					var/replacement = match_case(phrase, matching_phrase)
					modified_token = prefix + replacement + postfix
					i += (j - 1) // Skip ahead past matched words
					break

		// single words
		if(!matched_hyphenated_phrase && modified_token == original_word)
			var/mainpart = split_token["mainpart"]
			if(mainpart)
				var/matching_token = accent_list["full"][LOWER_TEXT(mainpart)] //full word match using dict, lowercase here but ignore case in regex

				if(islist(matching_token)) //delete this and all corresponding list entries from json if perf is an issue
					matching_token = pick(matching_token)

				if(matching_token)
					var/replacement = match_case(mainpart, matching_token)
					modified_token = split_token["prefix"] + replacement + split_token["postfix"]
					if(accent_list["preserve_identity_matches"] && LOWER_TEXT(mainpart) == LOWER_TEXT(matching_token))
						skip_accent_modifications = TRUE

		if(!skip_accent_modifications && accent_list["preserve_word_affixes"])
			var/list/modified_parts = split_token_affixes(modified_token)
			var/list/word_parts = splittext_char(modified_parts["mainpart"], "-")
			for(var/part_index = 1; part_index <= length(word_parts); part_index++)
				if(length_char(word_parts[part_index]))
					word_parts[part_index] = apply_accent_modifications(word_parts[part_index], accent_list)
			modified_token = modified_parts["prefix"] + jointext(word_parts, "-") + modified_parts["postfix"]
		else if(!skip_accent_modifications)
			modified_token = apply_accent_modifications(modified_token, accent_list)
		modded_tokens += modified_token
		i++

	// while end
	var/final_text = jointext(modded_tokens, " ")
	return html_encode(final_text)

/proc/apply_accent_modifications(text, list/accent_list)
	//These are barely okay because they aren't yet 1000 words like fullword. Use these sparingly or preferably not at all until we can offload regex to rustg
	//it is inarguably incorrect behaviour to break the prefix/suffix loops on the first match but for the sake of performance we break and
	//trust the accent json is structured intelligently

	// startswith.
	for(var/prefix in accent_list["start"])
		if(findtext(text, prefix) == 1)
			var/accent_prefix = accent_list["start"][prefix]
			var/picked_prefix = ""
			if(islist(accent_prefix))
				picked_prefix = pick(accent_prefix)
			else
				picked_prefix = accent_prefix
			var/original_match = copytext_char(text, 1, 1 + length(prefix))
			var/replacement = match_case(original_match, picked_prefix)
			text = replacetextEx_char(text, regex("^" + prefix, "i"), replacement)
			break //remove this for potentially more fidelity and marginally less performance

	// endswith
	for(var/suffix in accent_list["end"])
		if(findtext(text, suffix, length(text) - length(suffix) + 1))
			var/accent_suffix = accent_list["end"][suffix]
			var/picked_suffix = ""
			if(islist(accent_suffix))
				picked_suffix = pick(accent_suffix)
			else
				picked_suffix = accent_suffix
			if(accent_list["preserve_word_affixes"])
				var/original_suffix = copytext_char(text, length_char(text) - length_char(suffix) + 1)
				picked_suffix = match_case(original_suffix, picked_suffix)
			text = replacetextEx_char(text, regex(suffix + "$", "i"), picked_suffix)
			break //remove this for potentially more fidelity and marginally less performance

	// syllable (match all)
	for(var/syllable in accent_list["syllable"])
		var/accent_syllable = accent_list["syllable"][syllable]
		var/picked_syllable = ""
		if(islist(accent_syllable))
			picked_syllable = pick(accent_syllable)
		else
			picked_syllable = accent_syllable
		text = replacetextEx_char(text, uppertext(syllable), uppertext(picked_syllable))
		text = replacetextEx_char(text, syllable, picked_syllable)

	if(accent_list["syllable_once"])
		text = ta_apply_accent_syllables_once(text, accent_list["syllable_once"])

	return text

/proc/ta_apply_accent_syllables_once(message, list/replacements)
	if(!istext(message) || !length_char(message) || !length(replacements))
		return message

	var/output = ""
	var/message_length = length_char(message)
	var/position = 1
	var/uppercase_word = FALSE
	if(message_length > 1 && message == uppertext(message) && message != LOWER_TEXT(message))
		var/list/token_parts = split_token_affixes(message)
		uppercase_word = length_char(token_parts["mainpart"]) > 1

	while(position <= message_length)
		var/match_length = 0
		var/matched_replacement
		for(var/sequence in replacements)
			var/sequence_length = length_char(sequence)
			if(sequence_length <= match_length || position + sequence_length - 1 > message_length)
				continue
			var/original_segment = copytext_char(message, position, position + sequence_length)
			if(LOWER_TEXT(original_segment) != sequence)
				continue
			match_length = sequence_length
			matched_replacement = replacements[sequence]

		if(match_length)
			var/original_segment = copytext_char(message, position, position + match_length)
			if(!uppercase_word && match_length == 1 && original_segment == uppertext(original_segment) && original_segment != LOWER_TEXT(original_segment))
				output += capitalize(matched_replacement)
			else
				output += match_case(original_segment, matched_replacement)
			position += match_length
			continue

		output += copytext_char(message, position, position + 1)
		position++

	return output

// TA EDIT END

/proc/match_case(original, replacement)
	if(original == uppertext(original))
		return uppertext(replacement)
	if(original == LOWER_TEXT(original))
		return LOWER_TEXT(replacement)
	if(original == capitalize(original))
		return capitalize(replacement)
	return replacement

/proc/accent_emote_quotes(message)
	// Stop early for messages with no quotes to handle.
	if(!message)
		return message
	if(!findtext(message, "\"") && !findtext(message, "&#34;") && !findtext(message, "&quot;"))
		return message

	// Built once. Matches an opening quote in any of its three forms
	var/static/regex/quote_regex = regex(@{"(&#34;|&quot;|")([\S\s\n]*?)(&#34;|&quot;|")"})
	if(!GLOB.string_cache[UNIVERSAL_ACCENT_FILENAME])
		strings(UNIVERSAL_ACCENT_FILENAME, "full")
	var/search_pos = 1

	while(quote_regex.Find(message, search_pos))
		var/match_at = quote_regex.index
		var/match_len = length(quote_regex.match)
		var/open_quote = quote_regex.group[1]
		var/inner_text = quote_regex.group[2]
		var/close_quote = quote_regex.group[3]
		// Accent only the text inside the quotes.
		var/accented = treat_message_accent(inner_text, GLOB.string_cache[UNIVERSAL_ACCENT_FILENAME])
		// Keep the same quote marks that were matched, whichever form they arrived in.
		var/rebuilt = "[open_quote][accented][close_quote]"
		// Put the accented text (with its quotes) back into the message.
		message = copytext(message, 1, match_at) + rebuilt + copytext(message, match_at + match_len)

		// Move past what we just wrote so we don't scan it again.
		search_pos = match_at + length(rebuilt)
	return message

#undef UNIVERSAL_ACCENT_FILENAME
