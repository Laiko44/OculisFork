/datum/species/instaman
	name = "\improper Insta-Man"
	id = SPECIES_INSTAMAN
	mutantbrain = /obj/item/organ/brain/instaman
	meat = /obj/item/food/meat/slab/instaman
	inherent_traits = list(
		TRAIT_NO_BLOOD_OVERLAY,
		TRAIT_NO_UNDERWEAR,
		TRAIT_ANALGESIA,
		TRAIT_AGENDER,
		TRAIT_RECYCLABLE,
	)
	changesource_flags = MIRROR_BADMIN | WABBAJACK | MIRROR_PRIDE | MIRROR_MAGIC | ERT_SPAWN | SLIME_EXTRACT
	sexes = FALSE

	bodypart_overrides = list(
		BODY_ZONE_L_ARM = /obj/item/bodypart/arm/left/instaman,
		BODY_ZONE_R_ARM = /obj/item/bodypart/arm/right/instaman,
		BODY_ZONE_HEAD = /obj/item/bodypart/head/instaman,
		BODY_ZONE_L_LEG = /obj/item/bodypart/leg/left/instaman,
		BODY_ZONE_R_LEG = /obj/item/bodypart/leg/right/instaman,
		BODY_ZONE_CHEST = /obj/item/bodypart/chest/instaman,
	)
	fire_overlay = "monkey"
	gib_anim = "gibbed-m"
	species_language_holder = /datum/language_holder/instaman

	payday_modifier = 1.5

/obj/item/organ/brain/instaman
	name = "Interdyne Insta-Man(tm) Brain"
	desc = "A wad of meat that only superficially resembles a brain."

/obj/item/organ/brain/instaman/on_mob_insert(mob/living/carbon/primate)
	. = ..()
	RegisterSignal(primate, COMSIG_LIVING_MOB_BUMPED, PROC_REF(on_mob_bump))

/obj/item/organ/brain/instaman/on_mob_remove(mob/living/carbon/primate)
	. = ..()
	UnregisterSignal(primate, COMSIG_LIVING_MOB_BUMPED)

/obj/item/organ/brain/instaman/proc/on_mob_bump(mob/source, mob/living/crossing_mob)
	SIGNAL_HANDLER
	if(!crossing_mob.combat_mode)
		return
	if(crossing_mob.mob_size < MOB_SIZE_HUMAN)
		return
	if(ishuman(crossing_mob))
		var/mob/living/carbon/human/crossing_humie = crossing_mob
		if(crossing_humie.mob_height <= HUMAN_HEIGHT_SHORTEST)
			return
	crossing_mob.knockOver(owner)
