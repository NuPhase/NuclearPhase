/obj/item/paper/reactor/reignition
	name = "Fusion Reignition Checklist"
	info = "\
<center><h3>FUSION REIGNITION PROCEDURE</h3></center><BR>\
<center><b>Last revised: (10/01/2206)</b></center><BR>\
<i>Rewritten to accomodate the newest modifications.</i><BR>\
<i>Lines that are <u>underlined</u> should not be executed for unmentioned reasons.</i><BR>\
<BR>\
<BR>\
<BR>\
<u>REQUEST CLEARANCE FROM FESS</u><BR>\
Complete \[Chamber Baking Checklist\]<BR>\
VERIFY BAT CHARGE<BR>\
VERIFY CONTAINMENT STATUS<BR>\
-LAS-ARM to ARMED<BR>\
-LAS-OMODE to IGNITION<BR>\
<u>-REALIGN SHOCK DAMPERS</u><BR>\
<BR>\
-AFTER CAPACITORS CHARGED-<BR>\
-LAR-PRIMER to PRIME<BR>\
<BR>\
-AFTER IGNITION-<BR>\
-LAS-ARM to DISARMED<BR>"

/obj/item/paper/reactor/baking
	name = "Chamber Baking Checklist"
	info = "\
<center><h3>CHAMBER BAKING PROCEDURE</h3></center><BR>\
<center><b>Last revised: (10/01/2206)</b></center><BR>\
<i>Rewritten to accomodate the newest modifications.</i><BR>\
<i>Lines that are <u>underlined</u> should not be executed for unmentioned reasons.</i><BR>\
<BR>\
<BR>\
<BR>\
-Energize containment<BR>\
-FUEL V-MAIN to 0mg/s<BR>\
-CHAMBER VACUUM PUMP to ON<BR>\
-AFTER CHAMBER MASS < 10mg<BR>\
-CHAMBER VACUUM PUMP to OFF<BR>"

/obj/item/paper/reactor/turbinerunup
	name = "Turbine Runup Checklist"
	info = "\
	<center><h3>TURBINE RUNUP PROCEDURE</h3></center><BR>\
	<center><b>Last revised: (10/01/2206)</b></center><BR>\
	<i>Rewritten to accomodate the newest modifications.</i><BR>\
	<i>Lines that are <u>underlined</u> should not be executed for unmentioned reasons.</i><BR>\
	<BR>\
	<BR>\
	<BR>\
	-START PREPARATIONS-<BR>\
	Verify:<BR>\
	-Steam pressure 6000-7500kPa<BR>\
	-Steam temperature >520K<BR>\
	-Coolant level >80%<BR>\
	At all times during runup, maintain:<BR>\
	-Steam pressure >6000kPa<BR>\
	-Steam temperature >520K<BR>\
	-Turbine exhaust temperature >340K<BR>\
	<BR>\
	-INITIAL RUNUP-<BR>\
	-ISO-SUPERHEATER OUT to OPEN<BR>\
	-ISO-EXCHANGER OUT to OPEN<BR>\
	Skip to HOT RUNUP if RPM > 800.<BR>\
	-TURB V-GRATES to OPEN<BR>\
	-TURB 1-EXPANSION to 26%<BR>\
	-TURB 1V-IN to 10%<BR>\
	Adjust expansion during runup to maintain an exhaust temperature of 375K<BR>\
	If enabled, autocontrol will do this for you.<BR>\
	Above 200RPM:<BR>\
	-TURB 1V-IN to 50%<BR>\
	Above 800RPM:<BR>\
	-TURB V-GRATES to CLOSED<BR>\
	<BR>\
	-HOT RUNUP-<BR>\
	-TURB 1V-IN to 100%<BR>\
	Above 1800RPM:<BR>\
	-TURB 1-GRID to ON<BR>\
	Adjust inlet valve to maintain an energy balance of 0<BR>\
	If enabled, autocontrol will do this for you.<BR>\
	<BR>\
	"

