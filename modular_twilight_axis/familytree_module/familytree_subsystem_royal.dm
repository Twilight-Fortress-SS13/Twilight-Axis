/datum/controller/subsystem/familytree/proc/ensure_royal_partner_job_baselines()
	if(royal_partner_job_baselines.len)
		return TRUE

	var/datum/job/consort_job = find_job_by_type(/datum/job/roguetown/lady)
	var/datum/job/suitor_job = find_job_by_type(/datum/job/roguetown/suitor)
	var/datum/job/harem_job = find_job_by_type(/datum/job/roguetown/harem)

	if(consort_job)
		royal_partner_job_baselines["consort"] = list(
			"forbidden_races" = islist(consort_job.forbidden_races) ? consort_job.forbidden_races.Copy() : list(),
			"allowed_sexes" = islist(consort_job.allowed_sexes) ? consort_job.allowed_sexes.Copy() : list(),
			"total_positions" = consort_job.total_positions,
			"spawn_positions" = consort_job.spawn_positions,
		)

	if(suitor_job)
		royal_partner_job_baselines["suitor"] = list(
			"forbidden_races" = islist(suitor_job.forbidden_races) ? suitor_job.forbidden_races.Copy() : list(),
			"allowed_sexes" = islist(suitor_job.allowed_sexes) ? suitor_job.allowed_sexes.Copy() : list(),
			"total_positions" = suitor_job.total_positions,
			"spawn_positions" = suitor_job.spawn_positions,
		)

	if(harem_job)
		royal_partner_job_baselines["harem"] = list(
			"forbidden_races" = islist(harem_job.forbidden_races) ? harem_job.forbidden_races.Copy() : list(),
			"allowed_sexes" = islist(harem_job.allowed_sexes) ? harem_job.allowed_sexes.Copy() : list(),
			"total_positions" = harem_job.total_positions,
			"spawn_positions" = harem_job.spawn_positions,
		)


	return royal_partner_job_baselines["consort"] && royal_partner_job_baselines["suitor"]

/datum/controller/subsystem/familytree/proc/get_royal_partner_mode_from_preferences(datum/preferences/P)
	if(!P || !familytree_pref_enabled(P.family))
		return "closed"

	if(P.desired_relative_role == RELATIVE_SPOUSE)
		return "consort"

	if(familytree_pref_is_join(P.family) || familytree_pref_is_legacy_spouse(P.family))
		return "suitor"

	if(familytree_pref_is_create(P.family))
		return "consort"

	return "consort"


/datum/controller/subsystem/familytree/proc/duke_forced_hetero_mode(datum/preferences/P)
	if(!P)
		return FALSE
	if(familytree_pref_enabled(P.family))
		return FALSE
	return allow_nobles_in_ruling_family

/datum/controller/subsystem/familytree/proc/get_familytree_species_type_list(list/preferred_species_types) as /list
	var/list/result = list()
	if(!islist(preferred_species_types))
		return result

	for(var/entry in preferred_species_types)
		var/species_type = entry
		if(istext(species_type))
			species_type = GLOB.species_list[species_type]
		if(!ispath(species_type, /datum/species))
			continue
		if(species_type in result)
			continue
		result += species_type

	return result

/datum/controller/subsystem/familytree/proc/get_preference_species_type_list(datum/preferences/P) as /list
	if(!P)
		return list()
	return get_familytree_species_type_list(P.preferred_species_types)

/datum/controller/subsystem/familytree/proc/get_royal_partner_allowed_races(mob/living/carbon/human/duke, datum/preferences/P) as /list
	if(!P)
		return list()

	var/duke_species_type = duke?.dna?.species?.type
	if(!ispath(duke_species_type, /datum/species))
		duke_species_type = P?.pref_species?.type

	if(duke_forced_hetero_mode(P))
		if(ispath(duke_species_type, /datum/species))
			return list(duke_species_type)
		return list()

	switch(P.species_preference_mode)
		if("SAME_TYPE")
			if(ispath(duke_species_type, /datum/species))
				return list(duke_species_type)
		if("SPECIFIC_TYPE")
			var/list/preferred_species = get_preference_species_type_list(P)
			if(preferred_species.len)
				return preferred_species

	return list()

/datum/controller/subsystem/familytree/proc/get_royal_partner_allowed_sexes(mob/living/carbon/human/duke, datum/preferences/P, list/default_sexes) as /list
	var/list/allowed_sexes = islist(default_sexes) ? default_sexes.Copy() : list()
	if(!P)
		return allowed_sexes

	var/duke_body_type = duke?.gender
	if(duke_body_type != MALE && duke_body_type != FEMALE)
		duke_body_type = P?.gender

	if(duke_forced_hetero_mode(P))
		if(duke_body_type == MALE)
			return list(FEMALE)
		if(duke_body_type == FEMALE)
			return list(MALE)
		return allowed_sexes

	switch(P.gender_choice_pref)
		if(SAME_GENDER)
			if(duke_body_type == MALE || duke_body_type == FEMALE)
				return list(duke_body_type)
		if(DIFFERENT_GENDER)
			if(duke_body_type == MALE)
				return list(FEMALE)
			if(duke_body_type == FEMALE)
				return list(MALE)

	return allowed_sexes

/datum/controller/subsystem/familytree/proc/compute_royal_forbidden_races(list/baseline_forbidden, list/allowed_races) as /list
	var/list/result = islist(baseline_forbidden) ? baseline_forbidden.Copy() : list()
	if(!islist(allowed_races) || !allowed_races.len)
		return result
	var/list/all_selectable = familytree_module_get_selectable_species_types()
	for(var/species_type in all_selectable)
		if(!(species_type in allowed_races))
			result |= species_type
	return result

