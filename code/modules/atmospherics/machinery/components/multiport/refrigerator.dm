/obj/machinery/multitile/refrigerator
	name = "vapor-compression refrigerator"
	desc = "A large industrial heat pump that utilizes phase change to move heat."

	icon = 'icons/obj/machines/96x96.dmi'
	icon_state = "cryocooler-off"
	map_port_volume = 1000
	use_power = POWER_USE_OFF

	width = 2
	height = 2
	bound_width = 96
	bound_height = 96

	map_ports = list(
		list(2, 2, NORTH, "Source Fluid OUT"),
		list(2, 0, SOUTH, "Source Fluid IN"),
		list(0, 0, SOUTH, "Sink Fluid IN"),
		list(0, 2, NORTH, "Sink Fluid OUT")
	)

	var/power_rating = 5000000
	var/target_temperature = T20C
	var/default_efficiency = 4
	var/actual_efficiency = 4
	var/last_power_draw = 0

/obj/machinery/multitile/refrigerator/on
	use_power = POWER_USE_IDLE

/obj/machinery/multitile/refrigerator/on/Initialize()
	. = ..()
	update_icon()

/obj/machinery/multitile/refrigerator/get_mechanics_info()
	return "This machine takes in the source fluid and transfers thermal energy from it into the sink fluid.\
	 That means source is cooled, sink is heated. Energy conservation laws apply.\
	 Efficiency depends on the temperature difference. High differences lower efficiency."

/obj/machinery/multitile/refrigerator/examine(mob/user)
	. = ..()
	to_chat(user, SPAN_NOTICE("-----------------------"))
	to_chat(user, SPAN_NOTICE("Efficiency: [round(actual_efficiency * 100)]%"))
	to_chat(user, SPAN_NOTICE("Power draw: [watts_to_text(last_power_draw)]"))
	to_chat(user, SPAN_NOTICE("-----------------------"))

/obj/machinery/multitile/refrigerator/physical_attack_hand(user)
	. = ..()
	if(!use_power)
		use_power = POWER_USE_IDLE
		to_chat(user, SPAN_NOTICE("You turn on the [src]"))
		update_icon()
	else
		use_power = POWER_USE_OFF
		to_chat(user, SPAN_NOTICE("You turn off the [src]"))
		update_icon()

/obj/machinery/multitile/refrigerator/on_update_icon()
	cut_overlays()
	if(use_power == POWER_USE_IDLE)
		add_overlay(emissive_overlay(icon, "cryocooler-on"))

/obj/machinery/multitile/refrigerator/Process()
	var/datum/gas_mixture/source_in = port_gases["Source Fluid IN"]
	var/datum/gas_mixture/source_out = port_gases["Source Fluid OUT"]
	var/datum/gas_mixture/sink_in = port_gases["Sink Fluid IN"]
	var/datum/gas_mixture/sink_out = port_gases["Sink Fluid OUT"]
	last_power_draw = 0
	var/obj/machinery/atmospherics/unary/multiport/source_outlet_port = port_refs["Source Fluid OUT"]
	var/obj/machinery/atmospherics/unary/multiport/sink_outlet_port = port_refs["Sink Fluid OUT"]
	source_outlet_port.daddy_forced_flow = 0
	sink_outlet_port.daddy_forced_flow = 0
	if((stat & (NOPOWER|BROKEN)) || !use_power)
		return
	var/pressure_delta = sink_in.pressure - sink_out.pressure
	if(pressure_delta < 0 || !source_in.total_moles)
		return
	var/flow_moles = calculate_equalize_moles(source_in, source_out)
	if(source_in.temperature > target_temperature)
		actual_efficiency = default_efficiency * (source_in.temperature / sink_in.temperature)
		var/temperature_delta = target_temperature - source_in.temperature
		var/required_energy_transfer = flow_moles * (source_in.heat_capacity() / source_in.total_moles) * temperature_delta
		var/actual_energy_transfer = min(abs(required_energy_transfer), power_rating * actual_efficiency)
		use_power_oneoff(actual_energy_transfer / actual_efficiency)
		last_power_draw = actual_energy_transfer / actual_efficiency
		source_outlet_port.daddy_forced_flow = flow_moles * source_in.specific_mass()
		var/sink_flow_moles = calculate_equalize_moles(sink_in, sink_out)
		sink_outlet_port.daddy_forced_flow = sink_flow_moles * sink_in.specific_mass()
		source_out.merge(source_in.remove(flow_moles))
		sink_out.merge(sink_in.remove(sink_flow_moles))
		source_out.add_thermal_energy(actual_energy_transfer * -1)
		sink_out.add_thermal_energy(actual_energy_transfer)
	else
		source_out.merge(source_in.remove(flow_moles))