/mob/living/carbon/human/species/
	icon = "modular_oculis/modules/ataraxia/icons/bodyparts.dmi"
	icon_state = "icon"
	race = /datum/species/nullform

/mob/living/carbon/human/species/nullform/Initialize(mapload, datum/species/species, cubespawned = FALSE)
	if (cubespawned)
		SSmobs.cubemonkeys += src
	return ..()

/mob/living/carbon/human/species/nullform/Destroy()
	SSmobs.cubemonkeys -= src
	return ..()