/datum/controller/subsystem/familytree/proc/apply_royal_partner_job_state(job_key, enabled, open_slots = 0, list/allowed_races, list/allowed_sexes)
	if(!ensure_royal_partner_job_baselines())
		return FALSE

	var/datum/job/job = null
	switch(job_key)
		if("consort")
			job = find_job_by_type(/datum/job/roguetown/lady)
		if("suitor")
			job = find_job_by_type(/datum/job/roguetown/suitor)
		if("harem")
			job = find_job_by_type(/datum/job/roguetown/harem)

	var/list/baseline = royal_partner_job_baselines[job_key]
	if(!job || !baseline)
		return FALSE

	var/list/baseline_forbidden_races = baseline["forbidden_races"]
	var/list/baseline_allowed_sexes = baseline["allowed_sexes"]
	job.forbidden_races = islist(baseline_forbidden_races) ? baseline_forbidden_races.Copy() : list()
	job.allowed_sexes = islist(baseline_allowed_sexes) ? baseline_allowed_sexes.Copy() : list()
	job.total_positions = baseline["total_positions"]
	job.spawn_positions = baseline["spawn_positions"]

	if(enabled)
		job.forbidden_races = compute_royal_forbidden_races(baseline_forbidden_races, allowed_races)
		job.allowed_sexes = islist(allowed_sexes) ? allowed_sexes.Copy() : list()
		job.total_positions = open_slots
		job.spawn_positions = open_slots
	else
		job.total_positions = 0
		job.spawn_positions = 0

	return TRUE

/datum/controller/subsystem/familytree/proc/reset_royal_partner_jobs()
	current_royal_partner_owner = null
	current_royal_partner_mode = "closed"
	current_royal_partner_snapshot = list()

	apply_royal_partner_job_state("consort", FALSE)
	apply_royal_partner_job_state("suitor", FALSE)
	apply_royal_partner_job_state("harem", FALSE)

/datum/controller/subsystem/familytree/proc/refresh_royal_partner_jobs(mob/living/carbon/human/duke, datum/preferences/P)
	if(!duke?.client)
		return FALSE

	if(!ensure_royal_partner_job_baselines())
		return FALSE

	if(!P)
		P = duke.client.prefs
	if(!P)
		return FALSE

	var/datum/job/royal_partner_owner_job = get_familytree_job(duke)
	if(istype(royal_partner_owner_job, /datum/job/roguetown/sultan))
		return refresh_sultan_harem_jobs(duke, P)

	if(current_royal_partner_owner == duke && current_royal_partner_snapshot.len)
		return TRUE

	if(current_royal_partner_owner && current_royal_partner_owner != duke)
		return FALSE

	load_familytree_runtime_preferences(duke, P)

	var/mode = get_royal_partner_mode_from_preferences(P)
	var/list/consort_baseline = royal_partner_job_baselines["consort"]
	var/list/suitor_baseline = royal_partner_job_baselines["suitor"]
	if(!consort_baseline || !suitor_baseline)
		return FALSE

	var/list/consort_allowed_races = get_royal_partner_allowed_races(duke, P)
	var/list/consort_allowed_sexes = get_royal_partner_allowed_sexes(duke, P, consort_baseline["allowed_sexes"])
	var/list/suitor_allowed_races = get_royal_partner_allowed_races(duke, P)
	var/list/suitor_allowed_sexes = get_royal_partner_allowed_sexes(duke, P, suitor_baseline["allowed_sexes"])

	switch(mode)
		if("consort")
			apply_royal_partner_job_state("consort", TRUE, 1, consort_allowed_races, consort_allowed_sexes)
			apply_royal_partner_job_state("suitor", FALSE)
		if("suitor")
			apply_royal_partner_job_state("consort", FALSE)
			apply_royal_partner_job_state("suitor", TRUE, 2, suitor_allowed_races, suitor_allowed_sexes)
		else
			apply_royal_partner_job_state("consort", FALSE)
			apply_royal_partner_job_state("suitor", FALSE)

	var/effective_gender_pref = P.gender_choice_pref
	var/effective_species_mode = P.species_preference_mode
	var/effective_anatomy = P.preferred_species_anatomy
	if(duke_forced_hetero_mode(P))
		effective_gender_pref = DIFFERENT_GENDER
		effective_species_mode = "SAME_TYPE"
		effective_anatomy = 0

	current_royal_partner_owner = duke
	current_royal_partner_mode = mode
	current_royal_partner_snapshot = list(
		"family" = duke.familytree_pref,
		"duke_gender" = duke.gender,
		"duke_pronouns" = duke.pronouns,
		"duke_species_type" = duke.dna?.species?.type,
		"gender_choice_pref" = effective_gender_pref,
		"species_preference_mode" = effective_species_mode,
		"preferred_species_types" = islist(duke.preferred_species_types) ? duke.preferred_species_types.Copy() : list(),
		"preferred_species_anatomy" = effective_anatomy,
		"setspouse" = duke.setspouse,
	)
	return TRUE

/datum/controller/subsystem/familytree/proc/get_royal_partner_job_key(role_or_job)
	var/datum/job/job = resolve_job_datum(role_or_job)
	if(is_royal_harem_job(job))
		return "harem"
	if(is_royal_consort_job(job))
		return "consort"
	if(is_royal_suitor_job(job))
		return "suitor"
	return null

