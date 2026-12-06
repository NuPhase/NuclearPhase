/obj/machinery/reactor_display/group/pumps
	name = "pumps monitoring display"
	overlaying = "area_atmos"
	var/title = "Pump Monitoring"
	var/list/pump_id_list = list()

/obj/machinery/reactor_display/group/pumps/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "PumpMonitor", "Pump Monitoring")
		ui.open()
		ui.set_autoupdate(1)

/obj/machinery/reactor_display/group/pumps/tgui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(action == "changePumpMode")
		if(!(params["targetMode"] in list(REACTOR_PUMP_MODE_OFF, REACTOR_PUMP_MODE_IDLE, REACTOR_PUMP_MODE_MAX)))
			return
		if(!(params["id"] in pump_id_list))
			return
		var/obj/machinery/atmospherics/binary/pump/adv/cur_pump = rcontrol.reactor_pumps[params["id"]]
		if(!cur_pump)
			return
		cur_pump.update_mode(params["targetMode"])
		return TRUE
	return FALSE

/obj/machinery/reactor_display/group/pumps/tgui_data(mob/user)
	var/list/data = list()
	data["title"] = title

	var/list/pump_list = list()
	for(var/pump_id in pump_id_list)
		var/list/this_list = list()
		this_list["id"] = pump_id
		var/obj/machinery/atmospherics/binary/pump/adv/cur_pump = rcontrol.reactor_pumps[pump_id]
		if(!cur_pump)
			this_list["found"] = FALSE
			pump_list += list(this_list)
			continue
		this_list["found"] = TRUE
		this_list["mode"] = cur_pump.mode
		this_list["curMassFlow"] = cur_pump.last_mass_flow
		this_list["maxMassFlow"] = cur_pump.flow_capacity
		this_list["currentRPM"] = cur_pump.rpm
		this_list["targetRPM"] = cur_pump.target_rpm
		this_list["curPressureDelta"] = cur_pump.air2.pressure - cur_pump.air1.pressure
		this_list["maxPressureDelta"] = cur_pump.max_pressure
		this_list["curPowerDraw"] = cur_pump.last_power_draw
		this_list["maxPowerDraw"] = cur_pump.power_rating
		this_list["inletPressure"] = cur_pump.air1.pressure
		this_list["outletPressure"] = cur_pump.air2.pressure
		this_list["inletTemperature"] = cur_pump.air1.temperature
		this_list["outletTemperature"] = cur_pump.air2.temperature
		pump_list += list(this_list)

	data["pumpList"] = pump_list
	return data

/obj/machinery/reactor_display/group/pumps/test
	title = "Pump Test"
	pump_id_list = list("test 1", "test 2", "test 3", "test 4", "test 1", "test 6")