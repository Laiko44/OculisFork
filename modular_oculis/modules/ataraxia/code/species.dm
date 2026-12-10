/datum/species/nullform
	name = "\improper Nullform"
	id = SPECIES_NULLFORM
	mutantbrain = /obj/item/organ/brain/nullform
	meat = /obj/item/food/meat/slab/nullform
	mutant_organs = list(
		/obj/item/organ/tail/monkey = "Monkey",
	)
	inherent_traits = list(
		TRAIT_NO_BLOOD_OVERLAY,
		TRAIT_NO_DNA_COPY,
		TRAIT_NO_UNDERWEAR,
		TRAIT_LESSER_HUMANOID,
		TRAIT_ANALGESIA,
	)
	changesource_flags = MIRROR_BADMIN | WABBAJACK | MIRROR_PRIDE | MIRROR_MAGIC | ERT_SPAWN | SLIME_EXTRACT
	sexes = FALSE

	bodypart_overrides = list(
		BODY_ZONE_L_ARM = /obj/item/bodypart/arm/left/nullform,
		BODY_ZONE_R_ARM = /obj/item/bodypart/arm/right/nullform,
		BODY_ZONE_HEAD = /obj/item/bodypart/head/nullform,
		BODY_ZONE_L_LEG = /obj/item/bodypart/leg/left/nullform,
		BODY_ZONE_R_LEG = /obj/item/bodypart/leg/right/nullform,
		BODY_ZONE_CHEST = /obj/item/bodypart/chest/nullform,
	)
	fire_overlay = "monkey"
	gib_anim = "gibbed-m"

	payday_modifier = 1.5

/obj/item/organ/brain/nullform
	name = "Nullform Brain"
	desc = "A wad of meat that only superficially resembles a brain."

/obj/item/organ/brain/nullform/on_mob_insert(mob/living/carbon/primate)
	. = ..()
	RegisterSignal(primate, COMSIG_LIVING_MOB_BUMPED, PROC_REF(on_mob_bump))

/obj/item/organ/brain/nullform/on_mob_remove(mob/living/carbon/primate)
	. = ..()
	UnregisterSignal(primate, COMSIG_LIVING_MOB_BUMPED)

/obj/item/organ/brain/nullform/proc/on_mob_bump(mob/source, mob/living/crossing_mob)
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
