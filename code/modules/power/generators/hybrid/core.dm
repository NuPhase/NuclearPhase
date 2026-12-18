#define RADS_PER_NEUTRON 125000
#define WATTS_PER_KPA 500
#define REACTOR_SHIELDING_DIVISOR 20
#define REACTOR_MODERATOR_POWER 0.27
#define REACTOR_FIELD_VOLUME 50000
#define ELM_DURATION 3

#define MAX_MAGNET_CHARGE 10000000

/obj/machinery/power/hybrid_reactor
	name = "reactor superstructure"
	icon = 'icons/obj/machines/power/fission.dmi'
	icon_state = "fission_core"
	appearance_flags = PIXEL_SCALE | LONG_GLIDE
	anchored = 1
	pixel_x = -64
	pixel_y = -64
	bound_x = -64
	bound_y = -64
	bound_width = 160
	bound_height = 160

	// Meltdown stuff
	var/meltdown_state = FALSE // On-off, to prevent some actions
	var/was_shut_down = FALSE // Did we succesfully pull out all 3 cells?
	var/shutdown_failure = FALSE
	var/point_of_no_return = FALSE
	var/burning = FALSE
	var/list/smoke_generators = list()
	var/ann_name
	var/ann_count = 0

	// These are coefficients 0-1
	var/blanket_integrity =   1 // Integrity of the protective blanket. Lowered by ionizing radiation and ELMs. Affects heat and radiation leakage. Easily replacable.
	var/divertor_integrity =  1 // Integrity of the filtering system. Lowered by ELMs or over time by filtering. Affects filtering effectiveness. Easily replacable, but very radioactive.
	var/magnet_integrity =    1 // Integrity of the magnets. Lowered by overheating. Affects plasma stability and power consumption. Very expensive to repair.
	var/structure_integrity = 1 // Integrity of the entire reactor structure. Lowered in very extreme conditions, A.K.A. during a meltdown. Isn't persistent, can't be repaired.
	// Divertor failure will cause the fuel cells to weld into place and start injecting fuel. That's the main condition for triggering a meltdown.

	var/divertor_failure = FALSE

	// Plasma instability data. Instability increases heat loss and can damage the reactor.
	var/plasma_instability = 0 // A measure of turbulence in the plasma. The probability of an ELM is calculated with prob(plasma_instability * 0.1) if instability is greater than 30.
	var/elm_ticks = 0 // How long did an Edge Localized Mode(ELM) already persist(maximum time is defined by ELM_DURATION in ticks).

	// Containment data
	var/containment = TRUE // Whether the containment is active in the first place. Often disabled after full purges.
	var/field_power_consumption = 0 // How much power the containment is requiring per tick.
	var/shield_temperature = 36 // Actual temperature of the magnets.
	var/field_battery_charge = MAX_MAGNET_CHARGE
	var/field_charging = FALSE // Whether we pull power to charge the batteries.
	var/balancing_magnet_power = 0 // Power fed to the balancing magnets. They lower the plasma instability. 0-70MW. Can also be used for heating.

	var/vacuum_pump = FALSE

	// Reaction data
	var/last_radiation = 0
	var/slow_neutrons = 0
	var/fast_neutrons = 0
	var/total_neutrons = 0
	var/xray_flux = 0 // A direct measure of fusion speed.

	var/fusion_mass_flux = 0 // mg/s of fusion
	var/list/fusion_reaction_fractions = list() // reaction name = fraction of all uptake moles
	var/list/fusion_energy_fractions = list() // reaction name = fraction of all energy output
	var/list/graphs = list()
	var/record_interval = 20 SECONDS
	var/next_record = 0

	var/last_temperature = T0C
	var/energy_rate = 0 // The rate of change in thermal energy. eV/tick
	var/energy_rate_lerp = 0 // Former but interpolated

	var/fusion_heat_radiation = 0
	var/radiative_heat_loss = 0 // The amount of energy lost to radiation in the last tick

	var/moderator_position = 0 //0-1. 1 means it scatters most of the neutrons.
	var/reflector_position = 1 //0-1. 1 means it reflects most of the neutrons.

	var/obj/structure/reactor_superstructure/superstructure
	var/datum/gas_mixture/containment_field

	failure_chance = 10

/obj/machinery/power/hybrid_reactor/fail_roundstart()
	. = ..()
	field_battery_charge = MAX_MAGNET_CHARGE * (100 - SSticker.mode.difficulty) * 0.01 * magnet_integrity