/datum/controller/subsystem/familytree/proc/royal_partner_species_match(datum/preferences/P)
	if(!P)
		return FALSE

	var/species_type = P.pref_species?.type
	if(!ispath(species_type, /datum/species))
		return FALSE

	var/preference_mode = current_royal_partner_snapshot["species_preference_mode"]
	var/duke_species_type = current_royal_partner_snapshot["duke_species_type"]
	var/list/preferred_species_types = current_royal_partner_snapshot["preferred_species_types"]

	if(!islist(preferred_species_types))
		preferred_species_types = list()

	var/list/resolved_species = list()
	for(var/entry in preferred_species_types)
		var/species_entry = entry
		if(istext(species_entry))
			species_entry = GLOB.species_list[species_entry]
		if(ispath(species_entry, /datum/species))
			resolved_species += species_entry

	switch(preference_mode)
		if("SAME_TYPE")
			return species_type == duke_species_type
		if("SPECIFIC_TYPE")
			return species_type in resolved_species

	return TRUE

/datum/controller/subsystem/familytree/proc/royal_partner_gender_match(datum/preferences/P)
	if(!P)
		return FALSE

	var/gender_pref = current_royal_partner_snapshot["gender_choice_pref"]
	if(!gender_pref || gender_pref == ANY_GENDER)
		return TRUE

	var/duke_pronouns = current_royal_partner_snapshot["duke_pronouns"]
	var/candidate_pronouns = P.pronouns
	if(!isnull(duke_pronouns) && !isnull(candidate_pronouns))
		if(gender_pref == SAME_GENDER)
			return duke_pronouns == candidate_pronouns
		if(gender_pref == DIFFERENT_GENDER)
			return duke_pronouns != candidate_pronouns

	var/duke_gender = current_royal_partner_snapshot["duke_gender"]
	var/candidate_gender = P.gender
	if(gender_pref == SAME_GENDER)
		return duke_gender == candidate_gender
	if(gender_pref == DIFFERENT_GENDER)
		return duke_gender != candidate_gender

	return TRUE

/datum/controller/subsystem/familytree/proc/royal_partner_anatomy_match(datum/preferences/P)
	if(!P)
		return FALSE

	var/anatomy_pref = current_royal_partner_snapshot["preferred_species_anatomy"]
	switch(anatomy_pref)
		if(0)
			return TRUE
		if(1)
			return P.familytree_module_has_penis()
		if(2)
			return P.familytree_module_has_vagina()

	return TRUE

/datum/controller/subsystem/familytree/proc/royal_partner_name_match(datum/preferences/P)
	if(!P)
		return FALSE

	var/required_name = current_royal_partner_snapshot["setspouse"]
	if(!istext(required_name) || !length(required_name))
		return TRUE

	return familytree_names_match(P.real_name, required_name)

/datum/controller/subsystem/familytree/proc/royal_partner_candidate_allowed(client/C, role_or_job)
	if(!C?.prefs || !current_royal_partner_owner || !current_royal_partner_snapshot.len)
		return FALSE

	var/job_key = get_royal_partner_job_key(role_or_job)
	if(!job_key || current_royal_partner_mode != job_key)
		return FALSE

	var/datum/preferences/P = C.prefs
	var/datum/job/job = resolve_job_datum(role_or_job)
	if(job?.title)
		P = C.prefs.get_job_prefs(job.title)
	if(!royal_partner_species_match(P))
		return FALSE
	if(!royal_partner_gender_match(P))
		return FALSE
	if(!royal_partner_anatomy_match(P))
		return FALSE
	if(job_key == "consort" && !royal_partner_name_match(P))
		return FALSE

	return TRUE

/datum/controller/subsystem/familytree/proc/run_royal_hand_assignment_offer(mob/living/carbon/human/H)
	if(round_disabled)
		if(H && !QDELETED(H))
			H.familytree_assignment_scheduled = FALSE
		return
	ftlog("run_royal_hand_assignment_offer: [H?.real_name] ([H?.ckey])")
	if(!H || QDELETED(H))
		return
	var/block_reason = get_familytree_runtime_block_reason(H, TRUE)
	if(block_reason == "dead")
		pause_familytree_human(H, "royal hand offer deferred: dead")
		return
	if(block_reason == "no client")
		H.familytree_assignment_scheduled = FALSE
		return
	if(block_reason)
		unsubscribe_familytree_human(H, "royal hand offer aborted: [block_reason]")
		return
	if(H.family_datum)
		H.familytree_assignment_scheduled = FALSE
		stop_tracking_human(H, "royal hand offer skipped; family already assigned")
		return
	H.familytree_assignment_scheduled = FALSE
	if(!GetCurrentMonarch())
		fallback_royal_hand_to_local(H, "no monarch for royal hand family")
		return
	INVOKE_ASYNC(src, PROC_REF(do_royal_hand_assignment_offer), H)

