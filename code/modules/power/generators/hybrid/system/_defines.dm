#define MAX_REACTOR_VESSEL_PRESSURE 500000 //kPa
#define ALARM_REACTOR_TUNGSTEN_TEMP 3700
#define MAX_REACTOR_TUNGSTEN_TEMP 3800
#define OPERATIONAL_REACTOR_TUNGSTEN_TEMP 3550

#define OPTIMAL_REACTOR_STEAM_TEMP 530
#define MAX_REACTOR_STEAM_TEMP 1200
#define OPTIMAL_TURBINE_MASS_FLOW 2500
#define OPTIMAL_TURBINE_PRESSURE 7100
#define OPTIMAL_TURBINE_EXHAUST_TEMP 340

/datum/reactor_control_system
	var/name = "'Velocity' Control System"
	var/mode = REACTOR_CONTROL_MODE_MANUAL
	var/semiautocontrol_available = TRUE
	var/autocontrol_available = FALSE
	var/scram_control = FALSE //should we autoscram?

	var/list/all_messages = list()
	var/list/cleared_messages = list()

	var/list/spinning_lights = list()
	var/list/control_spinning_lights = list() //these are specifically inside the control room and similiar areas
	var/list/radlocks = list()

	var/list/reactor_pumps = list()
	var/list/reactor_meters = list()
	var/list/reactor_valves = list()
	var/list/announcement_monitors = list() //list of monitors we should announce warnings on
	var/obj/machinery/multitile/steam_turbine/turbine1 = null
	var/obj/machinery/multitile/steam_turbine/turbine2 = null
	var/obj/machinery/power/generator/turbine_generator/generator1 = null
	var/obj/machinery/power/generator/turbine_generator/generator2 = null
	var/last_message_clearing = 0

	var/decl/control_program/current_running_program //reference to decl

	var/should_alarm = TRUE
	var/pressure_temperature_should_alarm = FALSE

	var/list/unwanted_materials = list(
		/decl/material/gas/oxygen,
		/decl/material/gas/nitrogen,
		/decl/material/gas/helium,
		/decl/material/solid/caesium,
		/decl/material/solid/silicon,
		/decl/material/solid/carbon,
		/decl/material/solid/metal/nuclear_waste/actinides,
		/decl/material/solid/metal/beryllium,
		/decl/material/solid/metal/tungsten,
		/decl/material/gas/tungstenhexafluoride
	)

	var/obj/laser_marker
	var/laser_animating = FALSE
	var/obj/neutron_marker

	var/list/pressure_valves_to_check = list()
	var/list/meters_to_check = list(
		"T-M-TURB IN",
		"T-M-TURB EX",
		"F-M IN",
		"F-M OUT"
	)

	var/list/operation_log = list()

	var/log_timeout = 1 MINUTE

	//world.time of last related log
	var/last_power_surge_log = 0
	var/last_vibration_log = 0
	var/last_temperature_log = 0
	var/last_pressure_log = 0

	var/datum/pid_controller/pid_turb1
	var/datum/pid_controller/pid_turb2

/datum/reactor_control_system/proc/initialize()
	turbine1 = reactor_components["turbine1"]
	turbine2 = reactor_components["turbine2"]
	generator1 = reactor_components["generator1"]
	generator2 = reactor_components["generator2"]
	make_log("CLEARED LOG 1.", 1)
	make_log("CLEARED LOG 2.", 1)
	make_log("CLEARED LOG 3.", 1)
	make_log("CLEARED LOG 4.", 1)
	make_log("CLEARED LOG 5.", 1)
	make_log("CLEARED LOG 6.", 1)
	make_log("CLEARED LOG 7.", 1)
	make_log("CLEARED LOG 8.", 1)
	make_log("CLEARED LOG 9.", 1)
	make_log("CLEARED LOG 10.", 1)
	make_log("START OF LOG.", 1)
	if(!turbine1 || !turbine2)
		spawn(50)
			initialize()
	pid_turb1 = new(0.02, 0.001, 0.01, 3600, 0)
	pid_turb2 = new(0.02, 0.001, 0.01, 3600, 0)