/obj/item/chems/fuel_cell
	name = "blank fuel cell"
	desc = "An unique container for fuel with built-in divertors for filtering."
	icon = 'icons/obj/fuel_rods.dmi'
	icon_state = "cell"
	w_class = ITEM_SIZE_HUGE
	volume = 35000
	var/spec_desc = ""
	var/sealed = TRUE
	var/list/initial_reagents
	weight = 12
	failure_chance = 1

/obj/item/chems/fuel_cell/afterattack(obj/target, mob/user, proximity)
	if(!proximity) return

	if(standard_dispenser_refill(user, target))
		return
	if(standard_pour_into(user, target))
		return
	return ..()

/obj/item/chems/fuel_cell/get_mechanics_info()
	return "It can be opened with a power drill. Be careful, as it will weaken its radiation shielding. Can contain dangerous isotopes inside."

/obj/item/chems/fuel_cell/attackby(obj/item/W, mob/user)
	if(IS_WRENCH(W))
		if(sealed)
			if(W.get_tool_quality(TOOL_WRENCH) < TOOL_QUALITY_DECENT)
				to_chat(user, SPAN_WARNING("\The [W] is too weak to open the fuel cell."))
				return
			visible_message(SPAN_DANGER("[user] unseals \the [src]!"))
			sealed = FALSE
			atom_flags = ATOM_FLAG_OPEN_CONTAINER
			try_offgas()
		else
			to_chat(user, SPAN_NOTICE("You seal \the [src]."))
			sealed = TRUE
			atom_flags = null
	. = ..()

/obj/item/chems/fuel_cell/throw_impact(atom/hit_atom)
	. = ..()
	if(ATOM_IS_OPEN_CONTAINER(src))
		reagents.splash(hit_atom, rand(reagents.total_volume*0.25,reagents.total_volume), min_spill = 1000, max_spill = volume)

/obj/item/chems/fuel_cell/fail_roundstart()
	. = ..()
	name = "empty [initial(name)]"
	reagents.remove_any(volume)

/obj/item/chems/fuel_cell/examine(mob/user)
	. = ..()
	to_chat(user, spec_desc)

/obj/item/chems/fuel_cell/Initialize()
	. = ..()
	if(LAZYLEN(initial_reagents))
		for(var/R in initial_reagents)
			reagents.add_reagent(R, initial_reagents[R])

/obj/item/chems/fuel_cell/deuterium
	name = "D fuel cell"
	spec_desc = "This fuel cell contains deuterium. Only deuterium."
	initial_reagents = list(
		/decl/material/gas/hydrogen/deuterium = 17500
	)

/obj/item/chems/fuel_cell/deuterium_tritium
	name = "D-T fuel cell"
	spec_desc = "This fuel cell contains a simple D-T fuel mixture. You are boring."
	initial_reagents = list(
		/decl/material/gas/hydrogen/deuterium = 15000,
		/decl/material/gas/hydrogen/tritium = 15000
	)

/obj/item/chems/fuel_cell/deuterium_tritium/spent
	initial_reagents = list(
		/decl/material/gas/helium = 11666
	)

/obj/item/chems/fuel_cell/lithium
	name = "Li-6 fuel cell"
	spec_desc = "This fuel cell contains an isotope of lithium that can breed into tritium."
	initial_reagents = list(
		/decl/material/solid/lithium = 35000
	)

/obj/item/chems/fuel_cell/hydrogen
	name = "H2 fuel cell"
	spec_desc = "This fuel cell contains purely hydrogen, like in the cores of juvenile stars."
	initial_reagents = list(
		/decl/material/gas/hydrogen = 35000
	)

/obj/item/chems/fuel_cell/helium3
	name = "3He2 fuel cell"
	spec_desc = "This fuel cell contains an isotope of helium, an extremely potent fusion fuel. Good luck igniting it, though."
	initial_reagents = list(
		/decl/material/gas/helium/isotopethree = 35000
	)

