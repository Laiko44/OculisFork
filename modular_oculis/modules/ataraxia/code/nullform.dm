/mob/living/carbon/human/species/nullform
	icon_state = "monkey" //for mapping
	race = /datum/species/nullform

/mob/living/carbon/human/species/nullform/Initialize(mapload, datum/species/species, cubespawned = FALSE)
	if (cubespawned)
		SSmobs.cubemonkeys += src
	return ..()

/mob/living/carbon/human/species/nullform/Destroy()
	SSmobs.cubemonkeys -= src
	return ..()
