/mob/living/carbon/human/proc/debug_medicine(user)
	to_chat(user, "------------------------------------------")
	var/obj/item/organ/internal/heart/H = GET_INTERNAL_ORGAN(src, BP_HEART)
	if(H)
		to_chat(user, "Heart Rate: [round(bpm)]")
		to_chat(user, "Heart Instability: [round(H.instability)]")
		to_chat(user, "Heart CO: [round(H.cardiac_output * 100)]%")
	else
		to_chat(user, "No heart.")
	to_chat(user, "MCV: [round(mcv*0.001, 0.1)]L/m ([round(bpm)] * [round(get_stroke_volume())])")
	to_chat(user, "TPVR: [round(tpvr)]")
	to_chat(user, "Blood Pressure: ([round(syspressure)]/[round(dyspressure)]) MAP: [round(meanpressure)]")
	to_chat(user, "Blood Saturation: [round(get_blood_saturation() * 100)]%")
	to_chat(user, "Blood Perfusion: [round(get_blood_perfusion() * 100)]%")
	to_chat(user, "Blood Volume: [round(get_blood_volume_hemo() * 100, 0.1)]%")
	to_chat(user, "------------------------------------------")
	return

/mob/living/carbon/human/proc/write_hemo_log()
	if(!real_name || real_name == "unknown")
		return
	var/obj/item/organ/internal/heart/H = GET_INTERNAL_ORGAN(src, BP_HEART)
	if(!fexists("[global.log_directory]/hemo_logs/[real_name].csv"))
		var/new_file = file("[global.log_directory]/hemo_logs/[real_name].csv")
		to_file(new_file, "Ticks\tBPM\tSYS\tDYS\tMAP\tSAT\tPERF\tMCV\tHSV\tINST\t")
	var/our_file = file("[global.log_directory]/hemo_logs/[real_name].csv")
	to_file(our_file, "\
	[world.time*0.1]\t\
	[bpm]\t\
	[syspressure]\t\
	[dyspressure]\t\
	[meanpressure]\t\
	[oxygen_amount / normal_oxygen_capacity]\t\
	[blood_perfusion]\t\
	[mcv]\t\
	[get_stroke_volume()]\t\
	[H.instability]\t\
	")