/obj/machinery/power/hybrid_reactor/Initialize()
	. = ..()
	graphs["thermal_power"] = list()
	graphs["field_energy"] = list()
	graphs["energy_loss"] = list()
	blanket_integrity = rand(50, 100) * 0.01
	divertor_integrity = rand(50, 100) * 0.01
	magnet_integrity = rand(90, 100) * 0.01
	containment_field = new(REACTOR_FIELD_VOLUME, 4500)
	reactor_components["core"] += src
	rcontrol.initialize()
	spawn(1 MINUTE)
		superstructure = reactor_components["superstructure"]
	return INITIALIZE_HINT_NORMAL

/obj/machinery/power/hybrid_reactor/Destroy()
	. = ..()
	reactor_components["core"] = null

/obj/machinery/power/hybrid_reactor/on_update_icon()
	cut_overlays()
	var/chamber_icon = 'icons/obj/machines/fusion_core.dmi'
	add_overlay(image(chamber_icon, icon_state = "background"))
	if(blanket_integrity < 0.5)
		add_overlay(image(chamber_icon, icon_state = "blanket_broken"))
	else
		add_overlay(image(chamber_icon, icon_state = "blanket_intact"))
	if(divertor_integrity < 0.5)
		add_overlay(image(chamber_icon, icon_state = "divertors_broken"))
	else
		add_overlay(image(chamber_icon, icon_state = "divertors_intact"))
	if(containment && containment_field.temperature > 10000)
		add_overlay(emissive_overlay('icons/effects/160x160.dmi', "emfield_s5"))

#define ELM_HEAT_LOSS_COEF 0.95
#define ELM_HEAT_DAMAGE_DIVISOR 75000000
/obj/machinery/power/hybrid_reactor/proc/start_edge_localized_mode()
	rcontrol.do_message("EDGE LOCALIZED MODE EVENT", 3)
	rcontrol.make_log("ELM REGISTERED.", 3)
	plasma_instability *= 2
	containment_field.temperature *= ELM_HEAT_LOSS_COEF
	elm_ticks += 1
	return

/obj/machinery/power/hybrid_reactor/proc/process_edge_localized_mode()
	plasma_instability *= 1.15
	containment_field.temperature *= ELM_HEAT_LOSS_COEF
	var/component_damage = containment_field.temperature / ELM_HEAT_DAMAGE_DIVISOR
	damage_blanket(component_damage * 1.5)
	damage_divertor(component_damage)
	elm_ticks += 1
	if(elm_ticks > ELM_DURATION)
		end_edge_localized_mode()
	return

/obj/machinery/power/hybrid_reactor/proc/end_edge_localized_mode()
	plasma_instability *= 0.5
	elm_ticks = 0
	return
#undef ELM_HEAT_LOSS_COEF

/obj/machinery/power/hybrid_reactor/Process()
	radiative_heat_loss = 0
	if(containment_field.total_moles) // Don't process if we don't have anything
		process_fusion(containment_field)
		var/list/returned_list = containment_field.handle_nuclear_reactions(slow_neutrons, fast_neutrons, FALSE)
		if(returned_list)
			slow_neutrons = max(returned_list["slow_neutrons_changed"], 0)
			fast_neutrons = max(returned_list["fast_neutrons_changed"], 0)
		process_plasma_instability()
		make_fusion_projections()

	handle_control_panels()
	containment_field.add_thermal_energy(-radiative_heat_loss)
	radiative_heat_loss += fusion_heat_radiation
	if(radiative_heat_loss > 1000000)
		damage_blanket(radiative_heat_loss / 250000000000)
		damage_divertor(radiative_heat_loss / 100000000000000)

	if(containment && vacuum_pump)
		var/turf/T = get_turf(superstructure)
		var/datum/gas_mixture/environment = T.return_air()
		environment.merge(containment_field.remove(1))

	update_icon()

	total_neutrons = slow_neutrons + fast_neutrons

	var/total_radiation = (total_neutrons * RADS_PER_NEUTRON) + xray_flux * RADS_PER_NEUTRON
	var/panel_multiplier = 2 - reflector_position
	last_radiation = total_radiation
	SSradiation.radiate(src, total_radiation)
	SSradiation.radiate(superstructure, panel_multiplier * total_radiation / (1 + (REACTOR_SHIELDING_DIVISOR * blanket_integrity)))

	handle_magnets()
	update_fuel_status()

	if(meltdown_state)
		process_meltdown()

	// Adjust the field size based on power consumption if below 200MW.
	containment_field.volume = Interpolate(containment_field.volume, Clamp((field_power_consumption / 200000000) * REACTOR_FIELD_VOLUME, 2500, REACTOR_FIELD_VOLUME), 0.2)

	energy_rate = (containment_field.temperature - last_temperature) * 0.00008 //kelvin difference to eV difference
	energy_rate_lerp = Interpolate(energy_rate_lerp, energy_rate, 0.5)
	last_temperature = containment_field.temperature