/datum/controller/subsystem/familytree/proc/do_royal_hand_assignment_offer(mob/living/carbon/human/H)
	if(round_disabled)
		if(H && !QDELETED(H))
			H.familytree_assignment_scheduled = FALSE
		return
	if(!H?.client || H.family_datum)
		return
	var/datum/family_member/monarch = GetCurrentMonarch()
	if(!monarch?.person)
		fallback_royal_hand_to_local(H, "no monarch for royal hand family")
		return

	var/result = tgui_alert(H, "Герцог [monarch.person.real_name] уже в раунде. Хотите стать частью его семьи как родственник?\n\nЕсли отказаться, семейная система продолжит работать по вашим обычным настройкам.", "Герцогская семья", list("Да", "Нет"), 60 SECONDS)

	if(!H || QDELETED(H) || H.family_datum)
		return
	if(result == "Да")
		ftlog("ROYAL HAND OFFER: [H.real_name] accepted ruling family")
		AddRoyal(H, FAMILY_OMMER)
	else
		ftlog("ROYAL HAND OFFER: [H.real_name] declined ruling family")
		fallback_royal_hand_to_local(H, "royal hand declined ruling family")

/datum/controller/subsystem/familytree/proc/fallback_royal_hand_to_local(mob/living/carbon/human/H, reason)
	if(!H || QDELETED(H) || H.family_datum)
		return
	H.familytree_assignment_scheduled = FALSE
	if(familytree_pref_enabled(H.familytree_pref))
		var/timer = rand(1, 10)
		ftlog("ROYAL HAND FALLBACK: [H.real_name] normal pref=[H.familytree_pref] timer=[timer]s reason=[reason]")
		H.familytree_assignment_scheduled = TRUE
		addtimer(CALLBACK(src, PROC_REF(run_local_assignment), H, H.familytree_pref), timer SECONDS)
		return
	stop_tracking_human(H, reason)

/datum/controller/subsystem/familytree/proc/AddRoyal(mob/living/carbon/human/H, status)
	if(round_disabled)
		if(H && !QDELETED(H))
			H.familytree_assignment_scheduled = FALSE
		return
	if(!H)
		return
	var/block_reason = get_familytree_runtime_block_reason(H, TRUE)
	if(block_reason == "dead")
		pause_familytree_human(H, "royal assignment blocked: dead")
		return
	if(block_reason == "no client")
		return
	if(block_reason)
		unsubscribe_familytree_human(H, "royal assignment blocked: [block_reason]")
		return
	if(status == FAMILY_OMMER && !GetCurrentMonarch())
		fallback_royal_hand_to_local(H, "royal hand assignment blocked: no monarch")
		return
	if(!ruling_family.housename)
		ruling_family.housename = " Royal"
	var/datum/family_member/member = ruling_family.CreateFamilyMember(H)
	if(!member)
		stop_tracking_human(H, "royal assignment failed; member creation returned null")
		return

	var/generated_lineage = !ruling_family.founder
	if(!familytree_link_royal_member(member, status))
		stop_tracking_human(H, "royal assignment failed; lineage link failed")
		return
	familytree_admin_log_house_assignment(H, ruling_family, generated_lineage ? "generated ruling family lineage as [status]" : "joined ruling family as [status]")
	H.ShowFamilyUI(TRUE)
	stop_tracking_human(H, "royal assignment completed")
	schedule_royal_spouse_search(H)
	if(is_royal_monarch_job(get_familytree_job(H)))
		ask_monarch_noble_permission(H)

/datum/controller/subsystem/familytree/proc/familytree_add_royal_parent(datum/family_member/child, datum/family_member/parent)
	if(!child?.person || !parent?.person || child == parent)
		return FALSE
	var/list/parents = child.get_parent_members()
	if(parent in parents)
		return TRUE
	if(parents.len >= 2 || child.IsAncestorOf(parent))
		return FALSE
	var/datum/family_member/other_parent = parents.len ? parents[1] : null
	var/biological = familytree_biological_parent_pair_allowed(parent.person, other_parent?.person, child.person, ruling_family)
	var/was_adopted = child.adoption_status
	if(!biological)
		child.adoption_status = TRUE
	if(!child.AddParent(parent))
		child.adoption_status = was_adopted
		return FALSE
	if(child.adoption_status != was_adopted)
		graph_sync_adoption_status(child.person, child.adoption_status)
	return TRUE

/datum/controller/subsystem/familytree/proc/familytree_replace_royal_placeholder(datum/family_member/monarch, datum/family_member/placeholder)
	if(!monarch?.person || !placeholder?.royal_lineage_placeholder || monarch == placeholder)
		return FALSE
	monarch.generation = placeholder.generation
	for(var/datum/family_member/parent as anything in placeholder.get_parent_members())
		familytree_add_royal_parent(monarch, parent)
	for(var/datum/family_member/child as anything in placeholder.get_child_members())
		child.RemoveParent(placeholder)
		familytree_add_royal_parent(child, monarch)
	var/mob/living/carbon/human/old_person = placeholder.person
	ruling_family.founder = monarch
	ruling_family.house_leader = monarch
	ruling_family.dominant_species = monarch.person.dna?.species?.type
	ruling_family.RemoveFamilyMember(placeholder)
	qdel(placeholder)
	if(old_person)
		qdel(old_person)
	ta_apply_pending_royal_ancestor()
	return TRUE