/obj/item/paper/reactor/runaway
	name = "ABN-RUNAWAY SHUTDOWN"
	info = "\
<center><h3>RUNAWAY SHUTDOWN</h3></center><BR>\
<center><b>Last revised: (10/01/2206)</b></center><BR>\
<i>Rewritten to accomodate the newest modifications.</i><BR>\
<i>Lines that are <u>underlined</u> should not be executed for unmentioned reasons.</i><BR>\
<BR>\
<BR>\
<BR>\
Entry conditions(1 must be present):<BR>\
-Field battery at 0%<BR>\
-Divertors inoperable<BR>\
-Blanket inoperable<BR>\
-Inability to shutdown normally<BR>\
<BR>\
WARNING: This procedure WILL damage the reactor. Do not execute without reason.<BR>\
<BR>\
1.1 - Switch to semi-auto control<BR>\
1.2 - Purge the reactor<BR>\
1.3 - Stop fuel injection<BR>\
1.4 - Perform chamber quench<BR>\
1.5 - Switch reflectors to 0%<BR>\
<BR>\
Continue only if those steps were unsuccessful in stopping the reactor.<BR>\
<BR>\
2.1 - Vent containment<BR>\
2.2 - Maximize fuel injection<BR>\
2.3 - Eject fuel cells<BR>\
"

/obj/item/paper/reactor/power_loss
	name = "ABN-POWER LOSS"
	info = "\
<center><h3>POWER LOSS PROCEDURE</h3></center><BR>\
<center><b>Last revised: (10/01/2206)</b></center><BR>\
<i>Rewritten to accomodate the newest modifications.</i><BR>\
<i>Lines that are <u>underlined</u> should not be executed for unmentioned reasons.</i><BR>\
<BR>\
<BR>\
<BR>\
Stop performing this procedure if power is restored.<BR>\
<BR>\
1.1 - Switch to semi-auto control<BR>\
1.2 - Verify BATTERY CHARGER is on<BR>\
1.3 - Switch reflectors to 100%<BR>\
1.4 - Stop fuel injection<BR>\
<BR>\
If reactor thermoelectric generation started:<BR>\
2.1 - Activate fire suppression<BR>\
2.2 - Perform ABN-RUNAWAY<BR>\
"

/obj/item/paper/reactor/leakage
	name = "ABN-LEAKAGE"
	info = "\
<center><h3>LEAK PROCEDURES</h3></center><BR>\
<center><b>Last revised: (10/01/2206)</b></center><BR>\
<i>Rewritten to accomodate the newest modifications.</i><BR>\
<i>Lines that are <u>underlined</u> should not be executed for unmentioned reasons.</i><BR>\
<BR>\
<BR>\
<BR>\
Entry conditions(2 must be present):<BR>\
-Loss of fluid in one of the loops<BR>\
-Temperature/pressure alarms on atmos monitors<BR>\
-Visual confirmation of damage<BR>\
<BR>\
Before starting the checklist, the leaking loop must be determined. If any liquid metal is present, the source is the Feed loop. If water is present, the source is the turbine loop.<BR>\
<BR>\
<center><h2>Turbine Loop</h2></center><BR>\
Water leak before Feed Pumps:<BR>\
1.1 - Trip turbines<BR>\
1.2 - Shutdown feedwater pumps<BR>\
1.3 - Close ISO-EXCHANGER OUT<BR>\
1.4 - Close ISO-SUPERHEATER OUT<BR>\
1.5 - Perform repairs<BR>\
<BR>\
Water leak before Steam Generator:<BR>\
2.1 - Shutdown feedwater pumps<BR>\
2.2 - Close ISO-EXCHANGER FEED<BR>\
2.3 - If SG level is below -1.5m, trip the turbines<BR>\
2.4 - Perform repairs<BR>\
<BR>\
Steam Leak before Turbines:<BR>\
3.1 - Close ISO-EXCHANGER OUT<BR>\
3.2 - Close ISO-SUPERHEATER OUT<BR>\
3.3 - Open TURB V-BYPASS<BR>\
3.4 - Perform repairs<BR>\
<BR>\
Steam Leak after Turbines:<BR>\
4.1 - Trip turbines<BR>\
4.2 - Close TURB V-BYPASS<BR>\
4.3 - Close COND COOLANT-IN<BR>\
4.4 - Perform repairs<BR>\
<BR>\
<center><h2>Feed Loop</h2></center><BR>\
<BR>\
5.1 - Trip reactor by pressing EP-SCRAM<BR>\
5.2 - Shutdown circulation pumps<BR>\
5.3 - Switch control system to manual<BR>\
5.4 - Close T-V EXCHANGER<BR>\
5.5 - Close T-V SUPERHEATER<BR>\
5.6 - Perform repairs<BR>\
If SG pressure drops below 5MPa:<BR>\
5.7 - Trip the turbines<BR>\
<BR>\
"