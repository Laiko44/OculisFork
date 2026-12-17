/datum/language/instaman
	syllables = list("ahh", "ohh", "uhh", "ehh")

/datum/language/instaman/get_random_name(
	gender = NEUTER,
	name_count = 2,
	syllable_min = 2,
	syllable_max = 4,
	force_use_syllables = FALSE,
)
	return "Interdyne Insta-Man(tm) ([rand(1, 999)])"

/datum/language_holder/instaman
	understood_languages = list(
	)
	spoken_languages = list(
		/datum/language/instaman = list(LANGUAGE_ATOM),
	)
