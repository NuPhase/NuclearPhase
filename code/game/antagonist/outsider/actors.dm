/decl/special_role/actor
	name = "Actor"
	name_plural = "Actors"
	welcome_text = "You've been hired to entertain people through the power of television!"
	landmark_id = "ActorSpawn"
	id_type = /obj/item/card/id/syndicate

	flags = ANTAG_OVERRIDE_JOB | ANTAG_OVERRIDE_MOB | ANTAG_SET_APPEARANCE | ANTAG_CHOOSE_NAME | ANTAG_RANDOM_EXCEPTED

	hard_cap = 7
	hard_cap_round = 10
	initial_spawn_req = 1
	initial_spawn_target = 1
	show_objectives_on_creation = 0 //actors are not antagonists and do not need the antagonist greet text
	required_language = /decl/language/human/common
	default_outfit = /decl/hierarchy/outfit/actor
	id_title = "Actor"

/decl/hierarchy/outfit/actor
	name =    "Special Role - Actor"
	uniform = /obj/item/clothing/under/chameleon
	shoes =   /obj/item/clothing/shoes/chameleon
	l_ear =   /obj/item/radio/headset/entertainment

/decl/special_role/actor/greet(var/datum/mind/player)
	if(!..())
		return

	player.current.show_message("You work for [global.using_map.company_name], tasked with the production and broadcasting of entertainment to all of its assets.")
	player.current.show_message("Entertain the crew! Try not to disrupt them from their work too much and remind them how great [global.using_map.company_name] is!")