/obj/item/chems/fuel_cell/fissionclassic
	name = "U_235-Pu fuel cell"
	spec_desc = "This fuel cell contains fissilable uranium and highly fissile plutonium mixed with xenon for safety."
	initial_reagents = list(
		/decl/material/solid/metal/uranium = 2000,
		/decl/material/solid/metal/plutonium = 700
	)

/obj/item/chems/fuel_cell/fissionclassic/spent
	initial_reagents = list(
		/decl/material/solid/metal/depleted_uranium = 600,
		/decl/material/solid/metal/nuclear_waste/actinides = 822.1,
		/decl/material/solid/metal/nuclear_waste/high_level = 778.5,
		/decl/material/gas/xenon = 153,
		/decl/material/solid/caesium = 153
	)

/obj/item/chems/fuel_cell/fissionbreeder
	name = "U_238 fuel cell"
	spec_desc = "This fuel cell contains an almost useless isotope of uranium. Best used in tandem with fusion."
	initial_reagents = list(
		/decl/material/solid/metal/depleted_uranium = 3500
	)

/obj/item/chems/fuel_cell/heavywater
	name = "D2O fuel cell"
	spec_desc = "This fuel cell contains heavy water that can be split into fusion isotopes."
	initial_reagents = list(
		/decl/material/liquid/water/heavy = 35000
	)

/obj/machinery/reactor_fuelport
	name = "fuel port"
	desc = "A special hole for putting lubricated stuff into."
	icon = 'icons/obj/antimatter.dmi'
	icon_state = "control_on"
	anchored = 1
	density = 1
	var/obj/item/chems/fuel_cell/inserted = null
	var/sealed = FALSE
	var/melted = FALSE
	var/injection_ratio = 0 // milligrams per second
	var/inserted_specific_mass = 0

/obj/machinery/reactor_fuelport/examine(mob/user)
	. = ..()
	if(inserted)
		if(sealed)
			to_chat(user, SPAN_NOTICE("It is soundly locked with a fuel cell in it."))
		else
			to_chat(user, SPAN_WARNING("It is unlocked and has a fuel cell in it."))
		to_chat(user, SPAN_NOTICE("Its volume gauge is at [inserted.reagents.total_volume / inserted.reagents.maximum_volume * 100]%."))

/obj/machinery/reactor_fuelport/Process()
	if(!inserted || !sealed)
		return

	var/obj/machinery/power/hybrid_reactor/reactor = reactor_components["core"]

	if(!reactor.containment)
		return // we're venting

	if(inserted.reagents.total_volume != inserted.reagents.maximum_volume) //we're not full of sticky white liquid some engineer left in us
		for(var/g in reactor.containment_field.gas)
			if(g in rcontrol.unwanted_materials)
				var/decl/material/mat = GET_DECL(g)
				var/removed = min((reactor.containment_field.gas[g] * 0.003 + 0.0000000001) * reactor.divertor_integrity, reactor.containment_field.gas[g])
				reactor.containment_field.adjust_gas(g, removed * -1)
				inserted.reagents.add_reagent(g, removed * mat.molar_volume)

	if(melted)
		injection_ratio = 50
	if(!injection_ratio)
		return
	inserted_specific_mass = inserted.reagents.specific_mass()
	var/removing = min(inserted.reagents.total_volume, injection_ratio / (1000000 * inserted_specific_mass))
	for(var/moving in inserted.reagents.reagent_volumes)
		if(moving in rcontrol.unwanted_materials)
			continue //we don't want that
		var/decl/material/smat = GET_DECL(moving)
		var/actually_removing = removing * (inserted.reagents.reagent_volumes[moving] / inserted.reagents.total_volume)
		reactor.containment_field.adjust_gas_temp(moving, actually_removing / smat.molar_volume, 5000)
		inserted.reagents.remove_reagent(moving, actually_removing)