/datum/controller/subsystem/familytree/proc/familytree_link_royal_member(datum/family_member/member, status)
	if(!member?.person || member.family != ruling_family)
		return FALSE
	var/datum/job/job = get_familytree_job(member.person)
	var/is_monarch = is_royal_monarch_job(job)
	if(!ruling_family.founder)
		if(is_monarch)
			GenerateRoyalLineage(member, status)
		else
			var/mob/living/carbon/human/dummy/ancestor = new()
			ancestor.age = AGE_OLD
			ancestor.gender = MALE
			ancestor.real_name = GenerateRoyalName(ancestor.gender, 12)
			set_species_type(ancestor, member.person.dna?.species?.type)
			var/datum/family_member/placeholder = ruling_family.CreateFamilyMember(ancestor)
			if(!placeholder)
				qdel(ancestor)
				return FALSE
			placeholder.royal_lineage_placeholder = TRUE
			GenerateRoyalLineage(placeholder, FAMILY_FATHER)
	if(is_monarch)
		if(ruling_family.founder?.royal_lineage_placeholder)
			familytree_replace_royal_placeholder(member, ruling_family.founder)
		member.generation = 12
		ruling_family.house_leader = member
		for(var/datum/family_member/pending as anything in ruling_family.members)
			if(pending == member || !pending.royal_spouse_pending || !pending.person || !is_royal_consort_job(get_familytree_job(pending.person)))
				continue
			var/list/existing_spouses = familytree_current_spouses(pending.person)
			if(!existing_spouses.len && !ruling_family.MarryMembers(member, pending))
				continue
			pending.royal_spouse_pending = FALSE
	else if(is_royal_consort_job(job))
		member.generation = 12
		var/datum/family_member/monarch = GetCurrentMonarch()
		if(monarch && monarch != member)
			var/list/existing_spouses = familytree_current_spouses(member.person)
			if(!existing_spouses.len && !ruling_family.MarryMembers(monarch, member))
				return FALSE
		else
			member.royal_spouse_pending = TRUE
	else if(status == FAMILY_PROGENY)
		var/datum/family_member/parent = GetCurrentMonarch() || ruling_family.founder
		if(!familytree_add_royal_parent(member, parent))
			return FALSE
	else if(status == FAMILY_OMMER)
		CreateBranchFamily(member)
	familytree_complete_royal_parentage()
	return TRUE

/datum/controller/subsystem/familytree/proc/familytree_complete_royal_parentage()
	var/datum/family_member/monarch = GetCurrentMonarch()
	if(!monarch)
		return
	var/list/spouses = monarch.get_spouse_members()
	for(var/datum/family_member/child as anything in ruling_family.members)
		if(!child.person || !is_royal_progeny_job(get_familytree_job(child.person)))
			continue
		var/list/parents = child.get_parent_members()
		if(!(monarch in parents) || parents.len >= 2)
			continue
		for(var/datum/family_member/spouse as anything in spouses)
			if(!spouse.person || !is_royal_consort_job(get_familytree_job(spouse.person)))
				continue
			if(familytree_add_royal_parent(child, spouse))
				break

/datum/controller/subsystem/familytree/proc/GetCurrentMonarch()
	for(var/datum/family_member/member as anything in ruling_family?.members)
		if(member?.person && !QDELETED(member.person) && !member.royal_lineage_placeholder && is_royal_monarch_job(get_familytree_job(member.person)))
			return member
	return null

/datum/controller/subsystem/familytree/proc/CreateBranchFamily(datum/family_member/hand_member)
	var/datum/family_member/monarch = GetCurrentMonarch()
	if(!monarch)
		return

	hand_member.generation = monarch.generation

	var/list/monarch_parents = monarch.get_parent_members()
	if(monarch_parents.len)
		var/datum/family_member/monarch_parent = monarch_parents[1]
		var/datum/family_member/monarch_parent_second = monarch_parents.len > 1 ? monarch_parents[2] : null
		if(monarch_parent)
			hand_member.AddParent(monarch_parent)
		if(monarch_parent_second)
			hand_member.AddParent(monarch_parent_second)

/datum/controller/subsystem/familytree/proc/GenerateRoyalLineage(datum/family_member/current_royal, status)
	if(!current_royal?.person)
		return

	ruling_family.founder = current_royal
	current_royal.generation = 12

	ruling_family.dominant_species = current_royal.person.dna.species.type

	var/datum/family_member/current_ancestor = current_royal
	var/list/age_progression = list(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD, AGE_OLD)

	for(var/i = current_royal.generation - 1; i >= 6; i--)
		var/mob/living/carbon/human/dummy/ancestor = new()
		ancestor.age = age_progression[min(current_royal.generation - i, age_progression.len)]
		ancestor.gender = prob(50) ? MALE : FEMALE
		ancestor.real_name = GenerateRoyalName(ancestor.gender, i)
		set_species_type(ancestor, ruling_family.dominant_species)
		var/datum/family_member/parent = ruling_family.CreateFamilyMember(ancestor)
		parent.generation = i

		var/mob/living/carbon/human/dummy/spouse = new()
		spouse.age = ancestor.age
		spouse.gender = ancestor.gender == MALE ? FEMALE : MALE
		spouse.real_name = GenerateRoyalName(spouse.gender, i)
		set_species_type(spouse, ruling_family.dominant_species)
		var/datum/family_member/parent_spouse = ruling_family.CreateFamilyMember(spouse)
		parent_spouse.generation = i

		ruling_family.MarryMembers(parent, parent_spouse)
		current_ancestor.AddParent(parent)
		current_ancestor.AddParent(parent_spouse)

		var/sibling_rolls = 0
		if(prob(60))
			sibling_rolls = 1
		if(prob(25))
			sibling_rolls = 2
		for(var/s_idx = 1, s_idx <= sibling_rolls, s_idx++)
			var/mob/living/carbon/human/dummy/sibling = new()
			sibling.age = pick(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD)
			sibling.gender = prob(50) ? MALE : FEMALE
			sibling.real_name = GenerateRoyalName(sibling.gender, i + 1)
			set_species_type(sibling, ruling_family.dominant_species)
			var/datum/family_member/sibling_member = ruling_family.CreateFamilyMember(sibling)
			sibling_member.generation = i + 1
			sibling_member.AddParent(parent)
			sibling_member.AddParent(parent_spouse)

			var/datum/family_member/sibling_spouse_member = null
			if(prob(55))
				var/mob/living/carbon/human/dummy/sibling_spouse = new()
				sibling_spouse.age = sibling.age
				sibling_spouse.gender = sibling.gender == MALE ? FEMALE : MALE
				sibling_spouse.real_name = GenerateRoyalName(sibling_spouse.gender, i + 1)
				set_species_type(sibling_spouse, ruling_family.dominant_species)
				sibling_spouse_member = ruling_family.CreateFamilyMember(sibling_spouse)
				sibling_spouse_member.generation = i + 1
				ruling_family.MarryMembers(sibling_member, sibling_spouse_member)

			if(sibling_spouse_member && prob(45))
				var/cousin_count = prob(30) ? 2 : 1
				for(var/c_idx = 1, c_idx <= cousin_count, c_idx++)
					var/mob/living/carbon/human/dummy/cousin = new()
					cousin.age = AGE_ADULT
					cousin.gender = prob(50) ? MALE : FEMALE
					cousin.real_name = GenerateRoyalName(cousin.gender, i + 2)
					set_species_type(cousin, ruling_family.dominant_species)
					var/datum/family_member/cousin_member = ruling_family.CreateFamilyMember(cousin)
					cousin_member.generation = i + 2
					cousin_member.AddParent(sibling_member)
					cousin_member.AddParent(sibling_spouse_member)

		current_ancestor = parent

	ta_apply_pending_royal_ancestor()