/obj/machinery/power/hybrid_reactor/proc/handle_magnets()
	if(containment)
		field_power_consumption = containment_field.return_pressure() * WATTS_PER_KPA * (2 - magnet_integrity)
		field_battery_charge = max(0, field_battery_charge - (field_power_consumption + balancing_magnet_power) * CELLRATE)
		containment_field.add_thermal_energy(field_power_consumption + balancing_magnet_power) // magnet waste heat
	else
		vent()
	if(field_charging && powered(EQUIP) && MAX_MAGNET_CHARGE > field_battery_charge)
		var/charge_delta = (MAX_MAGNET_CHARGE - field_battery_charge)/CELLRATE
		charge_delta = min(field_power_consumption*1.5 + 1 MWATT, charge_delta) //so we don't drain all power at once
		field_battery_charge += charge_delta * CELLRATE
		use_power_oneoff(charge_delta, EQUIP)
	if(!superstructure.sound_token)
		superstructure.startsound()

	if(!meltdown_state && field_battery_charge == 0 && radiative_heat_loss > 10000000) // Ran out, MELTDOWN
		meltdown_state = TRUE
		start_meltdown()

#define RADIATIVE_LOSS_K 50000000000000
/obj/machinery/power/hybrid_reactor/proc/handle_control_panels()
	if(slow_neutrons || fast_neutrons)
		var/slow_neutrons_lost = slow_neutrons * (1.01 - reflector_position)
		var/fast_neutrons_lost = fast_neutrons * (1.01 - reflector_position)
		slow_neutrons -= min(slow_neutrons_lost, slow_neutrons)
		fast_neutrons -= min(fast_neutrons_lost, fast_neutrons)

	if(fast_neutrons)
		var/fast_neutrons_moderated = sqrt(fast_neutrons) * REACTOR_MODERATOR_POWER * moderator_position * blanket_integrity
		fast_neutrons -= fast_neutrons_moderated
		slow_neutrons += fast_neutrons_moderated

	if(containment_field.temperature < T100C)
		radiative_heat_loss = 0
		return
	radiative_heat_loss += (((containment_field.get_mass()**2)/containment_field.volume) * sqrt(containment_field.temperature) * RADIATIVE_LOSS_K) * (((1 - reflector_position) * 5) + 0.1) * (2 - blanket_integrity)

/obj/machinery/power/hybrid_reactor/proc/process_fusion(datum/gas_mixture/containment_field)
	xray_flux = 0
	fusion_mass_flux = 0
	fusion_reaction_fractions.Cut()
	fusion_energy_fractions.Cut()
	var/total_energy_release = 0
	for(var/cur_reaction_type in subtypesof(/decl/thermonuclear_reaction))
		var/decl/thermonuclear_reaction/cur_reaction = GET_DECL(cur_reaction_type)

		if(!(cur_reaction.first_reactant in containment_field.gas))
			continue
		if(!(cur_reaction.second_reactant in containment_field.gas))
			continue
		if(cur_reaction.minimum_temperature > containment_field.temperature)
			continue

		var/minimum_reactant = min(containment_field.gas[cur_reaction.first_reactant], containment_field.gas[cur_reaction.second_reactant])
		var/uptake_moles = get_reaction_rate(minimum_reactant, containment_field.temperature, cur_reaction)
		uptake_moles = min(uptake_moles, minimum_reactant)
		if(uptake_moles < 0)
			continue
		containment_field.adjust_gas(cur_reaction.first_reactant, uptake_moles*-0.5, FALSE)
		containment_field.adjust_gas(cur_reaction.second_reactant, uptake_moles*-0.5, FALSE)
		var/decl/material/first_reactant = GET_DECL(cur_reaction.first_reactant)
		var/decl/material/second_reactant = GET_DECL(cur_reaction.second_reactant)
		var/decl/material/product = GET_DECL(cur_reaction.product)
		var/resulting_mass = (uptake_moles * 0.5 * first_reactant.molar_mass) + (uptake_moles * 0.5 * second_reactant.molar_mass)
		containment_field.adjust_gas(cur_reaction.product, resulting_mass / product.molar_mass)
		var/energy_release = cur_reaction.mean_energy * uptake_moles
		containment_field.add_thermal_energy(energy_release * 0.1)
		fast_neutrons += cur_reaction.free_neutron_moles * uptake_moles
		fusion_mass_flux += uptake_moles
		fusion_reaction_fractions[cur_reaction.name] = uptake_moles
		fusion_energy_fractions[cur_reaction.name] = energy_release
		total_energy_release += energy_release
		xray_flux += uptake_moles * 17400
	for(var/key in fusion_reaction_fractions)
		fusion_reaction_fractions[key] /= fusion_mass_flux
	for(var/key in fusion_energy_fractions)
		fusion_energy_fractions[key] /= total_energy_release
	fusion_heat_radiation = total_energy_release * 0.9 // 10% go to plasma temp, 90% go to radiation
	fusion_mass_flux *= containment_field.specific_mass()
	fusion_mass_flux *= 1000000
	plasma_instability += xray_flux * 0.02