/obj/machinery/reactor_fuelport/Initialize()
	. = ..()
	reactor_components[uid] = src
	var/cell_type = pick(
		/obj/item/chems/fuel_cell/fissionclassic/spent,
		/obj/item/chems/fuel_cell/deuterium_tritium/spent,
		/obj/item/chems/fuel_cell/deuterium_tritium/spent)
	inserted = new cell_type
	sealed = TRUE

/obj/machinery/reactor_fuelport/attackby(obj/item/I, mob/user)
	if(istype(I, /obj/item/chems/fuel_cell))
		if(!inserted)
			if(!do_after(user, 5 SECONDS, I))
				return
			inserted = I
			user.drop_from_inventory(inserted, src)
			playsound(loc, 'sound/machines/fuelportinsert.ogg', 50)
		return
	if(IS_WELDER(I))
		if(melted)
			var/obj/item/weldingtool/WT = I
			if(!WT.isOn())
				to_chat(user, "<span class='notice'>The welding tool needs to be on to be of any use here.</span>")
				return
			visible_message(SPAN_DANGER("[user] starts cutting through [src]'s locking mechanism with the [I]!"))
			playsound(src, 'sound/items/Welder.ogg', 50, 1)
			if(!do_after(user, 5 SECONDS, src))
				return
			visible_message(SPAN_DANGER("[user] cuts through [src]'s locking mechanism with the [I]!"))
			melted = FALSE
			playsound(src, 'sound/items/Welder2.ogg', 50, 1)
		return
	. = ..()

/obj/machinery/reactor_fuelport/physical_attack_hand(mob/living/carbon/human/user)
	. = ..()
	try_handle_interactions(user, get_alt_interactions(user))

/obj/machinery/reactor_fuelport/get_alt_interactions(mob/user)
	. = ..()
	LAZYADD(., /decl/interaction_handler/fuelport_remove)
	if(sealed)
		LAZYADD(., /decl/interaction_handler/fuelport_unlock)
	else
		LAZYADD(., /decl/interaction_handler/fuelport_lock)

/decl/interaction_handler/fuelport_unlock
	name = "Unlock Fuel Cell"
	expected_target_type = /obj/machinery/reactor_fuelport

/decl/interaction_handler/fuelport_unlock/invoked(obj/machinery/reactor_fuelport/target, mob/user)
	if(target.melted)
		to_chat(user, SPAN_WARNING("\The [target] locking mechanisms are melted shut, you'll have to cut through them!"))
		return
	if(!do_after(user, 3 SECONDS, target))
		return
	playsound(target.loc, 'sound/machines/fuelportunlock.ogg', 50)
	target.sealed = FALSE
	target.visible_message(SPAN_NOTICE("[user] unlocks \the [target]."))

/decl/interaction_handler/fuelport_lock
	name = "Lock Fuel Cell"
	expected_target_type = /obj/machinery/reactor_fuelport

/decl/interaction_handler/fuelport_lock/invoked(obj/machinery/reactor_fuelport/target, mob/user)
	if(!target.inserted)
		to_chat(user, SPAN_WARNING("\The [target] doesn't have a fuel cell in it!"))
		return
	if(!do_after(user, 1 SECONDS, target))
		return
	playsound(target.loc, 'sound/machines/fuelportlock.ogg', 50)
	target.sealed = TRUE
	target.visible_message(SPAN_NOTICE("[user] locks \the [target]."))

/decl/interaction_handler/fuelport_remove
	name = "Remove Fuel Cell"
	expected_target_type = /obj/machinery/reactor_fuelport
	icon = 'icons/obj/fuel_rods.dmi'
	icon_state = "cell"

/decl/interaction_handler/fuelport_remove/invoked(obj/machinery/reactor_fuelport/target, mob/user)
	if(!target.inserted)
		to_chat(user, SPAN_WARNING("\The [target] doesn't have a fuel cell in it!"))
		return
	if(target.sealed)
		to_chat(user, SPAN_WARNING("\The [target] is locked!"))
		return
	if(!do_after(user, 2 SECONDS, target))
		return
	user.put_in_hands(target.inserted)
	target.inserted = null