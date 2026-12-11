/obj/item/gun/projectile/bolt_action
	name = "M3 Mosin bolt-action rifle"
	desc = "An Arisaka Arms M3 Mosin. A faithful reproduction of a historical bolt-action rifle with an internal magazine, chambered in 7.62mm SSA. A popular choice for big game hunting."
	russian_desc = "Арисака Армс М3 \"Мосин\". Точная репродукция исторических образцов магазинных винтовок с продольно-скользящим затвором под патрон 7.62мм SSA. Популярна среди охотников на крупную дичь."
	icon = 'icons/obj/guns/bolt_action.dmi'
	icon_state = ICON_STATE_WORLD
	w_class = ITEM_SIZE_HUGE
	force = 5
	slot_flags = SLOT_BACK
	origin_tech = @'{"combat":4,"materials":2}'
	caliber = CALIBER_RIFLE_HEAVY
	handle_casings = HOLD_CASINGS
	load_method = SINGLE_CASING
	max_shells = 5
	ammo_type = /obj/item/ammo_casing/shell
	one_hand_penalty = 2
	load_sound = 'sound/weapons/guns/interaction/rifle_load.ogg'
	fire_delay = 8
	var/bolt_open = FALSE
	weight = 3.53

/obj/item/gun/projectile/bolt_action/on_update_icon()
	..()
	if(bolt_open)
		icon_state = "[get_world_inventory_state()]-open"
	else
		icon_state = get_world_inventory_state()

/obj/item/gun/projectile/bolt_action/handle_post_fire(mob/user, atom/target, var/pointblank=0, var/reflex=0)
	..()
	if(user && user.skill_check(SKILL_WEAPONS, SKILL_PROF))
		to_chat(user, "<span class='notice'>You work the bolt open with a reflexive motion, ejecting [chambered]!</span>")
		unload_shell()

/obj/item/gun/projectile/bolt_action/proc/unload_shell()
	if(chambered)
		if(!bolt_open)
			playsound(src.loc, 'sound/weapons/guns/interaction/rifle_boltback.ogg', 50, 1)
			bolt_open = TRUE
		chambered.dropInto(src.loc)
		loaded -= chambered
		chambered = null

/obj/item/gun/projectile/bolt_action/attack_self(mob/user)
	bolt_open = !bolt_open
	if(bolt_open)
		if(chambered)
			to_chat(user, "<span class='notice'>You work the bolt open, ejecting [chambered]!</span>")
			unload_shell()
		else
			to_chat(user, "<span class='notice'>You work the bolt open.</span>")
	else
		to_chat(user, "<span class='notice'>You work the bolt closed.</span>")
		playsound(src.loc, 'sound/weapons/guns/interaction/rifle_boltforward.ogg', 50, 1)
		bolt_open = FALSE
	add_fingerprint(user)
	update_icon()

/obj/item/gun/projectile/bolt_action/special_check(mob/user)
	if(bolt_open)
		to_chat(user, "<span class='warning'>You can't fire [src] while the bolt is open!</span>")
		return 0
	return ..()

/obj/item/gun/projectile/bolt_action/load_ammo(var/obj/item/A, mob/user)
	if(!bolt_open)
		return
	..()

/obj/item/gun/projectile/bolt_action/unload_ammo(mob/user, var/allow_dump=1)
	if(!bolt_open)
		return
	..()

/obj/item/gun/projectile/bolt_action/empty
	starts_loaded = FALSE

/obj/item/gun/projectile/bolt_action/lever_action
	name = "M13 Armstrong rifle"
	desc = "An Arisaka Arms M13 Armstrong repeating rifle. A reproduction of a historical design chambered in 11x33mmRB Magnum, notably popular among collectors and hunters."
	russian_desc = "Арисака Армс М13 \"Армстронг\". Репродукция исторической модели оружия под патрон 11x33ммRB Магнум, нашедшая заметную популярность среди коллекционеров и охотников."
	icon = 'icons/obj/guns/lever_action.dmi'
	icon_state = ICON_STATE_WORLD
	w_class = ITEM_SIZE_HUGE
	force = 5
	slot_flags = SLOT_BACK
	origin_tech = @'{"combat":4,"materials":2}'
	caliber = CALIBER_PISTOL_MAGNUM
	handle_casings = HOLD_CASINGS
	load_method = SINGLE_CASING
	max_shells = 8
	ammo_type = /obj/item/ammo_casing/heavy_pistol
	one_hand_penalty = 2
	load_sound = 'sound/weapons/guns/interaction/rifle_load.ogg'
	fire_delay = 8
	weight = 4.06

/obj/item/gun/projectile/bolt_action/lever_action/empty
	starts_loaded = FALSE