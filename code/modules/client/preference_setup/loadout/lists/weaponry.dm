/decl/loadout_category/weaponry
	name = "Weaponry"

/decl/loadout_option/weaponry
	category = /decl/loadout_category/weaponry

/decl/loadout_option/weaponry/knives
	name = "knife selection"
	description = "A selection of knives."
	path = /obj/item/knife
	cost = 30

/decl/loadout_option/weaponry/knives/get_gear_tweak_options()
	. = ..()
	LAZYINITLIST(.[/datum/gear_tweak/path])
	.[/datum/gear_tweak/path] |= list(
		"folding knife" =             /obj/item/knife/folding,
		"peasant folding knife" =     /obj/item/knife/folding/wood,
		"tactical folding knife" =    /obj/item/knife/folding/tacticool,
		"utility knife" =             /obj/item/knife/utility,
		"lightweight utility knife" = /obj/item/knife/utility/lightweight
	)

/decl/loadout_option/weaponry/servicepistol
	name = "CEF pistol"
	description = "Where did you get it?"
	path = /obj/item/gun/projectile/pistol/military_service/loadout
	cost = 170

/decl/loadout_option/weaponry/lowcaliberpistol
	name = "Mark VI V/T pistol"
	description = "A simple 6mm pistol, best used for hunting rats. Comes with a full magazine."
	path = /obj/item/gun/projectile/pistol/low_caliber/loadout
	cost = 80

/decl/loadout_option/weaponry/smg
	name = "MX-16 SMG"
	description = "A modern lightweight SMG."
	path = /obj/item/gun/projectile/pistol/low_caliber
	cost = 410

/decl/loadout_option/weaponry/cefmagazine
	name = "service pistol magazine"
	description = "A 16-round .40 Auto magazine for service pistols."
	path = /obj/item/ammo_magazine/medium_pistol
	cost = 30

/decl/loadout_option/weaponry/vpsmagazine
	name = "VPS pistol magazine"
	description = "A 12-round .23 Plinker magazine for practice pistols."
	path = /obj/item/ammo_magazine/plinker_pistol
	cost = 20

/decl/loadout_option/weaponry/smgmagazine
	name = "MX-16 caseless magazine"
	description = "An 11x25 60-round magazine."
	path = /obj/item/ammo_magazine/smg/light_pistol
	cost = 60

/decl/loadout_option/weaponry/mpat
	name = "MPAT launcher"
	description = "A single-use man-portable anti-tank rocket launcher."
	path = /obj/item/gun/launcher/rocket/armor_piercing
	cost = 780
