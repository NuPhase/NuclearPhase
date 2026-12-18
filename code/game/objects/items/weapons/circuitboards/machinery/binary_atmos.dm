/obj/item/stock_parts/circuitboard/binary_atmos
	board_type = "machine"
	additional_spawn_components = list(
		/obj/item/stock_parts/console_screen = 1,
		/obj/item/stock_parts/keyboard = 1,
		/obj/item/stock_parts/power/apc/buildable = 1
	)

/obj/item/stock_parts/circuitboard/binary_atmos/cryocooler
	name = "circuitboard (vapor-compression refrigerator)"
	build_path = /obj/machinery/multitile/refrigerator
	req_components = list(
							/obj/item/stack/cable_coil = 20,
							/obj/item/stock_parts/motor = 3)

/obj/item/stock_parts/circuitboard/binary_atmos/feed_pump
	name = "circuitboard (feedwater pump)"
	build_path = /obj/machinery/atmospherics/binary/pump/adv/turbineloop
	req_components = list(
							/obj/item/stack/cable_coil = 20,
							/obj/item/stock_parts/motor/large = 1,
							/obj/item/stock_parts/contactor = 1,
							/obj/item/stock_parts/shielding/heat = 1
							)
	additional_spawn_components = list(
		/obj/item/stock_parts/console_screen = 1,
		/obj/item/stock_parts/keyboard = 1,
		/obj/item/stock_parts/power/apc/buildable = 1,
		/obj/item/stock_parts/seal = 1
	)