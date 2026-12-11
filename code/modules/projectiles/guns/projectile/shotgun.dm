/obj/item/gun/projectile/shotgun/pump
	name = "M39 Woodsman shotgun"
	desc = "An Arisaka Arms M39 Woodsman. A pump-action shotgun chambered in 12 gauge. Remains popular in civilian use for hunting, sporting and home defense despite the ancient construction."
	russian_desc = "Арисака Армс М39 \"Вудсман\". Помповое ружьё под патроны 12-го калибра. Несмотря на старый формат конструкции, остаётся популярным оружием для охоты, обороны и спортивной стрельбы."
	icon = 'icons/obj/guns/shotgun/pump.dmi'
	icon_state = ICON_STATE_WORLD
	max_shells = 6
	w_class = ITEM_SIZE_HUGE
	force = 10
	obj_flags =  OBJ_FLAG_CONDUCTIBLE
	slot_flags = SLOT_BACK
	caliber = CALIBER_SHOTGUN
	origin_tech = @'{"combat":4,"materials":2}'
	load_method = SINGLE_CASING
	ammo_type = /obj/item/ammo_casing/shotgun/riot
	handle_casings = HOLD_CASINGS
	one_hand_penalty = 8
	bulk = 6
	var/recentpump = 0 // to prevent spammage
	load_sound = 'sound/weapons/guns/interaction/shotgun_instert.ogg'
	muzzle_flash_intensity = 2
	screen_shake = 10
	weight = 3.32

/obj/item/gun/projectile/shotgun/update_base_icon()
	if(length(loaded))
		icon_state = get_world_inventory_state()
	else
		icon_state = "[get_world_inventory_state()]-empty"

/obj/item/gun/projectile/shotgun/pump/consume_next_projectile()
	if(chambered)
		return chambered.BB
	return null

/obj/item/gun/projectile/shotgun/pump/attack_self(mob/user)
	if(world.time >= recentpump + 10)
		pump(user)
		recentpump = world.time

/obj/item/gun/projectile/shotgun/pump/proc/pump(mob/M)
	playsound(M, 'sound/weapons/shotgunpump.ogg', 60, 1)

	if(chambered)//We have a shell in the chamber
		chambered.dropInto(loc)//Eject casing
		if(LAZYLEN(chambered.fall_sounds))
			playsound(loc, pick(chambered.fall_sounds), 50, 1)
		chambered = null

	if(loaded.len)
		var/obj/item/ammo_casing/AC = loaded[1] //load next casing.
		loaded -= AC //Remove casing from loaded list.
		chambered = AC

	update_icon()

/obj/item/gun/projectile/shotgun/pump/empty
	starts_loaded = FALSE

/obj/item/gun/projectile/shotgun/doublebarrel
	name = "M40 Caravaneer DB shotgun"
	desc = "An Arisaka Arms M40 Caravaneer. A side-by-side double-barrel break-action shotgun chambered in 12 gauge. One of the simplest firearms on the civilian market - and also one of the cheapest."
	russian_desc = "Арисака Армс М40 \"Караванщик\". Двуствольное переломное ружьё-горизонталка под патроны 12-го калибра. Один из простейших и самых дешёвых экземпляров гражданского оружия на рынке."
	icon = 'icons/obj/guns/shotgun/doublebarrel.dmi'
	//SPEEDLOADER because rapid unloading.
	//In principle someone could make a speedloader for it, so it makes sense.
	load_method = SINGLE_CASING|SPEEDLOADER
	handle_casings = CYCLE_CASINGS
	max_shells = 2
	w_class = ITEM_SIZE_HUGE
	force = 10
	obj_flags =  OBJ_FLAG_CONDUCTIBLE
	slot_flags = SLOT_BACK
	caliber = CALIBER_SHOTGUN
	origin_tech = @'{"combat":3,"materials":1}'
	ammo_type = /obj/item/ammo_casing/shotgun/beanbag
	one_hand_penalty = 2

	burst_delay = 0
	firemodes = list(
		list(mode_name="fire one barrel at a time", burst=1),
		list(mode_name="fire both barrels at once", burst=2),
		)

/obj/item/gun/projectile/shotgun/doublebarrel/unload_ammo(user, allow_dump)
	..(user, allow_dump=1)

//this is largely hacky and bad :(	-Pete
/obj/item/gun/projectile/shotgun/doublebarrel/attackby(var/obj/item/A, mob/user)
	if(w_class > ITEM_SIZE_NORMAL && A.get_tool_quality(TOOL_SAW) > 0)
		if(istype(A, /obj/item/gun/energy/plasmacutter))
			var/obj/item/gun/energy/plasmacutter/cutter = A
			if(!cutter.slice(user))
				return ..()
		to_chat(user, "<span class='notice'>You begin to shorten the barrel of \the [src].</span>")
		if(loaded.len)
			for(var/i in 1 to max_shells)
				Fire(user, user)	//will this work? //it will. we call it twice, for twice the FUN
			user.visible_message("<span class='danger'>The shotgun goes off!</span>", "<span class='danger'>The shotgun goes off in your face!</span>")
			return
		if(do_after(user, 30, src))	//SHIT IS STEALTHY EYYYYY
			user.unEquip(src)
			var/obj/item/gun/projectile/shotgun/doublebarrel/sawn/empty/buddy = new(loc)
			transfer_fingerprints_to(buddy)
			qdel(src)
			to_chat(user, "<span class='warning'>You shorten the barrel of \the [src]!</span>")
	else
		..()

