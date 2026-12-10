/obj/item/ammo_magazine/speedloader
	name = ".45 Magnum speedloader"
	icon = 'icons/obj/ammo/speedloader.dmi'
	icon_state = ICON_STATE_WORLD
	caliber = CALIBER_PISTOL_MAGNUM
	labels = list("FMJ")
	ammo_type = /obj/item/ammo_casing/heavy_pistol
	material = /decl/material/solid/metal/steel
	max_ammo = 6
	var/static/list/bullet_offsets = list(
		list("x" = 0, "y" = 0),
		list("x" = -2, "y" = -3),
		list("x" = -2, "y" = -7),
		list("x" = 0, "y" = -10),
		list("x" = 2, "y" = -7),
		list("x" = 2, "y" = -3)
	)

/obj/item/ammo_magazine/speedloader/on_update_icon()
	. = ..()
	if(!length(stored_ammo))
		return
	switch(icon_state)
		if("world")
			var/ammo_state = "world-some"
			if(length(stored_ammo) == 1)
				ammo_state = "world-one"
			else if(length(stored_ammo) == max_ammo)
				ammo_state = "world-full"
			var/obj/item/ammo_casing/A = stored_ammo[1]
			add_overlay(overlay_image(icon, ammo_state, A.color, RESET_COLOR))
			add_overlay(overlay_image(icon, "[ammo_state]-bullets", A.bullet_color, flags = RESET_COLOR))
			if(A.marking_color)
				add_overlay(overlay_image(icon, "[ammo_state]-markings", A.marking_color, RESET_COLOR))
		if("inventory")
			for(var/i = 1 to length(stored_ammo))
				var/obj/item/ammo_casing/A = stored_ammo[i]
				var/image/I = overlay_image(icon, "casing", A.color, RESET_COLOR)
				if(A.marking_color)
					I.overlays += overlay_image(icon, "marking", A.marking_color, RESET_COLOR)
				if(A.BB)
					I.overlays += overlay_image(icon, "bullet", A.bullet_color, RESET_COLOR)
				I.pixel_x = bullet_offsets[i]["x"]
				I.pixel_y = bullet_offsets[i]["y"]
				add_overlay(I)

/obj/item/ammo_magazine/speedloader/jhp
	labels = list("JHP")
	ammo_type = /obj/item/ammo_casing/heavy_pistol/jhp

/obj/item/ammo_magazine/speedloader/medium_pistol
	name = ".40 Auto speedloader"
	caliber = CALIBER_PISTOL
	labels = list("FMJ")
	ammo_type = /obj/item/ammo_casing/medium_pistol
	max_ammo = 5

/obj/item/ammo_magazine/speedloader/medium_pistol/fhp
	labels = list("FHP")
	ammo_type = /obj/item/ammo_casing/medium_pistol/fhp

/obj/item/ammo_magazine/speedloader/medium_pistol/ap
	labels = list("AP")
	ammo_type = /obj/item/ammo_casing/medium_pistol/ap

/obj/item/ammo_magazine/speedloader/medium_pistol/srec
	labels = list("SREC")
	ammo_type = /obj/item/ammo_casing/medium_pistol/srec

/obj/item/ammo_magazine/shotholder
	name = "shotgun slug holder"
	desc = "A convenient pouch that holds 12 gauge shells."
	icon_state = "shotholder"
	caliber = CALIBER_SHOTGUN
	ammo_type = /obj/item/ammo_casing/shotgun
	material = /decl/material/solid/metal/steel
	max_ammo = 4
	multiple_sprites = 1
	var/marking_color

/obj/item/ammo_magazine/shotholder/on_update_icon()
	..()
	overlays.Cut()
	if(marking_color)
		var/image/I = image(icon, "shotholder-marking")
		I.color = marking_color
		overlays += I

/obj/item/ammo_magazine/shotholder/attack_hand(mob/user)
	if((user.a_intent == I_HURT) && (stored_ammo.len))
		var/obj/item/ammo_casing/C = stored_ammo[stored_ammo.len]
		stored_ammo-=C
		user.put_in_hands(C)
		user.visible_message("\The [user] removes \a [C] from [src].", "<span class='notice'>You remove \a [C] from [src].</span>")
		update_icon()
	else
		..()

/obj/item/ammo_magazine/shotholder/shell
	name = "shotgun shell holder"
	ammo_type = /obj/item/ammo_casing/shotgun/pellet
	marking_color = COLOR_RED_GRAY

/obj/item/ammo_magazine/shotholder/beanbag
	name = "beanbag shell holder"
	ammo_type = /obj/item/ammo_casing/shotgun/beanbag
	material = /decl/material/solid/metal/steel
	marking_color = COLOR_PAKISTAN_GREEN