/obj/machinery/power/hybrid_reactor/proc/get_reaction_rate(minimum_reactant, plasma_temp, var/decl/thermonuclear_reaction/reaction)
	var/temp_factor = (plasma_temp - reaction.minimum_temperature) / (reaction.minimum_temperature/reaction.s_factor)
	var/damp_factor = 0.82 * temp_factor**2.1
	var/instability_factor = ((0.05/(0.4*reaction.s_factor)) * sin(1000*reaction.s_factor*temp_factor) * cos(300*reaction.s_factor*temp_factor)) + (0.18/reaction.s_factor)
	var/uptake_moles = (temp_factor**2 - damp_factor + instability_factor) * ((minimum_reactant**2)/containment_field.volume) * REACTOR_REACTIVITY_MULT
	uptake_moles = min(uptake_moles, minimum_reactant)
	return uptake_moles

/obj/machinery/power/hybrid_reactor/proc/make_fusion_projections(forced)
	if(world.time >= next_record || forced)
		next_record = world.time + record_interval
		var/list/t_power = graphs["thermal_power"]
		t_power.Cut()
		var/list/field_energy = graphs["field_energy"]
		field_energy.Cut()
		var/list/energy_loss = graphs["energy_loss"]
		energy_loss.Cut()
		var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
		var/total_injection_moles = 0
		for(var/id_to_check in ids_to_check)
			var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
			total_injection_moles += (fuelport.injection_ratio / 1000000) / 0.002 // assume hydrogen
		for(var/temp_point in 90 to 490)
			var/actual_temp = temp_point * 1000000
			var/total_energy_release = 0
			var/field_energy_release = 0
			for(var/cur_reaction_type in subtypesof(/decl/thermonuclear_reaction))
				var/decl/thermonuclear_reaction/cur_reaction = GET_DECL(cur_reaction_type)
				if(!(cur_reaction.first_reactant in containment_field.gas))
					continue
				if(!(cur_reaction.second_reactant in containment_field.gas))
					continue
				if(cur_reaction.minimum_temperature > actual_temp)
					continue
				var/minimum_reactant = min(containment_field.gas[cur_reaction.first_reactant], containment_field.gas[cur_reaction.second_reactant])
				var/uptake_moles = get_reaction_rate(minimum_reactant, actual_temp, cur_reaction)
				uptake_moles = min(uptake_moles, minimum_reactant)
				if(uptake_moles < 0)
					continue
				total_energy_release += cur_reaction.mean_energy * uptake_moles
				field_energy_release += total_energy_release * 0.1
			t_power += total_energy_release
			field_energy += (field_energy_release + field_power_consumption + balancing_magnet_power)
			var/injection_energy_loss = total_injection_moles * 28.84 * actual_temp
			var/radiative_energy_loss = (((containment_field.get_mass()**2)/containment_field.volume) * sqrt(actual_temp) * RADIATIVE_LOSS_K) * (((1 - reflector_position) * 5) + 0.1) * (2 - blanket_integrity)
			energy_loss += injection_energy_loss + (radiative_energy_loss * REACTOR_PROJECTION_COMP)
#undef RADIATIVE_LOSS_K

