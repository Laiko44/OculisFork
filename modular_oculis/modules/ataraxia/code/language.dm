/datum/language/nullform
	syllables = list("ahh", "ohh", "uhh", "ehh")

/datum/language/nullform/get_random_name(
	gender = NEUTER,
	name_count = 2,
	syllable_min = 2,
	syllable_max = 4,
	force_use_syllables = FALSE,
)
	return "nullform ([rand(1, 999)])"

/datum/language_holder/nullform
	understood_languages = list(
	)
	spoken_languages = list(
		/datum/language/nullform = list(LANGUAGE_ATOM),
	)