/datum/controller/subsystem/familytree/proc/set_species_type(mob/living/carbon/human/H, species_type)
	if(!H || !species_type)
		return

	var/datum/species/S = new species_type
	H.set_species(S)
	H.dna.species = S

/datum/controller/subsystem/familytree/proc/familytree_species_type_from_name(species_name)
	if(!istext(species_name) || !length(species_name))
		return null
	var/species_type = GLOB.species_list[species_name]
	if(ispath(species_type, /datum/species))
		return species_type
	return null

/datum/controller/subsystem/familytree/proc/familytree_create_commoner_parent(datum/heritage/house, parent_name, parent_species_name, parent_gender, default_species_type, parent_generation)
	if(!house || !istext(parent_name) || !length(parent_name))
		return null
	var/chosen_species_type = familytree_species_type_from_name(parent_species_name) || default_species_type
	var/mob/living/carbon/human/dummy/parent_mob = new()
	parent_mob.gender = parent_gender
	parent_mob.age = AGE_MIDDLEAGED
	parent_mob.real_name = parent_name
	if(chosen_species_type)
		set_species_type(parent_mob, chosen_species_type)

	var/datum/family_member/parent_member = house.CreateCosmeticFamilyMember(parent_mob)
	if(!parent_member)
		return null
	parent_member.generation = parent_generation
	return parent_member

/datum/controller/subsystem/familytree/proc/GenerateCommonerParents(datum/heritage/house, datum/family_member/founder_member)
	if(!house || !founder_member?.person)
		return
	if(istype(founder_member.person, /mob/living/carbon/human/dummy))
		return
	if(founder_member.get_parent_members().len)
		return

	var/mob/living/carbon/human/founder_human = founder_member.person
	var/father_name = istext(founder_human.familytree_father_name) ? founder_human.familytree_father_name : ""
	var/mother_name = istext(founder_human.familytree_mother_name) ? founder_human.familytree_mother_name : ""
	var/father_species_name = istext(founder_human.familytree_father_species) ? founder_human.familytree_father_species : ""
	var/mother_species_name = istext(founder_human.familytree_mother_species) ? founder_human.familytree_mother_species : ""

	if(!length(father_name) && !length(mother_name))
		return

	var/default_species_type = founder_human.dna?.species?.type
	var/parent_generation = founder_member.generation - 1
	var/list/created_parents = list()

	var/datum/family_member/father_member = familytree_create_commoner_parent(house, father_name, father_species_name, MALE, default_species_type, parent_generation)
	if(father_member)
		created_parents += father_member

	var/datum/family_member/mother_member = familytree_create_commoner_parent(house, mother_name, mother_species_name, FEMALE, default_species_type, parent_generation)
	if(mother_member)
		created_parents += mother_member

	for(var/datum/family_member/parent_member as anything in created_parents)
		founder_member.AddParent(parent_member)

	if(father_member && mother_member)
		father_member.AddSpouse(mother_member)

/datum/controller/subsystem/familytree/proc/familytree_get_or_create_shared_parent(datum/heritage/house, datum/family_member/anchor_member)
	if(!house || !anchor_member)
		return null
	var/list/anchor_parents = anchor_member.get_parent_members()
	if(anchor_parents.len)
		return anchor_parents[1]
	var/datum/family_member/phantom = familytree_create_phantom_member(house, anchor_member.generation - 1)
	if(!phantom)
		return null
	if(!anchor_member.AddParent(phantom))
		house.RemoveFamilyMember(phantom)
		return null
	return phantom

