/datum/ai/an_robot
	name = "robot"
	expected_type = /mob/living/simple_animal/robot

	processing_modules = list(
		/decl/ai_module/find_target_from_list,
		/decl/ai_module/find_path,
		/decl/ai_module/interact_with_objects,
		/decl/ai_module/combat/ranged,
		/decl/ai_module/search_room
	)
	faction = "silicon"
	var/obj/item/handcuffs/cyborg/handcuffs
	var/lethal_mode = FALSE

/datum/ai/an_robot/New(mob/living/target_body)
	. = ..()
	handcuffs = new(target_body)

/datum/ai/an_robot/Destroy()
	. = ..()
	QDEL_NULL(handcuffs)

/datum/ai/an_robot/attack(atom/A)
	if(!lethal_mode)
		if(mob_target.incapacitated(INCAPACITATION_DISABLED))
			cuff_target(mob_target)
		return
	if(mob_target.stat != CONSCIOUS)
		return
	var/mob/living/simple_animal/robot/real_body = body
	body.face_atom(mob_target)
	body.setClickCooldown(15)
	mob_target.attackby(real_body.get_natural_weapon(), real_body)
	return

/datum/ai/an_robot/proc/cuff_target(var/mob/living/carbon/C)
	if(istype(C) && !C.get_equipped_item(slot_handcuffed_str))
		handcuffs.place_handcuffs(C, body, check_holding=FALSE)

/datum/ai/an_robot/attack_ranged(atom/A)
	if(mob_target.stat != CONSCIOUS)
		return
	if(!lethal_mode && (mob_target.incapacitated(INCAPACITATION_DISABLED) || mob_target.get_equipped_item(slot_handcuffed_str)))
		return
	var/turf/T = get_turf(mob_target)
	var/mob/living/simple_animal/robot/real_body = body
	playsound(body, 'sound/voice/combat_drone/klaxon.mp3', 100, 0)
	spawn(5)
		if(lethal_mode)
			real_body.lethal_rifle.Fire(T, real_body)
		else
			real_body.nonlethal_rifle.Fire(T, real_body)