/obj/item/storage/box/bloodpacks
	name = "blood packs box"
	desc = "This box contains blood packs."
	icon_state = "sterile"
	startswith = list(/obj/item/chems/ivbag = 7)

/obj/item/chems/ivbag
	name = "IV bag"
	desc = "Flexible bag for IV injectors."
	icon = 'icons/obj/bloodpack.dmi'
	icon_state = "empty"
	w_class = ITEM_SIZE_TINY
	volume = 800
	possible_transfer_amounts = @"[0.2,1,2]"
	amount_per_transfer_from_this = REM
	atom_flags = ATOM_FLAG_OPEN_CONTAINER

	var/mob/living/carbon/human/attached
	var/additional_examine_info

/obj/item/chems/ivbag/examine(mob/user)
	. = ..()
	if(additional_examine_info)
		to_chat(SPAN_INFO(additional_examine_info))

/obj/item/chems/ivbag/Destroy()
	STOP_PROCESSING(SSobj,src)
	attached = null
	. = ..()

/obj/item/chems/ivbag/on_reagent_change()
	update_icon()
	if(reagents.total_volume > volume/2)
		w_class = ITEM_SIZE_SMALL
	else
		w_class = ITEM_SIZE_TINY

/obj/item/chems/ivbag/on_update_icon()
	. = ..()
	var/percent = round(reagents.total_volume / volume * 100)
	if(reagents.total_volume)
		add_overlay(overlay_image(icon, "[round(percent,25)]", reagents.get_color()))
	add_overlay(attached? "dongle" : "top")

/obj/item/chems/ivbag/handle_mouse_drop(atom/over, mob/user)
	if(ismob(loc))
		if(attached)
			visible_message(SPAN_NOTICE("\The [attached] is taken off \the [src]."))
			attached = null
		else if(ishuman(over) && do_IV_hookup(over, user, src))
			attached = over
			START_PROCESSING(SSobj, src)
		update_icon()
		return TRUE
	. = ..()

/obj/item/chems/ivbag/Process()
	if(!ismob(loc))
		return PROCESS_KILL

	if(attached)
		if(!loc.Adjacent(attached))
			attached = null
			visible_message("\The [attached] detaches from \the [src].")
			update_icon()
			return PROCESS_KILL
	else
		return PROCESS_KILL

	var/mob/M = loc
	if(!(src in M.get_held_items()))
		return

	if(!reagents.total_volume)
		return

	reagents.trans_to_mob(attached, amount_per_transfer_from_this, CHEM_INJECT)
	update_icon()

/obj/item/chems/ivbag/nanoblood/Initialize()
	. = ..()
	reagents.add_reagent(/decl/material/liquid/nanoblood, volume)

/obj/item/chems/ivbag/blood
	name = "blood pack"
	var/blood_type = null

/obj/item/chems/ivbag/blood/Initialize()
	. = ..()
	if(blood_type)
		name = "blood pack ([blood_type])"
		reagents.add_reagent(/decl/material/liquid/blood, volume, list("donor" = null, "blood_DNA" = null, "blood_type" = blood_type, "trace_chem" = null))

/obj/item/chems/ivbag/blood/APlus
	blood_type = "A+"

/obj/item/chems/ivbag/blood/AMinus
	blood_type = "A-"

/obj/item/chems/ivbag/blood/BPlus
	blood_type = "B+"

/obj/item/chems/ivbag/blood/BMinus
	blood_type = "B-"

/obj/item/chems/ivbag/blood/OPlus
	blood_type = "O+"

/obj/item/chems/ivbag/blood/OMinus
	blood_type = "O-"

/obj/item/chems/ivbag/saline
	name = "saline transfusion pack"

/obj/item/chems/ivbag/saline/Initialize()
	. = ..()
	reagents.add_reagent(/decl/material/liquid/nanoblood/saline, volume)

/obj/item/chems/ivbag/electrolytes
	name = "electrolytes infusion pack"
	additional_examine_info = "95% saline|5% electrolytes."
	volume = 800

/obj/item/chems/ivbag/electrolytes/Initialize()
	. = ..()
	reagents.add_reagent(/decl/material/liquid/electrolytes, volume * 0.05)
	reagents.add_reagent(/decl/material/liquid/nanoblood/saline, volume * 0.95)

/obj/item/chems/ivbag/sodium_bicarbonate
	name = "sodium bicarbonate infusion pack"
	additional_examine_info = "85% saline|15% sodium bicarbonate. Max injection rate - 30ml/min."
	volume = 800

/obj/item/chems/ivbag/sodium_bicarbonate/Initialize()
	. = ..()
	reagents.add_reagent(/decl/material/solid/sodium_bicarbonate, volume * 0.15)
	reagents.add_reagent(/decl/material/liquid/nanoblood/saline, volume * 0.85)

/obj/item/chems/ivbag/antibiotics
	name = "weak antibiotics infusion pack"
	additional_examine_info = "96% saline|4% amicile. Max injection rate - 5ml/min."
	volume = 800

/obj/item/chems/ivbag/antibiotics/Initialize()
	. = ..()
	reagents.add_reagent(/decl/material/liquid/antibiotics/amicile, volume * 0.04)
	reagents.add_reagent(/decl/material/liquid/nanoblood/saline, volume * 0.96)

/obj/item/chems/ivbag/emergency_antibiotics
	name = "emergency antibiotics infusion pack"
	additional_examine_info = "87% saline|8% amicile|5% ceftriaxone. Max injection rate - 60ml/hour."
	volume = 800

/obj/item/chems/ivbag/emergency_antibiotics/Initialize()
	. = ..()
	reagents.add_reagent(/decl/material/liquid/antibiotics/amicile, volume * 0.08)
	reagents.add_reagent(/decl/material/liquid/antibiotics/ceftriaxone, volume * 0.04)
	reagents.add_reagent(/decl/material/liquid/nanoblood/saline, volume * 0.87)