#define PASSIVE_INSTABILITY_DECAY 0.15 // coefficient
/obj/machinery/power/hybrid_reactor/proc/process_plasma_instability()
	if(plasma_instability > 30 && !elm_ticks && prob(plasma_instability * 0.1))
		start_edge_localized_mode()
	if(elm_ticks)
		process_edge_localized_mode()
	var/instability_removed = (plasma_instability * (balancing_magnet_power / 70000000) * magnet_integrity) + (plasma_instability * PASSIVE_INSTABILITY_DECAY)
	plasma_instability = max(0, plasma_instability - instability_removed)
#undef PASSIVE_INSTABILITY_DECAY

/obj/machinery/power/hybrid_reactor/proc/update_fuel_status()
	if(!containment)
		return
	if(meltdown_state) // special check, verify that all three are out
		var/pulled_count = 0
		var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
		for(var/id_to_check in ids_to_check)
			var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
			if(!fuelport.sealed)
				pulled_count += 1
		if(pulled_count == 3)
			point_of_no_return = FALSE
			stop_meltdown()
			rcontrol.purge()
			containment = FALSE
			var/list/our_mobs = mobs_on_main_map()
			for(var/mob/living/carbon/human/H in our_mobs)
				shake_camera(H, 10, 0.2)
			playsound(src, "explosion", 100, TRUE, 15)
			spawn(1 SECOND)
				playsound(src, "explosion", 80, TRUE, 10)
		return

	var/compromised = FALSE
	var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
	for(var/id_to_check in ids_to_check)
		var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
		if(!fuelport.sealed)
			compromised = TRUE

	if(compromised)
		rcontrol.do_message("CONTAINMENT SHUTDOWN: FUEL PORTS NOT SEALED", 3)
		containment = FALSE

// Exchange gas with the external atmosphere.
/obj/machinery/power/hybrid_reactor/proc/vent()
	var/turf/T = get_turf(superstructure)
	var/datum/gas_mixture/environment = T.return_air()
	environment.share_ratio(containment_field, 0.1)

/obj/machinery/power/hybrid_reactor/proc/start_meltdown()
	ann_name = "[pick(first_names_male)] [pick(last_names)]"
	rcontrol.do_message("CONTAINMENT POWER LOSS", 3)
	spawn(50)
		var/decl/security_state/security_state = GET_DECL(global.using_map.security_state)
		security_state.stored_security_level = security_state.current_security_level
		security_state.set_security_level(GET_DECL(/decl/security_level/default/code_amber))
		prime_alarms()
		rcontrol.do_message("THERMOELECTRIC GENERATION START", 3)
	spawn(100)
		rcontrol.do_message("PURGE ATTEMPT UNSUCCESSFUL", 3)

/obj/machinery/power/hybrid_reactor/proc/process_meltdown()
	damage_structure(0.27)
	process_meltdown_messages()
	process_meltdown_visuals()
	if(!point_of_no_return && (field_battery_charge > 1 || radiative_heat_loss < 10000000))
		stop_meltdown()
	if(!structure_integrity && !shutdown_failure)
		shutdown_failure = TRUE
		meltdown_final()

/obj/machinery/power/hybrid_reactor/proc/process_meltdown_visuals()
	switch(structure_integrity)
		if(0 to 0.45) // burn baby burn
			if(!burning)
				start_burning()

