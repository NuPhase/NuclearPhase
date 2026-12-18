/obj/structure/closet/secure_closet/guncabinet
	name = "SMG cabinet"
	req_access = list(access_armory)
	icon = 'icons/obj/storage/guncabinet.dmi'
	closet_appearance = null

/obj/structure/closet/secure_closet/guncabinet/Initialize()
	. = ..()
	update_icon()

/obj/structure/closet/secure_closet/guncabinet/LateInitialize(mapload, ...)
	. = ..()
	update_icon()

/obj/structure/closet/secure_closet/guncabinet/toggle()
	..()
	update_icon()

/obj/structure/closet/secure_closet/guncabinet/open() //There are plenty of things that can open it that don't use toggle
	..()
	update_icon()

// TODO rewrite to use parent call and proper closet icon stuff.
/obj/structure/closet/secure_closet/guncabinet/on_update_icon()
	cut_overlays()
	if(opened)
		add_overlay("door_open")
	else
		var/lazors = 0
		var/shottas = 0
		for (var/obj/item/gun/G in contents)
			if (istype(G, /obj/item/gun/energy))
				lazors++
			if (istype(G, /obj/item/gun/projectile/))
				shottas++
		for (var/i = 0 to 2)
			if(lazors || shottas) // only make icons if we have one of the two types.
				var/image/gun = image(icon(src.icon))
				if (lazors > shottas)
					lazors--
					gun.icon_state = "laser"
				else if (shottas)
					shottas--
					gun.icon_state = "projectile"
				gun.pixel_x = i*4
				overlays += gun

		add_overlay("door")

		if(welded)
			add_overlay("welded")

		if(!broken)
			if(locked)
				add_overlay("locked")
			else
				add_overlay("open")

/obj/structure/closet/secure_closet/guncabinet/WillContain()
	return list(
		/obj/item/storage/guncase/blue/smg,
		/obj/item/storage/guncase/blue/smg,
		/obj/item/storage/guncase/blue/smg,
		/obj/item/storage/box/ammo/smg,
		/obj/item/storage/box/ammo/smg,
		/obj/item/storage/box/ammo/smg_ap,
		/obj/item/storage/box/ammo/smg_fhp
	)

/obj/structure/closet/secure_closet/guncabinet/shotgun
	name = "shotgun cabinet"

/obj/structure/closet/secure_closet/guncabinet/shotgun/WillContain()
	return list(
		/obj/item/gun/projectile/shotgun/pump/semiauto/empty,
		/obj/item/gun/projectile/shotgun/pump/semiauto/empty,
		/obj/item/gun/projectile/shotgun/pump/empty,
		/obj/item/storage/box/ammo/shotgunammo,
		/obj/item/storage/box/ammo/shotgunshells,
		/obj/item/storage/box/ammo/shotgunshells,
		/obj/item/storage/box/ammo/beanbags
	)

/obj/structure/closet/secure_closet/guncabinet/rifle
	name = "rifle cabinet"

/obj/structure/closet/secure_closet/guncabinet/rifle/WillContain()
	return list(
		/obj/item/storage/guncase/blue/assault_rifle,
		/obj/item/storage/guncase/blue/assault_rifle,
		/obj/item/storage/guncase/blue/assault_rifle,
		/obj/item/storage/box/ammo/rifle_fmj,
		/obj/item/storage/box/ammo/rifle_fmj,
		/obj/item/storage/box/ammo/rifle_ap,
		/obj/item/storage/box/ammo/rifle_hp
	)


/obj/structure/closet/secure_closet/guncabinet/nonlethals
	name = "police equipment cabinet"

/obj/structure/closet/secure_closet/guncabinet/nonlethals/WillContain()
	return list(
		/obj/item/storage/guncase/blue/taser,
		/obj/item/storage/guncase/blue/taser,
		/obj/item/storage/guncase/blue/taser,
		/obj/item/storage/guncase/blue/taser,
		/obj/item/storage/box/ammo/taser,
		/obj/item/storage/box/ammo/taser,
		/obj/item/storage/box/ammo/taser,
		/obj/item/baton/loaded,
		/obj/item/baton/loaded,
		/obj/item/baton/loaded,
		/obj/item/baton/loaded
	)

/obj/structure/closet/secure_closet/guncabinet/armor
	name = "armor cabinet"

/obj/structure/closet/secure_closet/guncabinet/armor/WillContain()
	return list(
		/obj/item/clothing/suit/armor/pcarrier/security,
		/obj/item/clothing/suit/armor/pcarrier/security,
		/obj/item/clothing/suit/armor/pcarrier/security,
		/obj/item/clothing/suit/armor/pcarrier/security,
		/obj/item/clothing/suit/armor/pcarrier/green/tactical,
		/obj/item/clothing/suit/armor/pcarrier/green/tactical,
		/obj/item/clothing/suit/armor/pcarrier/green/tactical,
		/obj/item/clothing/suit/armor/bulletproof/prepared,
		/obj/item/clothing/head/helmet/tactical,
		/obj/item/clothing/head/helmet/tactical,
		/obj/item/clothing/head/helmet/tactical,
		/obj/item/clothing/head/helmet/tactical,
		/obj/item/clothing/accessory/armor_plate/sneaky,
		/obj/item/clothing/accessory/armor_plate/sneaky,
		/obj/item/clothing/accessory/armor_plate/sneaky
	)