/datum/controller/subsystem/familytree/proc/GenerateRandomSiblings(datum/heritage/house, datum/family_member/founder_member, count)
	if(!house || !founder_member?.person || count <= 0)
		return
	if(istype(founder_member.person, /mob/living/carbon/human/dummy))
		return

	var/mob/living/carbon/human/founder_human = founder_member.person
	var/datum/species/founder_species = founder_human.dna?.species
	var/species_type = founder_species?.type
	if(!species_type)
		return

	var/datum/family_member/shared_parent = familytree_get_or_create_shared_parent(house, founder_member)
	if(!shared_parent)
		return

	for(var/i in 1 to count)
		var/sibling_gender = prob(50) ? MALE : FEMALE
		var/sibling_name = founder_species.random_name(sibling_gender, TRUE) || "Unknown"

		var/mob/living/carbon/human/dummy/sibling = new()
		sibling.gender = sibling_gender
		sibling.age = founder_human.age
		sibling.real_name = sibling_name
		set_species_type(sibling, species_type)

		var/datum/family_member/sibling_member = house.CreateCosmeticFamilyMember(sibling)
		if(!sibling_member)
			qdel(sibling)
			continue
		sibling_member.generation = founder_member.generation
		sibling_member.adoption_status = TRUE
		if(!sibling_member.AddParent(shared_parent))
			house.RemoveFamilyMember(sibling_member)

/datum/controller/subsystem/familytree/proc/GenerateRandomChildren(datum/heritage/house, datum/family_member/founder_member, count)
	if(!house || !founder_member?.person || count <= 0)
		return
	if(istype(founder_member.person, /mob/living/carbon/human/dummy))
		return

	var/mob/living/carbon/human/founder_human = founder_member.person
	var/datum/species/founder_species = founder_human.dna?.species
	var/species_type = founder_species?.type
	if(!species_type)
		return

	for(var/i in 1 to count)
		var/child_gender = prob(50) ? MALE : FEMALE
		var/child_name = founder_species.random_name(child_gender, TRUE) || "Unknown"

		var/mob/living/carbon/human/dummy/child = new()
		child.gender = child_gender
		child.age = AGE_ADULT
		child.real_name = child_name
		set_species_type(child, species_type)

		var/datum/family_member/child_member = house.CreateCosmeticFamilyMember(child)
		if(!child_member)
			qdel(child)
			continue
		child_member.generation = founder_member.generation + 1
		child_member.adoption_status = TRUE
		if(!child_member.AddParent(founder_member))
			house.RemoveFamilyMember(child_member)

/datum/controller/subsystem/familytree/proc/GenerateRoyalName(gender, generation)
	var/list/male_names = list(
		"King" = list("Otto", "Arnulf", "Ludwig", "Henri", "Louis", "Francois"),
		"Prince" = list("Karl", "Konrad", "Heinrich", "Raoul", "Hugues")
	)
	var/list/female_names = list(
		"Queen" = list("Hildegard", "Freya", "Helga", "Jeanne", "Adeline"),
		"Princess" = list("Karoline", "Hedwig", "Anneliese", "Elise")
	)

	var/title
	var/list/names
	if(gender == MALE)
		title = generation > 2 ? "King" : "Prince"
		names = male_names[title]
	else
		title = generation > 2 ? "Queen" : "Princess"
		names = female_names[title]

	var/list/roman_numerals = list("I", "II", "III", "IV", "V")
	return "[title] [pick(names)] [pick(roman_numerals)]"

/datum/controller/subsystem/familytree/proc/familytree_royal_spouse_search_allowed(mob/living/carbon/human/H)
	if(!H || QDELETED(H) || !ruling_family || H.family_datum != ruling_family)
		return FALSE
	if(!familytree_pref_enabled(H.familytree_pref) || H.familytree_opted_out)
		return FALSE
	var/datum/job/job = get_familytree_job(H)
	if(is_royal_monarch_job(job) || is_royal_consort_job(job) || is_royal_suitor_job(job))
		return FALSE
	if(H.desired_relative_role != RELATIVE_ANY && H.desired_relative_role != RELATIVE_SPOUSE)
		return FALSE
	if(familytree_get_estate(H) != ESTATE_NOBLE)
		return FALSE
	return familytree_can_accept_new_spouse(H)

/datum/controller/subsystem/familytree/proc/familytree_royal_spouse_pair_valid(mob/living/carbon/human/royal, mob/living/carbon/human/candidate)
	if(!familytree_royal_spouse_search_allowed(royal) || !candidate || QDELETED(candidate) || candidate == royal)
		return FALSE
	if(familytree_is_reserved_royal(candidate) || !familytree_has_round_prefs(candidate))
		return FALSE
	familytree_hydrate_round_state(candidate)
	if(!familytree_pref_enabled(candidate.familytree_pref) || candidate.familytree_opted_out)
		return FALSE
	if(get_familytree_runtime_block_reason(royal, TRUE) || get_familytree_runtime_block_reason(candidate, TRUE))
		return FALSE
	if(!candidate.family_datum)
		if(candidate.desired_relative_role != RELATIVE_ANY && candidate.desired_relative_role != RELATIVE_SPOUSE)
			return FALSE
		if(candidate.desired_relative_role == RELATIVE_ANY && familytree_pref_is_join_only(candidate.familytree_pref))
			return FALSE
	else
		if(!familytree_relative_join_phase_open() || !candidate.family_member_datum || familytree_pref_is_join_only(candidate.familytree_pref))
			return FALSE
		if(candidate.family_datum.closed && !familytree_mutual_setspouse(royal, candidate))
			return FALSE
		var/relation = royal.family_member_datum?.GetRelationshipTo(candidate.family_member_datum)
		if(relation && relation != "distant relative")
			return FALSE
	if(familytree_get_estate(candidate) != ESTATE_NOBLE || is_isolated(royal) != is_isolated(candidate))
		return FALSE
	if(!familytree_spouse_estates_compatible(royal, candidate) || !familytree_role_tiers_compatible(royal, candidate))
		return FALSE
	if(!familytree_polygamy_compatible(royal, candidate) || !familytree_name_lock_allows_pair(royal, candidate))
		return FALSE
	if(familytree_pair_blocked(royal, candidate) || familytree_pair_soft_pref_reject_mask(royal, candidate))
		return FALSE
	return TRUE