/obj/machinery/power/hybrid_reactor/proc/process_meltdown_messages()
	set waitfor = 0
	switch(ann_count)
		if(0)
			if(structure_integrity < 0.9)
				rcontrol.do_message("REACTION MONITORING SYSTEM FAILURE. CONTAINMENT STATUS UNKNOWN.", 3)
				ann_count = 1
				activate_alarms()
		if(1)
			if(structure_integrity < 0.8)
				rcontrol.do_message("CONTAINMENT PRESSURE LEAKS DETECTED. ANALYZING OPTIONS.", 3)
				ann_count = 2
		if(2)
			if(structure_integrity < 0.7)
				rcontrol.do_message("THE WINDOW TO REPAIR THE PURGE SYSTEM WILL CLOSE IN: ■■■■■■■■■■", 3)
				ann_count = 3
		if(3)
			if(structure_integrity < 0.5)
				rcontrol.do_message("CONTROLS IRRESPONSIVE. PURGE SYSTEM COMPROMISED.", 3)
				var/obj/machinery/reactor_control_node/cnode = reactor_components["control_node"]
				cnode.operable = FALSE
				point_of_no_return = TRUE
				var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
				for(var/id_to_check in ids_to_check)
					var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
					fuelport.melted = TRUE
				spawn(50)
					rcontrol.do_message("PRIMARY CONTROL NODE FAILURE. CONTAINMENT LOSS IMMINENT.", 3)
				ann_count = 4
		if(4)
			if(structure_integrity < 0.45)
				rcontrol.do_message("FUEL INJECTION FAILURE. THERMAL RUNAWAY IN PROGRESS.", 3)
				ann_count = 5
				sleep(50)
				radio_announce("ATTENTION ALL REACTOR OPERATIONS PERSONNEL.", ann_name)
				sleep(30)
				radio_announce("THIS IS OUR LAST CHANCE TO PREVENT THE UNCONTROLLABLE DETONATION OF THE H.S.S.R.", ann_name)
				sleep(50)
				radio_announce("CLIMB UP THE REACTOR UNIT, AND EJECT ALL FUEL CELLS WITHIN 10 SECONDS OF EACH OTHER.", ann_name)
				sleep(30)
				radio_announce("TO INVOKE A REACTION STALL AND STOP THE THERMAL RUNAWAY. YOU HAVE A MINUTE, GOOD LUCK.", ann_name)
				for(var/mob/living/carbon/human/H in human_mob_list)
					if(istype(H.job, /datum/job/reactor_operations))
						H.playsound_local(H, 'sound/music/howmuchmorecanyoulose.ogg', 50, 0)
						to_chat(H, SPAN_ERPBOLD("And in times like these, it's up to you to decide: How much more can you lose?"))
		if(5)
			if(structure_integrity < 0.3)
				ann_count = 6
				rcontrol.do_message("PRESSURE CONTROL INEFFECTIVE. PRESSURE ABOVE DESIGN LIMITS.", 3)
				sleep(10)
				rcontrol.do_message("INTEGRITY MONITORING SYSTEM FAILURE. CANNOT PREDICT REACTOR DETONATION.", 3)
				sleep(50)
				radio_announce("SITEWIDE RADIATION INTERLOCKS WILL CLOSE IN: 1 MINUTE.", rcontrol.name)
				addtimer(CALLBACK(src, PROC_REF(close_radlocks)), 1 MINUTE)
				sleep(10)
				radio_announce("BLAST DOORS CLOSING IN: 2 MINUTES.", rcontrol.name)
				addtimer(CALLBACK(src, PROC_REF(close_blastdoors)), 2 MINUTES)

/obj/machinery/power/hybrid_reactor/proc/stop_meltdown()
	meltdown_state = FALSE
	point_of_no_return = FALSE
	rcontrol.do_message("SUCCESSFUL REACTOR SHUTDOWN", 3)
	stop_alarms()
	stop_burning()
	var/decl/security_state/security_state = GET_DECL(global.using_map.security_state)
	security_state.stored_security_level = security_state.current_security_level
	security_state.set_security_level(security_state.high_security_level)

/obj/machinery/power/hybrid_reactor/proc/receive_power(power) //in watts
	containment_field.add_thermal_energy(power)
	return

/obj/machinery/power/hybrid_reactor/proc/prime_alarms()

/obj/machinery/power/hybrid_reactor/proc/activate_alarms()
	for(var/obj/machinery/rotating_alarm/reactor/SL in rcontrol.spinning_lights)
		addtimer(CALLBACK(SL, /obj/machinery/rotating_alarm/proc/set_on), rand(1,20))
		SL.evac_alarm = new(SL, TRUE)

/obj/machinery/power/hybrid_reactor/proc/stop_alarms()
	for(var/obj/machinery/rotating_alarm/reactor/SL in rcontrol.spinning_lights)
		SL.set_off()
		QDEL_NULL(SL.evac_alarm)

