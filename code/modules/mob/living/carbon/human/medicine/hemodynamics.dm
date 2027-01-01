/*
***** ИСТОКИ НУФАЗЫ                                                 ИСТОКИ НУФАЗЫ *****
* На третий день бог создал гемодинамическую систему медицины нуфазы;
* И велел бог никогда не осквернять код медицины бинарной логикой и выражениями rand();
* Храни веру всяк сюда входящий, сохрани рассудок перед страшнейшими [REDACTED].
***** ИСТОКИ НУФАЗЫ                                                 ИСТОКИ НУФАЗЫ *****

{P.S. молиться на адрес 1650, avenue Cedar Montreal, Quebec H3G 1A4}
*/

#define CO2_PER_02 0.8

/mob/living/carbon/human
	var/bpm = 60
	var/rand_seed_hemodynamics = 1 // 0.95-1.05
	var/rand_seed_medication =   1 // 0.75-1.25
	var/rand_seed_overdose =     1 // 0.5-1.5
	var/syspressure = 120
	var/dyspressure = 80
	var/meanpressure = 100
	var/mcv = DEFAULT_MCV //Minute Circulation Volume
	var/tpvr = 279 //Total Peripherial Vascular Resistance

	var/max_oxygen_capacity = 1450
	var/normal_oxygen_capacity = 1040
	var/oxygen_amount = 1200
	var/available_oxygen = 100 // The amount of oxygen available to organs in the current tick.
	var/oxygen_demand = 0 // The amount of oxygen consumed in the last tick

	var/co2_amount = 480
	var/normal_co2_amount = 480
	var/max_co2 = 900
	var/etco2 = 13 // partial pressure of CO2 on exhalation

	var/blood_ph = 7.4
	var/hco3 = 24 //bicarbonate

	var/add_mcv = 0
	var/blood_perfusion = 1
	var/systemic_oxygen_saturation = 1 // 0-1, basically reversed oxygen deprivation but for the entire body

/mob/living/carbon/human/proc/get_blood_volume_hemo()
	. = vessel.total_volume / species.blood_volume

/mob/living/carbon/human/proc/get_cardiac_output()
	var/obj/item/organ/internal/heart/heart = get_organ(BP_HEART, /obj/item/organ/internal/heart)
	. = heart?.cardiac_output
	if(blood_ph < 7.3)
		. *= 1 - ((7.3 - blood_ph)*0.6)

/mob/living/carbon/human/proc/get_blood_saturation()
	if(stat == DEAD)
		return 0
	if(status_flags & GODMODE)
		return 1
	. = oxygen_amount / normal_oxygen_capacity

/mob/living/carbon/human/proc/cache_systemic_saturation()
	if(systemic_oxygen_saturation < 0.5)
		systemic_oxygen_saturation = min(0.5, blood_perfusion)
		return
	systemic_oxygen_saturation = max(0.5, systemic_oxygen_saturation)
	if(blood_perfusion > systemic_oxygen_saturation)
		systemic_oxygen_saturation += blood_perfusion * 0.05
	else
		systemic_oxygen_saturation -= 0.05
	systemic_oxygen_saturation = min(1, systemic_oxygen_saturation)

#define MCV_COEF(mcv, metabolic_coefficient) ((mcv / NORMAL_MCV) * metabolic_coefficient)

/mob/living/carbon/human/proc/get_blood_perfusion()
	return blood_perfusion

/mob/living/carbon/human/proc/cache_blood_perfusion()
	blood_perfusion = Interpolate(blood_perfusion, CLAMP01(MCV_COEF(mcv, rand_seed_hemodynamics) * oxygen_amount/1200 * meanpressure / NORMAL_MEAN_PRESSURE), HEMODYNAMICS_INTERPOLATE_FACTOR)

#undef MCV_COEF

#define VENOUS_RETURN_COEF(dyspressure) min(2, dyspressure / 80)
#define AFTERLOAD_COEF(syspressure) max(0.6, syspressure / 120)

/mob/living/carbon/human/proc/get_stroke_volume()
	//blood volume, preload, afterload, cardiac contractility
	var/stroke_volume_coeff = get_blood_volume_hemo() * VENOUS_RETURN_COEF(dyspressure) * get_cardiac_output() / AFTERLOAD_COEF(syspressure)
	return NORMAL_STROKE_VOLUME * stroke_volume_coeff

#undef VENOUS_RETURN_COEF
#undef AFTERLOAD_COEF

/mob/living/carbon/human/proc/update_oxygen_capacities()
	normal_oxygen_capacity = round(vessel.total_volume * 0.2) + get_skill_value(SKILL_FITNESS) * 130 //1 liter of blood can contain 200ml of oxygen + spleen storage
	max_oxygen_capacity = normal_oxygen_capacity * 1.1
	oxygen_amount = clamp(oxygen_amount, 0, max_oxygen_capacity)

#define PULSE_PRESSURE(stroke_volume) stroke_volume * 0.5714
#define MCV_PRESSURE(add_mcv) add_mcv * 0.023