/datum/controller/subsystem/familytree/proc/schedule_royal_spouse_search(mob/living/carbon/human/H, delay = 10 SECONDS)
	if(round_disabled || !familytree_royal_spouse_search_allowed(H))
		return
	if(H.familytree_royal_spouse_timerid)
		return
	H.familytree_royal_spouse_timerid = addtimer(CALLBACK(src, PROC_REF(run_royal_spouse_search), H), delay, TIMER_STOPPABLE)

/datum/controller/subsystem/familytree/proc/run_royal_spouse_search(mob/living/carbon/human/H)
	if(!H || QDELETED(H))
		return
	H.familytree_royal_spouse_timerid = null
	if(round_disabled || !familytree_royal_spouse_search_allowed(H))
		return
	if(get_familytree_unsubscribe_reason(H))
		return
	if(H.familytree_confirmation_pending || !H.client || H.stat == DEAD || !familytree_join_create_phase_open())
		schedule_royal_spouse_search(H, 30 SECONDS)
		return
	familytree_tick_timeout_blocks(H)
	var/list/matches = list()
	var/best_priority = -1
	for(var/mob/living/carbon/human/candidate in GLOB.player_list)
		if(candidate.family_datum && !familytree_is_reserved_royal(candidate))
			familytree_tick_timeout_block(candidate, H.ckey)
		if(candidate.familytree_confirmation_pending || !familytree_royal_spouse_pair_valid(H, candidate))
			continue
		var/priority = 0
		if(familytree_targets_name(H, candidate))
			priority += 10
		if(familytree_targets_name(candidate, H))
			priority += 10
		if(priority > best_priority)
			matches.Cut()
			best_priority = priority
		if(priority == best_priority)
			matches += candidate
	if(matches.len)
		var/mob/living/carbon/human/partner = pick(matches)
		var/confirm_type = familytree_mutual_setspouse(H, partner) ? "targeted_spouse" : "spouse"
		var/spouse_text = familytree_role_text_ru("spouse")
		ftlog("FindRoyalSpouseMatch MATCH: seeker={[familytree_search_actor_summary(H)]} candidate={[familytree_search_actor_summary(partner)]} matches=[matches.len]", FTLOG_INFO)
		request_mutual_confirmation(H, partner, CALLBACK(src, PROC_REF(do_execute_royal_spouse), H, partner), confirm_type, spouse_text, spouse_text)
	else if(familytree_get_target_name(H))
		if(!H.familytree_setspouse_wait_started)
			H.familytree_setspouse_wait_started = world.time
		if((world.time - H.familytree_setspouse_wait_started) >= FAMILYTREE_SETSPOUSE_TIMEOUT && !H.familytree_setspouse_timeout_offered)
			H.familytree_setspouse_timeout_offered = TRUE
			INVOKE_ASYNC(src, PROC_REF(offer_royal_spouse_target_reset), H)
			return
	schedule_royal_spouse_search(H, 30 SECONDS)

/datum/controller/subsystem/familytree/proc/offer_royal_spouse_target_reset(mob/living/carbon/human/H)
	if(!familytree_royal_spouse_search_allowed(H))
		return
	offer_setspouse_reset(H, H.familytree_pref, TRUE)
	schedule_royal_spouse_search(H, 30 SECONDS)

/datum/controller/subsystem/familytree/proc/do_execute_royal_spouse(mob/living/carbon/human/royal, mob/living/carbon/human/partner)
	if(round_disabled || !familytree_royal_spouse_pair_valid(royal, partner) || !royal.family_member_datum)
		if(partner && !QDELETED(partner) && !partner.family_datum)
			retry_local_assignment(partner, "royal spouse no longer compatible")
		return
	var/partner_had_house = !!partner.family_datum
	var/datum/heritage/house = royal.MarryTo(partner)
	if(!house || !partner.family_member_datum || !(partner.family_member_datum in royal.family_member_datum.get_spouse_members()))
		if(!partner.family_datum)
			retry_local_assignment(partner, "royal spouse assignment failed")
		return
	if(!partner_had_house)
		partner.family_member_datum.generation = royal.family_member_datum.generation
	on_family_formed(house)
	if(partner.family_datum != house)
		on_family_formed(partner.family_datum)
	introduce_pair(royal, partner)
	bestow_wedding_rings(royal, partner)
	familytree_admin_log_house_assignment(royal, house, "married [key_name(partner)] after royal assignment", partner.family_member_datum)
	familytree_admin_log_house_assignment(partner, partner.family_datum, "married royal spouse [key_name(royal)]", royal.family_member_datum)
	stop_tracking_human(partner, "royal spouse match completed")
	schedule_royal_spouse_search(partner)
	if(!familytree_royal_spouse_search_allowed(royal) && royal.familytree_royal_spouse_timerid)
		deltimer(royal.familytree_royal_spouse_timerid)
		royal.familytree_royal_spouse_timerid = null
