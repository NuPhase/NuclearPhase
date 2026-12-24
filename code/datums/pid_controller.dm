/datum/pid_controller
	var/gain_p = 1 // proportional, A = gain_p * error
	var/gain_i = 1 // integral, A = gain_i * error_sum
	var/gain_d = 1 // derivative, A = -gain_d * error_change_rate
	var/setpoint = 0 // target value
	var/deadband = 0.01 // errors less than this will be ignored
	var/last_error = 0
	var/error_sum = 0
	var/max_error_sum = 0

/datum/pid_controller/New(kp, ki, kd, sp, db)
	gain_p = kp
	gain_i = ki
	gain_d = kd
	setpoint = sp
	deadband = db
	max_error_sum = setpoint*0.1

/datum/pid_controller/proc/control(process_value, last_value=0)
	if(!process_value)
		return last_value
	var/v_error = setpoint - process_value
	if(deadband > abs(v_error))
		return last_value
	var/control_output = 0

	if(gain_p)
		control_output += gain_p * v_error
	if(gain_i)
		error_sum = Clamp(error_sum + v_error, -max_error_sum, max_error_sum)
		control_output += gain_i * error_sum
	if(gain_d)
		var/error_change_rate = v_error - last_error
		control_output -= gain_d * error_change_rate

	last_error = v_error
	return control_output