/obj/item/ammo_magazine/shotholder/incendiary
	name = "dragon breath shell holder"
	ammo_type = /obj/item/ammo_casing/shotgun/dragon_breath
	material = /decl/material/solid/metal/steel
	marking_color = COLOR_ORANGE

/obj/item/ammo_magazine/shotholder/riot
	name = "riot control shell holder"
	ammo_type = /obj/item/ammo_casing/shotgun/riot
	material = /decl/material/solid/metal/steel
	marking_color = COLOR_RED_LIGHT

/obj/item/ammo_magazine/shotholder/flash
	name = "illumination shell holder"
	ammo_type = /obj/item/ammo_casing/shotgun/flash
	material = /decl/material/solid/metal/steel
	matter = list(/decl/material/solid/fiberglass = MATTER_AMOUNT_REINFORCEMENT)
	marking_color = COLOR_PALE_YELLOW

/obj/item/ammo_magazine/shotholder/stun
	name = "stun shell holder"
	ammo_type = /obj/item/ammo_casing/shotgun/stunshell
	material = /decl/material/solid/metal/steel
	matter = list(/decl/material/solid/fiberglass = MATTER_AMOUNT_REINFORCEMENT)
	marking_color = COLOR_MUZZLE_FLASH

/obj/item/ammo_magazine/shotholder/empty
	name = "shotgun ammunition holder"
	material = /decl/material/solid/metal/steel
	initial_ammo = 0

//6g heavy shotgun ammo
/obj/item/ammo_magazine/shotholder/large_shotgun
	name = "heavy shotgun slug shell holder"
	desc = "A convenient pouch that holds 6 gauge shells."
	icon_state = "shotholder"
	caliber = CALIBER_SHOTGUN6
	ammo_type = /obj/item/ammo_casing/large_shotgun
	material = /decl/material/solid/metal/steel

/obj/item/ammo_magazine/shotholder/large_shotgun/shell
	name = "heavy shotgun shell holder"
	ammo_type = /obj/item/ammo_casing/large_shotgun/pellet

/obj/item/ammo_magazine/shotholder/large_shotgun/blank
	name = "heavy shotgun blank shell holder"
	ammo_type = /obj/item/ammo_casing/large_shotgun/blank

/obj/item/ammo_magazine/shotholder/large_shotgun/practice
	name = "heavy shotgun practice shell holder"
	ammo_type = /obj/item/ammo_casing/large_shotgun/practice

/obj/item/ammo_magazine/shotholder/large_shotgun/beanbag
	name = "heavy shotgun beanbag shell holder"
	ammo_type = /obj/item/ammo_casing/large_shotgun/beanbag

//lever-action rifle and revolver ammo belt; should be replaced with loose ammo stacks
/obj/item/ammo_magazine/shotholder/heavy_pistol
	name = "magnum ammo belt"
	desc = "A convenient small belt for holding magnum pistol ammo."
	icon_state = "shotholder_big"
	caliber = CALIBER_PISTOL_MAGNUM
	ammo_type = /obj/item/ammo_casing/heavy_pistol
	max_ammo = 10
	multiple_sprites = 1

/obj/item/ammo_magazine/shotholder/heavy_pistol/jhp
	name = "magnum JHP ammo belt"
	ammo_type = /obj/item/ammo_casing/heavy_pistol/jhp

//bolt-action rifle ammo belt
/obj/item/ammo_magazine/shotholder/heavy_rifle
	name = "heavy rifle ammo belt"
	desc = "A convenient small belt for holding rifle ammo."
	icon_state = "shotholder_big"
	caliber = CALIBER_RIFLE_HEAVY
	ammo_type = /obj/item/ammo_casing/heavy_rifle
	max_ammo = 10

/obj/item/ammo_magazine/shotholder/heavy_rifle/hp
	name = "heavy rifle HP ammo belt"
	ammo_type = /obj/item/ammo_casing/heavy_rifle/hp

/obj/item/ammo_magazine/smg
	name = ".23 Plinker top-mounted magazine"
	icon_state = "smg_top"
	mag_type = MAGAZINE
	ammo_type = /obj/item/ammo_casing/plinker_pistol
	material = /decl/material/solid/metal/steel
	caliber = CALIBER_PISTOL_SMALL
	max_ammo = 20
	multiple_sprites = 1

/obj/item/ammo_magazine/smg/empty
	initial_ammo = 0

/obj/item/ammo_magazine/smg/rubber
	labels = list("rubber")
	ammo_type = /obj/item/ammo_casing/plinker_pistol/rubber

/obj/item/ammo_magazine/smg/practice
	labels = list("practice")
	ammo_type = /obj/item/ammo_casing/plinker_pistol/practice

/obj/item/ammo_magazine/smg/light_pistol
	name = ".35 Borschevik SMG magazine"
	icon_state = "machine_pistol"
	caliber = CALIBER_PISTOL_SMG
	labels = list("AP")
	ammo_type = /obj/item/ammo_casing/light_pistol
	max_ammo = 32