/obj/machinery/power/hybrid_reactor/proc/start_burning()
	set waitfor = FALSE
	burning = TRUE
	var/list/animate_targets = superstructure.get_above_oo() + superstructure
	for(var/thing in animate_targets)
		var/atom/movable/AM = thing
		var/obj/effect/abstract/particle_holder/our_particle_holder = new(AM.loc, /particles/smoke_continuous/fire/reactor)
		smoke_generators += our_particle_holder
		//our_particle_holder.pixel_x = 200
		//our_particle_holder.pixel_y = 120
		our_particle_holder.alpha = 220
		var/current_spawn_time = 2 SECOND
		for(var/i=0, i<20, i++)
			current_spawn_time += 3 SECONDS
			spawn(current_spawn_time)
				our_particle_holder.particles.spawning += 2
		animate(AM, color = list(3.5,0,0,0,0,0,0,0,0), time = 20 SECONDS, easing = CUBIC_EASING|EASE_OUT)
		AM.animate_filter("glow", list(color = "#ff0000", offset=2, size=10, time = 20 SECONDS, easing = CUBIC_EASING|EASE_OUT, flags = ANIMATION_PARALLEL))
		AM.animate_filter("blur", list(size=3, time = 60 SECONDS, easing = CUBIC_EASING, flags = ANIMATION_PARALLEL))
		AM.set_light(5, 1, "#ffdddd")
		spawn(5 SECONDS)
			AM.set_light(6, 2, "#ffb3b3")
		spawn(10 SECONDS)
			AM.set_light(7, 3, "#ff8181")
		spawn(20 SECONDS)
			animate(AM, color = list(3.5,0,0,2,0,0,0,0,0), time = 40 SECONDS, easing = CUBIC_EASING|EASE_OUT)
			AM.animate_filter("glow", list(color = AM.color, time = 40 SECONDS, easing = CUBIC_EASING|EASE_OUT, flags = ANIMATION_PARALLEL))
			spawn(5 SECONDS)
				AM.set_light(8, 5, "#fcac77")
			spawn(10 SECONDS)
				AM.set_light(9, 5, "#fcee6f")

/obj/machinery/power/hybrid_reactor/proc/stop_burning()
	set waitfor = FALSE
	burning = FALSE
	for(var/obj/effect/abstract/particle_holder/holder in smoke_generators)
		qdel(holder)
		smoke_generators -= holder
	var/list/animate_targets = superstructure.get_above_oo() + superstructure
	for(var/thing in animate_targets)
		var/atom/movable/AM = thing
		AM.set_light(4, 1, "#fcac77")
		animate(AM, color = null, time = 20 SECONDS, easing = CUBIC_EASING|EASE_IN)
		AM.animate_filter("glow", list(color = null, time = 10 SECONDS, easing = CUBIC_EASING|EASE_IN, flags = ANIMATION_PARALLEL))

/obj/machinery/power/hybrid_reactor/proc/damage_blanket(amount)
	blanket_integrity = Clamp(blanket_integrity - amount * 0.01 * (blanket_integrity + 0.1), 0, 1)
	switch(blanket_integrity)
		if(0.0 to 0.1)
			containment_field.adjust_gas(/decl/material/solid/boron, amount * 0.009)
		if(0.1 to 0.5)
			containment_field.adjust_gas(/decl/material/solid/silicon, amount * 0.0035)
		if(0.5 to 1.0)
			containment_field.adjust_gas(/decl/material/solid/metal/tungsten, amount* 0.0005)

/obj/machinery/power/hybrid_reactor/proc/damage_divertor(amount)
	divertor_integrity = Clamp(divertor_integrity - amount * 0.01 * (divertor_integrity + 0.1), 0, 1)
	if(!divertor_integrity && !divertor_failure)
		divertor_failure = TRUE
		var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
		for(var/id_to_check in ids_to_check)
			var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
			fuelport.melted = TRUE

/obj/machinery/power/hybrid_reactor/proc/damage_magnets(amount)
	magnet_integrity = Clamp(magnet_integrity - amount * 0.01 * (magnet_integrity + 0.1), 0, 1)

/obj/machinery/power/hybrid_reactor/proc/damage_structure(amount)
	structure_integrity = Clamp(structure_integrity - (amount * 0.01), 0, 1)

/obj/machinery/power/hybrid_reactor/proc/close_blastdoors()
	return

/obj/machinery/power/hybrid_reactor/proc/launch_fuel_cells()
	return

/obj/machinery/power/hybrid_reactor/proc/close_radlocks()
	for(var/obj/machinery/door/blast/regular/radlock/cur_radlock in rcontrol.radlocks)
		cur_radlock.force_close() //they have their own reduntant power supply systems
	radio_announce("RADIATION LOCKS: CLOSED.", rcontrol.name)

