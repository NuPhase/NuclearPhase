/obj/machinery/reagent_temperature/reactor
	name = "chemical reactor"
	desc = "A machine that can keep its contents at a specific temperature."
	icon = 'icons/obj/xenoarchaeology.dmi'
	icon_state = "xenoarch_harvester"
	active_power_usage = 50000
	max_temperature = 2910 CELSIUS
	min_temperature = 77
	permitted_types = list(/obj/item/chems/glass/beaker/vessel)
	interact_offline = TRUE

/obj/machinery/reagent_temperature/stove/on_update_icon()
	var/list/adding_overlays
	if(container)
		if(!beaker_icon)
			beaker_icon = image(icon, "xenoarch_harvester_battery-beaker")
		LAZYADD(adding_overlays, beaker_icon)
	overlays = adding_overlays