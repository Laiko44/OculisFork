/obj/item/bodypart/head/instaman
	icon = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_static = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_husk = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	husk_type = "monkey"
	icon_state = "default_instaman_head"
	limb_id = SPECIES_INSTAMAN
	bodyshape = BODYSHAPE_MONKEY
	should_draw_greyscale = FALSE
	dmg_overlay_type = SPECIES_MONKEY
	is_dimorphic = FALSE
	head_flags = HEAD_LIPS|HEAD_DEBRAIN

/obj/item/bodypart/head/instaman/Initialize(mapload)
	worn_head_offset = new(
		attached_part = src,
		feature_key = OFFSET_HEAD,
		offset_y = list("south" = 1),
	)
	worn_glasses_offset = new(
		attached_part = src,
		feature_key = OFFSET_GLASSES,
		offset_y = list("south" = 1),
	)
	return ..()

/obj/item/bodypart/chest/instaman
	icon = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_static = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_husk = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	husk_type = "monkey"
	icon_state = "default_instaman_chest"
	limb_id = SPECIES_INSTAMAN
	should_draw_greyscale = FALSE
	is_dimorphic = FALSE
	wound_resistance = -10
	bodyshape = BODYSHAPE_MONKEY
	acceptable_bodyshape = BODYSHAPE_MONKEY
	dmg_overlay_type = SPECIES_MONKEY
	bodypart_traits = list(
		TRAIT_NO_AUGMENTS,
		TRAIT_NO_UNDERWEAR,
	)

/obj/item/bodypart/chest/instaman/Initialize(mapload)
	worn_neck_offset = new(
		attached_part = src,
		feature_key = OFFSET_NECK,
		offset_y = list("south" = 1),
	)
	return ..()

/obj/item/bodypart/chest/instaman/update_mob_heights(mob/living/carbon/holder)
	if(HAS_TRAIT(holder, TRAIT_DWARF))
		return MONKEY_HEIGHT_DWARF

	if(HAS_TRAIT(holder, TRAIT_TOO_TALL))
		return MONKEY_HEIGHT_TALL

	return MONKEY_HEIGHT_MEDIUM

/obj/item/bodypart/arm/left/instaman
	icon = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_static = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_husk = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	husk_type = "monkey"
	icon_state = "default_instaman_l_arm"
	limb_id = SPECIES_INSTAMAN
	should_draw_greyscale = FALSE
	bodyshape = BODYSHAPE_MONKEY
	wound_resistance = -10
	px_x = -5
	px_y = -3
	dmg_overlay_type = SPECIES_MONKEY

/obj/item/bodypart/arm/right/instaman
	icon = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_static = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_husk = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	husk_type = "monkey"
	icon_state = "default_instaman_r_arm"
	limb_id = SPECIES_INSTAMAN
	bodyshape = BODYSHAPE_MONKEY
	should_draw_greyscale = FALSE
	wound_resistance = -10
	px_x = 5
	px_y = -3
	dmg_overlay_type = SPECIES_MONKEY

/obj/item/bodypart/leg/left/instaman
	icon = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_static = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_husk = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	husk_type = "monkey"
	icon_state = "default_instaman_l_leg"
	limb_id = SPECIES_INSTAMAN
	should_draw_greyscale = FALSE
	bodyshape = BODYSHAPE_MONKEY
	wound_resistance = -10
	px_y = 4
	dmg_overlay_type = SPECIES_MONKEY

/obj/item/bodypart/leg/right/instaman
	icon = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_static = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	icon_husk = 'modular_oculis/modules/ataraxia/icons/bodyparts.dmi'
	husk_type = "monkey"
	icon_state = "default_instaman_r_leg"
	limb_id = SPECIES_INSTAMAN
	should_draw_greyscale = FALSE
	bodyshape = BODYSHAPE_MONKEY
	wound_resistance = -10
	px_y = 4
	dmg_overlay_type = SPECIES_MONKEY
