/mob/living/carbon/human/species/instaman
	icon = "modular_oculis/modules/ataraxia/icons/bodyparts.dmi"
	icon_state = "icon"
	race = /datum/species/instaman

/mob/living/carbon/human/species/instaman/Initialize(mapload, datum/species/species, cubespawned = FALSE)
	if (cubespawned)
		SSmobs.cubemonkeys += src
	return ..()

/mob/living/carbon/human/species/instaman/Destroy()
	SSmobs.cubemonkeys -= src
	return ..()
