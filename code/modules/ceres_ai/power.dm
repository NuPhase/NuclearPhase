/datum/facility_ai/proc/add_server(obj/machinery/ai_server/target)
	servers += target
	check_all_servers()

/datum/facility_ai/proc/remove_server(obj/machinery/ai_server/target)
	servers -= target
	check_all_servers()

// Returns the server corruption ratio (0-1)
/datum/facility_ai/proc/get_server_corruption(obj/machinery/ai_server/target)
	return target.corruption

// Whether the server has power
/datum/facility_ai/proc/check_server(obj/machinery/ai_server/target)
	return target.powered(EQUIP)

// Sets the amount of server power available and updates corruption_level.
/datum/facility_ai/proc/check_all_servers()
	var/working_servers = 0
	corruption_level = 0
	for(var/obj/machinery/ai_server/target in servers)
		corruption_level += target.corruption / length(servers)
		if(check_server(target))
			working_servers++
	computational_power = working_servers * COMP_POWER_PER_SERVER

/datum/facility_ai/proc/start_computing()
	computing = TRUE
	for(var/obj/machinery/ai_server/target in servers)
		target.update_use_power(POWER_USE_ACTIVE)

/datum/facility_ai/proc/stop_computing()
	computing = FALSE
	for(var/obj/machinery/ai_server/target in servers)
		target.update_use_power(POWER_USE_IDLE)