/obj/item/ammo_magazine/smg/light_pistol/fhp
	labels = list("FHP")
	ammo_type = /obj/item/ammo_casing/light_pistol/fhp

/obj/item/ammo_magazine/smg/light_pistol/robot
	name = ".35 Borschevik SMG box"
	max_ammo = 180

/obj/item/ammo_magazine/smg/medium_pistol
	name = ".40 Auto box magazine"
	icon_state = "smg"
	caliber = CALIBER_PISTOL
	labels = list("FMJ")
	ammo_type = /obj/item/ammo_casing/medium_pistol
	max_ammo = 30

/obj/item/ammo_magazine/smg/medium_pistol/ap
	labels = list("AP")
	ammo_type = /obj/item/ammo_casing/medium_pistol/ap

/obj/item/ammo_magazine/smg/medium_pistol/fhp
	labels = list("FHP")
	ammo_type = /obj/item/ammo_casing/medium_pistol/fhp

/obj/item/ammo_magazine/smg/medium_pistol/rubber
	labels = list("rubber")
	ammo_type = /obj/item/ammo_casing/medium_pistol/rubber

/obj/item/ammo_magazine/smg/medium_pistol/practice
	labels = list("practice")
	ammo_type = /obj/item/ammo_casing/medium_pistol/practice

/obj/item/ammo_magazine/medium_pistol
	name = ".40 Auto pistol magazine"
	icon_state = "pistolds"
	origin_tech = @'{"combat":2}'
	mag_type = MAGAZINE
	caliber = CALIBER_PISTOL
	labels = list("FMJ")
	material = /decl/material/solid/metal/steel
	ammo_type = /obj/item/ammo_casing/medium_pistol
	max_ammo = 16
	multiple_sprites = 1

/obj/item/ammo_magazine/medium_pistol/ap
	labels = list("AP")
	ammo_type = /obj/item/ammo_casing/medium_pistol/ap

/obj/item/ammo_magazine/medium_pistol/fhp
	labels = list("FHP")
	ammo_type = /obj/item/ammo_casing/medium_pistol/fhp

/obj/item/ammo_magazine/medium_pistol/srec
	labels = list("SREC")
	ammo_type = /obj/item/ammo_casing/medium_pistol/srec

/obj/item/ammo_magazine/medium_pistol/oneround
	initial_ammo = 1

/obj/item/ammo_magazine/medium_pistol/empty
	initial_ammo = 0

/obj/item/ammo_magazine/medium_pistol/rubber
	labels = list("rubber")
	ammo_type = /obj/item/ammo_casing/medium_pistol/rubber

/obj/item/ammo_magazine/plinker_pistol
	name = ".23 Plinker pistol magazine"
	icon_state = "holdout"
	material = /decl/material/solid/metal/steel
	mag_type = MAGAZINE
	caliber = CALIBER_PISTOL_SMALL
	labels = list("FMJ")
	ammo_type = /obj/item/ammo_casing/plinker_pistol
	max_ammo = 12
	multiple_sprites = 1

/obj/item/ammo_magazine/plinker_pistol/rubber
	labels = list("rubber")
	ammo_type = /obj/item/ammo_casing/plinker_pistol/rubber

/obj/item/ammo_magazine/plinker_pistol/practice
	labels = list("practice")
	ammo_type = /obj/item/ammo_casing/plinker_pistol/practice

/obj/item/ammo_magazine/plinker_pistol/empty
	initial_ammo = 0

/obj/item/ammo_magazine/heavy_pistol
	name = ".45 Magnum pistol magazine"
	icon_state = "magnum"
	mag_type = MAGAZINE
	caliber = CALIBER_PISTOL_MAGNUM
	labels = list("FMJ")
	material = /decl/material/solid/metal/steel
	ammo_type = /obj/item/ammo_casing/heavy_pistol
	max_ammo = 9
	multiple_sprites = 1

/obj/item/ammo_magazine/heavy_pistol/jhp
	labels = list("JHP")
	ammo_type = /obj/item/ammo_casing/heavy_pistol/jhp

/obj/item/ammo_magazine/heavy_pistol/empty
	initial_ammo = 0

/obj/item/ammo_magazine/box/plinker_pistol
	name = "ammunition box (pistol, small)"
	icon_state = "smallpistol"
	origin_tech = @'{"combat":2}'
	material = /decl/material/solid/metal/steel
	caliber = CALIBER_PISTOL_SMALL
	ammo_type = /obj/item/ammo_casing/plinker_pistol
	max_ammo = 30

/obj/item/ammo_magazine/box/medium_pistol
	name = "ammunition box (pistol)"
	icon_state = "smallpistol"
	origin_tech = @'{"combat":2}'
	caliber = CALIBER_PISTOL
	material = /decl/material/solid/metal/steel
	ammo_type = /obj/item/ammo_casing/pistol
	max_ammo = 30

