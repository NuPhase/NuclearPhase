var/global/obj/machinery/atmospherics/unary/biodome_sprinkler_outlet/biodome_outlet

/obj/machinery/atmospherics/unary/biodome_sprinkler_inlet
	icon = 'icons/obj/atmospherics/pipes/pipes-s.dmi'
	icon_state = "inlet"

	name = "biodome sprinkler inlet"
	desc = "A header that connects to biodome sprinklers. Takes water."

	dir = SOUTH
	initialize_directions = SOUTH

	interact_offline = TRUE
	uncreated_component_parts = null
	frame_type = /obj/item/pipe
	construct_state = /decl/machine_construction/pipe

	connect_types = CONNECT_TYPE_REGULAR|CONNECT_TYPE_FUEL|CONNECT_TYPE_WATER
	build_icon_state = "inlet"

	pipe_class = PIPE_CLASS_UNARY

/obj/machinery/atmospherics/unary/biodome_sprinkler_inlet/Process()
	. = ..()
	if(!air_contents.total_moles || !biodome_outlet)
		return
	var/transfer_moles = (air_contents.total_moles * 0.5) + (air_contents.net_flow_mass / air_contents.specific_mass())
	biodome_outlet.air_contents.merge(air_contents.remove(transfer_moles))
	var/mole_deficit = transfer_moles - air_contents.total_moles
	if(mole_deficit > 0)
		air_contents.suction_moles = mole_deficit
	else
		air_contents.suction_moles = 0

/obj/machinery/atmospherics/unary/biodome_sprinkler_outlet
	icon = 'icons/obj/atmospherics/pipes/pipes-s.dmi'
	icon_state = "trunk"

	name = "biodome water drain outlet"
	desc = "Takes water from the drains at the bottom of the biodome."

	dir = SOUTH
	initialize_directions = SOUTH

	interact_offline = TRUE
	uncreated_component_parts = null
	frame_type = /obj/item/pipe
	construct_state = /decl/machine_construction/pipe

	connect_types = CONNECT_TYPE_REGULAR|CONNECT_TYPE_FUEL|CONNECT_TYPE_WATER
	build_icon_state = "trunk"

	pipe_class = PIPE_CLASS_UNARY

/obj/machinery/atmospherics/unary/biodome_sprinkler_outlet/Initialize()
	. = ..()
	if(biodome_outlet)
		CRASH("Two biodome outlets on the map")
	biodome_outlet = src

/obj/machinery/atmospherics/unary/biodome_sprinkler_outlet/Destroy()
	. = ..()
	biodome_outlet = null