/mob/living/carbon/human/proc/process_hemodynamics()
	var/obj/item/organ/internal/heart/heart = get_organ(BP_HEART, /obj/item/organ/internal/heart)
	if(heart)
		if(BP_IS_PROSTHETIC(heart))
			bpm = 60
		else
			bpm = heart.pulse + heart.external_pump
	else
		bpm = 0

	var/ccp = 0 //cardiac cycle period
	if(bpm > 0)
		ccp = 60/bpm

	cache_blood_perfusion()
	cache_systemic_saturation()

	tpvr = rand_seed_hemodynamics * 312.50746 //base
	tpvr += syspressure * (0.0008 * syspressure - 0.8833) //this simulates vascular elasticity. More pressure - less TPVR, and side versa
	tpvr += LAZYACCESS0(chem_effects, CE_PRESSURE) //medication effects
	tpvr -= getToxLoss() * 0.203 //toxicity dilates vessels
	tpvr *= systemic_oxygen_saturation //vasoconstriction depends on muscles, muscles need oxygen
	var/ph_factor = 1
	if(blood_ph < 7.35)
		ph_factor = 1.0 - ((7.35 - blood_ph)*0.35)
	else if(blood_ph > 7.45)
		ph_factor = 1.0 + ((blood_ph - 7.45)*0.25)
	tpvr *= ph_factor
	tpvr = clamp(tpvr, TPVR_MIN, TPVR_MAX) //static friction and elasticity flatline

	var/bpmd = ccp * 0.109 + 0.159
	var/coeff = get_blood_volume_hemo() * (bpmd * 3.73134328) * get_cardiac_output()
	var/bpm53 = bpm * coeff * 53.0
	var/stroke_volume = get_stroke_volume()
	dyspressure = max(0, Interpolate(dyspressure, ((tpvr * (2180 + bpm53))/(17820 - bpm53) + MCV_PRESSURE(add_mcv*0.7))*get_blood_volume_hemo()*rand_seed_hemodynamics, HEMODYNAMICS_INTERPOLATE_FACTOR))
	syspressure = clamp(Interpolate(syspressure, dyspressure + PULSE_PRESSURE(stroke_volume) + (MCV_PRESSURE(add_mcv)*get_blood_volume_hemo()*rand_seed_hemodynamics), HEMODYNAMICS_INTERPOLATE_FACTOR), 0, 433)
	dyspressure = min(dyspressure, max(10, syspressure)-8) // static pressure loss
	meanpressure = dyspressure + (syspressure - dyspressure) * 0.33

	mcv = clamp(((bpm * stroke_volume) + (add_mcv * get_blood_volume_hemo())), 0, 32000)
	add_mcv = 0

	write_hemo_log()
	update_available_oxygen()
	update_ph()

#undef PULSE_PRESSURE
#undef MCV_PRESSURE

// in ml/min
#define BLOOD_OXYGEN_CONTENT(oxygen_amount, blood_amount) oxygen_amount / blood_amount
#define OXYGEN_DELIVERY(cardiac_output, oxygen_amount, blood_amount) (cardiac_output * BLOOD_OXYGEN_CONTENT(oxygen_amount, blood_amount))
#define OXYGEN_AVAILABLE(cardiac_output, oxygen_amount, blood_amount) (0.35 * OXYGEN_DELIVERY(cardiac_output, oxygen_amount, blood_amount))

/mob/living/carbon/human/proc/update_available_oxygen()
	available_oxygen = OXYGEN_AVAILABLE(mcv, oxygen_amount, vessel.total_volume) / 30
	oxygen_demand = 0

#undef BLOOD_OXYGEN_CONTENT
#undef OXYGEN_DELIVERY
#undef OXYGEN_AVAILABLE

/mob/living/carbon/human/proc/consume_oxygen(amount, bypass_available)
	if(available_oxygen > amount || bypass_available)
		oxygen_amount -= amount
		if(!bypass_available)
			available_oxygen -= amount
		oxygen_demand += amount
		co2_amount = min(max_co2, co2_amount + amount * CO2_PER_02)
		return 1
	return 0

/mob/living/carbon/human/proc/update_ph()
	var/pco2 = (co2_amount / normal_co2_amount) * 40
	pco2 = max(pco2, 1)
	var/ratio = hco3 / (0.03 * pco2)
	blood_ph = 6.1 + log(10, ratio)

/mob/living/carbon/human/proc/add_oxygen(amount)
	oxygen_amount = clamp(oxygen_amount + amount, 0, max_oxygen_capacity)
	if(oxygen_amount < normal_oxygen_capacity - 10)
		return 0
	return 1

/mob/living/carbon/human/proc/get_blood_pressure_fluffy()
	if(syspressure < 30)
		return "0/0"
	return "[round(syspressure) + rand(-10, 10)]/[round(dyspressure) + rand(-10, 10)]"

// УРОВЕНЬ ПРОЙДЕН!!!