/obj/item/ammo_magazine/box/medium_pistol/empty
	initial_ammo = 0

/obj/item/ammo_magazine/rifle //LEGACY, DO NOT USE
	name = "assault rifle magazine"
	icon_state = "bullup"
	origin_tech = @'{"combat":2}'
	mag_type = MAGAZINE
	caliber = CALIBER_RIFLE
	material = /decl/material/solid/metal/steel
	ammo_type = /obj/item/ammo_casing/rifle
	max_ammo = 30
	multiple_sprites = 1

/obj/item/ammo_magazine/rifle/empty
	initial_ammo = 0

/obj/item/ammo_magazine/rifle/practice
	labels = list("practice")
	ammo_type = /obj/item/ammo_casing/rifle/practice

/obj/item/ammo_magazine/medium_rifle
	name = ".223 SSA rifle magazine"
	mag_type = MAGAZINE
	caliber = CALIBER_RIFLE
	labels = list("FMJ")
	ammo_type = /obj/item/ammo_casing/medium_rifle
	max_ammo = 25
	icon_state = "caseless"
	mag_type = MAGAZINE
	multiple_sprites = 1

/obj/item/ammo_magazine/medium_rifle/ap
	labels = list("AP")
	ammo_type = /obj/item/ammo_casing/medium_rifle/ap
/obj/item/ammo_magazine/medium_rifle/hp
	labels = list("HP")
	ammo_type = /obj/item/ammo_casing/medium_rifle/hp

/obj/item/ammo_magazine/snapdragon
	name = "snapdragon rifle magazine"
	caliber = CALIBER_RIFLE_SNAPDRAGON
	ammo_type = /obj/item/ammo_casing/caseless/snapdragon
	max_ammo = 30
	icon_state = "bullup"
	mag_type = MAGAZINE

/obj/item/ammo_magazine/snapdragon/robot
	max_ammo = 180

/obj/item/ammo_magazine/heavy_sniper
	name = ".416 sniper magazine"
	desc = "A heavy box with some heavy ammo, intended for sniper rifles. This one is marked as Full Metal Jacket."
	caliber = CALIBER_ANTI_MATERIEL
	labels = list("FMJ")
	ammo_type = /obj/item/ammo_casing/shell
	max_ammo = 5
	icon_state = "bullup"
	mag_type = MAGAZINE
	multiple_sprites = 1
/obj/item/ammo_magazine/heavy_sniper/ap
	labels = list("AP")
	desc = "A heavy box with some heavy ammo, intended for sniper rifles. This one is marked as Armor Piercing."
	ammo_type = /obj/item/ammo_casing/shell/ap
/obj/item/ammo_magazine/heavy_sniper/tracer
	labels = list("FMJ-T")
	desc = "A heavy box with some heavy ammo, intended for sniper rifles. This one is marked as Full Metal Jacket Tracer."
	ammo_type = /obj/item/ammo_casing/shell/tracer
/obj/item/ammo_magazine/heavy_sniper/tracer/heavy
	labels = list("IAI-T")
	desc = "A heavy box with some heavy ammo, intended for sniper rifles. This one is marked as Immediate Action Incendiary Tracer."
	ammo_type = /obj/item/ammo_casing/shell/tracer/heavy
/obj/item/ammo_magazine/heavy_sniper/tracer/explosive
	labels = list("HE-T")
	desc = "A heavy box with some heavy ammo, intended for sniper rifles. This one is marked as High Explosive Tracer."
	ammo_type = /obj/item/ammo_casing/shell/tracer/explosive
/obj/item/ammo_magazine/heavy_sniper/ratshot
	labels = list("ratshot")
	desc = "A heavy box with some heavy ammo, intended for sniper rifles. This one is marked as Rat Shot."
	ammo_type = /obj/item/ammo_casing/shell/ratshot

/obj/item/ammo_magazine/caps
	name = "speed loader"
	desc = "A cheap plastic speed loader for some kind of revolver."
	icon_state = "T38"
	caliber = CALIBER_CAPS
	ammo_type = /obj/item/ammo_casing/cap
	material = /decl/material/solid/metal/steel
	max_ammo = 7
	multiple_sprites = 1

/obj/item/ammo_magazine/speedloader/laser_revolver
	caliber = CALIBER_PISTOL_LASBULB
	ammo_type = /obj/item/ammo_casing/lasbulb

/obj/item/ammo_magazine/railgunfletchette
	name = "3x20 heatshielded magazine"
	icon_state = "railgun"
	caliber = "3x20"
	ammo_type = /obj/item/ammo_casing/magneticfletchette
	max_ammo = 120
	mag_type = MAGAZINE