/obj/item/gun/projectile/shotgun/doublebarrel/empty
	starts_loaded = FALSE

/obj/item/gun/projectile/shotgun/doublebarrel/sawn
	name = "M40 sawn-off DB shotgun"
	desc = "An Arisaka Arms M40 Caravaneer. A side-by-side double-barrel break-action shotgun chambered in 12 gauge; this one has had its buttstock and barrel sawn off. Can't be legal."
	russian_desc = "Арисака Армс М40 \"Караванщик\". Двуствольное переломное ружьё-горизонталка под патроны 12-го калибра; у этого экземпляра спилены приклад и ствол. Вряд ли это законно."
	icon = 'icons/obj/guns/shotgun/sawnoff.dmi'
	slot_flags = SLOT_LOWER_BODY|SLOT_HOLSTER
	ammo_type = /obj/item/ammo_casing/shotgun/pellet
	w_class = ITEM_SIZE_NORMAL
	force = 5
	one_hand_penalty = 4
	bulk = 2
	weight = 1.82

/obj/item/gun/projectile/shotgun/doublebarrel/sawn/empty
	starts_loaded = FALSE

/obj/item/gun/projectile/shotgun/pump/heavy
	name = "M223 heavy shotgun"
	desc = "An Arisaka Arms M223. A heavy pump shotgun chambered in 6 gauge. Made to stop the heaviest of living creatures head-on - and even just the weight of it is terrifying."
	russian_desc = "Арисака Армс М223. Тяжёлое помповое ружьё под патроны 6-го калибра. Сделан, чтобы останавливать самых крупных живых существ - даже вес самого оружия устрашает."
	icon = 'icons/obj/guns/shotgun/heavypump.dmi'
	icon_state = ICON_STATE_WORLD
	max_shells = 6
	w_class = ITEM_SIZE_HUGE
	force = 10
	obj_flags =  OBJ_FLAG_CONDUCTIBLE
	slot_flags = SLOT_BACK
	caliber = CALIBER_SHOTGUN6
	origin_tech = @'{"combat":4,"materials":2}'
	load_method = SINGLE_CASING
	ammo_type = /obj/item/ammo_casing/shotgun/riot
	handle_casings = HOLD_CASINGS
	one_hand_penalty = 10
	bulk = 6
	muzzle_flash_intensity = 3
	screen_shake = 14
	weight = 3.98

/obj/item/gun/projectile/shotgun/pump/heavy/empty
	starts_loaded = FALSE

/obj/item/gun/projectile/shotgun/pump/semiauto
	name = "RAMMER service shotgun"
	desc = "A BlasTech RAMMER. A semi-automatic tube-fed shotgun chambered in 12 gauge. Sees widespread use with law enforcement all over Sirius. For use with non-lethal payloads, however, pump-action mode is required to ensure proper cycling."
	russian_desc = "Бластэк RAMMER. Самозарядное ружьё с трубчатым магазином под патроны 12-го калибра. Широко распространён в качестве полицейского оружия по всему Сириусу. Для использования с нелетальными боеприпасами необходим помповый режим."
	icon = 'icons/obj/guns/shotgun/rammer.dmi'
	max_shells = 8
	w_class = ITEM_SIZE_HUGE
	force = 10
	obj_flags =  OBJ_FLAG_CONDUCTIBLE
	slot_flags = SLOT_BACK
	origin_tech = @'{"combat":6,"materials":3}'
	fire_delay = 5
	ammo_type = /obj/item/ammo_casing/shotgun/pellet
	handle_casings = EJECT_CASINGS
	one_hand_penalty = 8
	bulk = 6
	weight = 3.81
	var/semiauto = TRUE
	var/low_power_casings = list(/obj/item/ammo_casing/shotgun/beanbag, /obj/item/ammo_casing/shotgun/blank, /obj/item/ammo_casing/shotgun/stunshell, /obj/item/ammo_casing/shotgun/flash)

/obj/item/gun/projectile/shotgun/pump/semiauto/Initialize()
	..()
	verbs += /obj/item/gun/projectile/shotgun/pump/semiauto/proc/cycling_mode

/obj/item/gun/projectile/shotgun/pump/semiauto/proc/cycling_mode()
	set category = "Object"
	set name = "Switch Cycling Mode"
	set popup_menu = 1

	toggle_mode(usr)

/obj/item/gun/projectile/shotgun/pump/semiauto/proc/toggle_mode(mob/user)
	if(!semiauto)
		handle_casings = EJECT_CASINGS
		to_chat(user, SPAN_NOTICE("You press the action toggle button on [src], switching it to semi-automatic."))
	else
		handle_casings = HOLD_CASINGS
		to_chat(user, SPAN_NOTICE("You press the action toggle button on [src], switching it to pump-action."))
	playsound(src.loc, 'sound/weapons/flipblade.ogg', 50, 1)
	semiauto = !semiauto
	update_icon()

/obj/item/gun/projectile/shotgun/pump/semiauto/handle_post_fire(mob/user)
	if(semiauto && is_type_in_list(chambered, low_power_casings))
		to_chat(user, SPAN_WARNING("\The [src] fails to extract the casing! Pump it manually!"))
		handle_casings = HOLD_CASINGS
		semiauto = !semiauto

	..()
	if(semiauto)
		if(length(loaded))
			var/obj/item/ammo_casing/AC = loaded[1]
			loaded -= AC
			chambered = AC

/obj/item/gun/projectile/shotgun/pump/semiauto/empty
	starts_loaded = FALSE