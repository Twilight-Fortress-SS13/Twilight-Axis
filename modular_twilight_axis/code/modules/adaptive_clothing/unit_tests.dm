#ifdef UNIT_TESTS
/datum/unit_test/ta_adaptive_clothing_assets/Run()
	var/list/registry = ta_adaptive_clothing_registry()
	if(!length(registry))
		TEST_FAIL("Adaptive clothing registry is empty.")
	for(var/base_state in registry)
		var/list/bucket = registry[base_state]
		for(var/datum/ta_adaptive_clothing/definition as anything in bucket)
			for(var/profile in list("_f", "_f_dwarf"))
				var/original_state = "[base_state][profile]"
				if(!icon_exists(definition.source_icon, original_state))
					continue
				for(var/size in MIN_BREASTS_SIZE to MAX_BREASTS_SIZE)
					var/state = definition.variant_state(original_state, size)
					if(size > definition.max_sprite_size && state != definition.variant_state(original_state, definition.max_sprite_size))
						TEST_FAIL("[definition.type] does not cap [original_state] size [size].")
					if(!state || !definition.has_state(state))
						TEST_FAIL("[definition.type] lacks [original_state] size [size].")
						continue
					if(definition.underwear_aligned && profile == "_f" && !definition.has_state(definition.variant_state(original_state, size, "_y0")))
						TEST_FAIL("[definition.type] lacks zero-offset [original_state] size [size].")
					for(var/tag in definition.required_detail_tags)
						if(!definition.has_state("[state][tag]"))
							TEST_FAIL("[definition.type] lacks [state][tag].")

/datum/unit_test/ta_adaptive_clothing_cache/Run()
	var/first = 'icons/roguetown/clothing/onmob/armor.dmi'
	var/second = 'icons/roguetown/clothing/armor.dmi'
	if(ta_clothing_dismemberment_key(first, "test", 1, "shirt") == ta_clothing_dismemberment_key(second, "test", 1, "shirt"))
		TEST_FAIL("Clothing cache keys collide across resources.")
	if(ta_clothing_dismemberment_key(first, "test", 1, "shirt") == ta_clothing_dismemberment_key(first, "test", 1, "other"))
		TEST_FAIL("Clothing cache keys collide across sleeve masks.")
	if(ta_clothing_blood_key(first, "test", 1, "shirt", TRUE, FALSE, first, "blood", "#FF0000") == ta_clothing_blood_key(first, "test", 1, "shirt", FALSE, FALSE, first, "blood", "#FF0000"))
		TEST_FAIL("Clothing blood cache keys collide across sleeve clipping modes.")

/datum/unit_test/ta_adaptive_clothing_alignment/Run()
	if(ta_adaptive_alignment_variant("test_f", 1) != "" || ta_adaptive_alignment_variant("test_f", 0) != "_y0")
		TEST_FAIL("Regular underwear alignment is incorrect.")
	if(ta_adaptive_alignment_variant("test_f_dwarf", 4) != "" || !isnull(ta_adaptive_alignment_variant("test_f_dwarf", 1)))
		TEST_FAIL("Dwarf underwear alignment is incorrect.")
	if(!isnull(ta_adaptive_alignment_variant("test_f", 4)) || !isnull(ta_adaptive_alignment_variant("test_f_other", 1)))
		TEST_FAIL("Unsupported anatomy must fall back to the original sprite.")
#endif