/obj/machinery/power/hybrid_reactor/proc/make_plasmaball()
	superstructure.cut_overlays()
	superstructure.icon = 'icons/obj/engine/energy_ball.dmi'
	superstructure.icon_state = "energy_ball_fast"
	superstructure.color = LIGHT_COLOR_BLUE
	superstructure.pixel_x = 0
	superstructure.pixel_y = 0
	superstructure.update_above()
	superstructure.name = "self-contained plasma sphere"
	superstructure.desc = "The heart of all death and destruction..."
	superstructure.set_light(20, 10, LIGHT_COLOR_BLUE)
	var/list/animate_targets = superstructure.get_above_oo() + superstructure
	for(var/thing in animate_targets)
		var/atom/movable/AM = thing
		animate(AM, transform = matrix()*10, time = 490, easing = CIRCULAR_EASING)

/obj/machinery/power/hybrid_reactor/proc/produce_explosion()
	stop_burning() // remove smoke
	var/turf/T = superstructure.loc
	cell_explosion(get_turf(superstructure), 15000, 20)
	var/list/our_mobs = mobs_on_main_map()
	for(var/mob/living/carbon/human/H in our_mobs)
		H.playsound_local(H.loc, 'sound/effects/explosion_huge.ogg', 20, 0)
		shake_camera(H, 140, 6)
	spawn(10 SECONDS)
		var/obj/effect/fluid/F = new(T)
		F.reagents.add_reagent(/decl/material/solid/metal/tungsten, 1000000)
		F.temperature = 3900
	radio_announce("MULTIPLE SEISMIC VIBRATIONS OF MAGNITUDE 9 DETECTED.", rcontrol.name)

/obj/machinery/power/hybrid_reactor/proc/scr_det(id)
	var/obj/effect/scripted_detonation/scr_detonation = scripted_explosions[id]
	if(scr_detonation)
		scr_detonation.trigger()

/obj/machinery/power/hybrid_reactor/proc/scr_def(id)
	var/obj/effect/scripted_deflagration/scr_deflagration
	if(scr_deflagration)
		scr_deflagration.trigger()

/obj/machinery/power/hybrid_reactor/proc/meltdown_final()
	radio_announce("I believe it's too late... We're all gonna die.", ann_name)
	addtimer(CALLBACK(src, PROC_REF(stop_alarms)), 2 MINUTES)
	var/compromised = FALSE
	var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
	for(var/id_to_check in ids_to_check)
		var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
		if(!fuelport.sealed)
			compromised = TRUE
	if(compromised)
		addtimer(CALLBACK(src, PROC_REF(meltdown_final_plasmaball)), 1 MINUTE)
	else
		addtimer(CALLBACK(src, PROC_REF(produce_explosion)), 1 MINUTE)

/obj/machinery/power/hybrid_reactor/proc/meltdown_final_plasmaball()
	set waitfor = 0
	var/list/our_mobs = mobs_on_main_map()
	for(var/mob/living/carbon/human/H in our_mobs)
		H.playsound_local(H.loc, 'sound/effects/explosion_huge.ogg', 20, 0)
		shake_camera(H, 140, 3)
	radio_announce("REACTOR CONTAINMENT FAILURE.", rcontrol.name)
	stop_burning() // remove smoke
	make_plasmaball()
	visible_message("<span class=bigdanger>The reactor implodes on itself, creating something that cannot be described with any language!</span>", range = 20)
	for(var/mob/living/carbon/human/H in our_mobs)
		H.playsound_local(H, 'sound/music/criticalmass.ogg', 50, 0)
		to_chat(H, SPAN_ERPBOLD("Here comes true fusion, the kind that destroys whole worlds. Born with technology, the first of its kind."))
	sleep(49 SECONDS)
	for(var/mob/living/carbon/human/H in our_mobs)
		to_chat(H, SPAN_ERPBOLD("Destined to starve and die, far from being controlled nor sustained."))
	sleep(27 SECONDS)
	for(var/mob/living/carbon/human/H in our_mobs)
		to_chat(H, SPAN_ERPBOLD("Everything comes to an end, as with your own existence."))
	var/list/animate_targets = superstructure.get_above_oo() + superstructure
	for(var/thing in animate_targets)
		var/atom/movable/AM = thing
		animate(AM, transform = matrix()*0.9, time = 290, easing = SINE_EASING | EASE_IN)
	for(var/obj/machinery/rotating_alarm/SL in rcontrol.spinning_lights)
		SL.set_color(COLOR_RED_LIGHT)
	spawn(29 SECONDS)
		for(var/thing in animate_targets)
			var/atom/movable/AM = thing
			animate(AM, transform = matrix()*0.01, time = 10, easing = QUAD_EASING | EASE_IN)
	sleep(30 SECONDS)
	produce_explosion()