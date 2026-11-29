/decl/control_program
	var/name = "Program One"
	var/code = "P1"

/decl/control_program/proc/can_initiate()
	return TRUE
/decl/control_program/proc/initiated()
	return
/decl/control_program/proc/process()
	return
/decl/control_program/proc/abrupted()
	return
/decl/control_program/proc/end()
	return

/decl/control_program/idle
	name = "Idle"
	code = "P00"

/decl/control_program/full_power
	name = "Full Power Operation"
	code = "P11"
	var/target_power = 3000000000
	var/target_temp = 138000000 // D-T best temp

/decl/control_program/full_power/can_initiate()
	var/obj/machinery/power/hybrid_reactor/R = reactor_components["core"]
	return (rcontrol.turbine1.rpm > 3000 && rcontrol.turbine2.rpm > 3000 && R.containment_field.temperature > 90000000)

/decl/control_program/reduced_power
	name = "Reduced Power Operation"
	code = "P12"
	var/target_power = 1500000000
	var/target_temp = 138000000 // D-T best temp

/decl/control_program/reduced_power/can_initiate()
	var/obj/machinery/power/hybrid_reactor/R = reactor_components["core"]
	return (rcontrol.turbine1.rpm > 3000 && R.containment_field.temperature > 90000000)

/decl/control_program/reduced_power/process()
	var/obj/machinery/power/hybrid_reactor/R = reactor_components["core"]
	var/power_deviation = R.radiative_heat_loss - target_power
	var/temp_deviation = R.containment_field.temperature - target_temp

	if(abs(power_deviation) < 150000000) // normal operation, optimize
		var/adjustment = (power_deviation * 0.0000000001) - (temp_deviation * 0.00000000015)
		adjustment = Clamp(adjustment, -0.001, 0.001)
		R.reflector_position = Clamp(R.reflector_position + adjustment, 0, 1)
	else // big deviation, rougher logic. Only focus on temperature.
		if(abs(temp_deviation) > 2000000)
			if(temp_deviation > 0)
				R.reflector_position = max(0, R.reflector_position - 0.01)
			else if(temp_deviation < 0)
				R.reflector_position = min(1, R.reflector_position + 0.01)

	if(temp_deviation < -15000000) // too cold, not safe to inject fuel
		var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
		for(var/id_to_check in ids_to_check)
			var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
			fuelport.injection_ratio = 0 //mg/s
		return

	if(power_deviation < -10000000) // 10MW deadband, not enough power
		var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
		for(var/id_to_check in ids_to_check)
			var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
			fuelport.injection_ratio += 0.05 //mg/s
	else if(power_deviation > 10000000) // 10MW deadband, too much power
		var/list/ids_to_check = list("fuel1", "fuel2", "fuel3")
		for(var/id_to_check in ids_to_check)
			var/obj/machinery/reactor_fuelport/fuelport = reactor_components[id_to_check]
			fuelport.injection_ratio -= 0.05 //mg/s
			fuelport.injection_ratio = max(0, fuelport.injection_ratio)

/decl/control_program/startup
	name = "Cold Startup"
	code = "P21"

/decl/control_program/reignition
	name = "Reignition"
	code = "P22"

/decl/control_program/scram
	name = "Emergency Shutdown"
	code = "P31"

/decl/control_program/shutdown
	name = "Full Shutdown"
	code = "P32"