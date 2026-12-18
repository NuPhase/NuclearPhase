/obj/item/storage/pill_bottle/dice	//7d6
	name = "bag of dice"
	desc = "It's a small bag with dice inside."
	icon = 'icons/obj/dice.dmi'
	icon_state = "dicebag"

/obj/item/storage/pill_bottle/dice/Initialize()
	. = ..()
	for(var/i = 1 to 7)
		new /obj/item/dice( src )

/obj/item/storage/pill_bottle/dice_nerd	//DnD dice
	name = "bag of gaming dice"
	desc = "It's a small bag with gaming dice inside."
	icon = 'icons/obj/dice.dmi'
	icon_state = "magicdicebag"

/obj/item/storage/pill_bottle/dice_nerd/Initialize()
	. = ..()
	new /obj/item/dice/d4( src )
	new /obj/item/dice( src )
	new /obj/item/dice/d8( src )
	new /obj/item/dice/d10( src )
	new /obj/item/dice/d12( src )
	new /obj/item/dice/d20( src )
	new /obj/item/dice/d100( src )


/obj/item/storage/box/donut
	icon = 'icons/obj/food/food.dmi'
	icon_state = "donutbox"
	name = "donut box"
	can_hold = list(/obj/item/chems/food/donut)
	foldable = /obj/item/stack/material/cardstock

	startswith = list(/obj/item/chems/food/donut = 6)

/obj/item/storage/box/donut/on_update_icon()
	. = ..()
	var/list/cur_overlays
	var/i = 0
	for(var/obj/item/chems/food/donut/D in contents)
		LAZYADD(cur_overlays, overlay_image('icons/obj/food/food.dmi', "[i][D.overlay_state]", flags = RESET_COLOR))
		i++

	if(LAZYLEN(cur_overlays))
		add_overlay(cur_overlays)

/obj/item/storage/box/donut/empty
	startswith = null

//misc tobacco nonsense
/obj/item/storage/cigpaper
	name = "\improper Gen. Eric cigarette paper"
	desc = "A ubiquitous brand of cigarette paper, allegedly endorsed by 24th century war hero General Eric Osmundsun for rolling your own cigarettes. Osmundsun died in a freak kayak accident. As it ate him alive during his last campaign. It was pretty freaky."
	icon = 'icons/obj/cigarettes.dmi'
	icon_state = "cigpaperbook"
	item_state = "cigpacket"
	w_class = ITEM_SIZE_SMALL
	max_w_class = ITEM_SIZE_TINY
	max_storage_space = 10
	throwforce = 2
	slot_flags = SLOT_LOWER_BODY
	startswith = list(/obj/item/paper/cig = 10)

/obj/item/storage/cigpaper/fancy
	name = "\improper Trident cigarette paper"
	desc = "A fancy brand of Trident cigarette paper, for rolling your own cigarettes. Like a person who appreciates the finer things in life."
	icon_state = "fancycigpaperbook"
	startswith = list(/obj/item/paper/cig/fancy = 10)

/obj/item/storage/cigpaper/filters
	name = "box of cigarette filters"
	desc = "A box of generic cigarette filters for those who rolls their own but prefers others to inhale the fumes. Not endorsed by Late General Osmundsun."
	icon_state = "filterbin"
	startswith = list(/obj/item/paper/cig/filter = 10)
/obj/item/storage/chewables
	name = "box of chewing wads master"
	desc = "A generic brands of Waffle Co Wads, unflavored chews. Why do these exist?"
	icon = 'icons/obj/cigarettes.dmi'
	icon_state = "placeholder"
	item_state = "cigpacket"
	w_class = ITEM_SIZE_SMALL
	max_w_class = ITEM_SIZE_TINY
	max_storage_space = 6
	throwforce = 2
	slot_flags = SLOT_LOWER_BODY
	startswith = list(/obj/item/clothing/mask/chewable/tobacco = 6)

//loose leaf
/obj/item/storage/chewables/rollable
	name = "bag of tobacco"
	max_storage_space = 8

/obj/item/storage/chewables/rollable/bad
	name = "bag of Men at Arms tobacco"
	desc = "A bag of coarse gritty tobacco marketed towards leather-necks."
	startswith = list(/obj/item/chems/food/grown/dried_tobacco/bad = 8)
	icon_state = "rollcoarse"

/obj/item/storage/chewables/rollable/generic
	name = "bag of BluSpace tobacco"
	desc = "Decent quality tobacco for mid-income earners and long haul space sailors."
	startswith = list(/obj/item/chems/food/grown/dried_tobacco = 8)
	icon_state = "rollgeneric"

/obj/item/storage/chewables/rollable/fine
	name = "bag of Golden Sol tobacco"
	desc = "A exclusive brand of overpriced tobacco, allegedly grown at a lagrange point station in Sol system."
	startswith = list(/obj/item/chems/food/grown/dried_tobacco/fine = 8)
	icon_state = "rollfine"

//chewing tobacco
/obj/item/storage/chewables/tobacco
	name = "tin of Lenny's brand chewing tobacco"
	desc = "A generic brand of chewing tobacco, for when you can't even be assed to light up."
	icon_state = "chew_levi"
	item_state = "Dpacket"
	startswith = list(/obj/item/clothing/mask/chewable/tobacco/lenni = 6)

/obj/item/storage/chewables/tobacco2
	name = "tin of Red Lady chewing tobacco"
	desc = "A finer grade of chewing tobacco."
	icon_state = "chew_redman"
	item_state = "redlady"
	startswith = list(/obj/item/clothing/mask/chewable/tobacco/redlady = 6)

/obj/item/storage/chewables/tobacco3
	name = "box of Nico-Tine gum"
	desc = "A Sol-approved brand of nicotine gum. Cut out the middleman for your addiction fix."
	icon_state = "chew_nico"
	startswith = list(/obj/item/clothing/mask/chewable/tobacco/nico = 6)

//non-tobacco
/obj/item/storage/chewables/candy/cookies
	name = "pack of Getmore Cookies"
	desc = "A pack of delicious cookies, and possibly the only product in Getmores Chocolate Corp lineup that has any trace of chocolate in it."
	icon_state = "cookiebag"
	max_storage_space = 6
	startswith = list(/obj/item/chems/food/cookie = 6)

/obj/item/storage/chewables/candy/gum
	name = "pack of Rainbo-Gums"
	desc = "A mixed pack of delicious fruit flavored bubble-gums!"
	icon_state = "gumpack"
	max_storage_space = 8
	startswith = list(/obj/item/clothing/mask/chewable/candy/gum = 8)

/obj/item/storage/chewables/candy/medicallollis
	name = "pack of medicinal lollipops"
	desc = "A mixed pack of medicinal flavored lollipops. These have no business being on store shelves."
	icon_state = "lollipack"
	max_storage_space = 20
	startswith = list(/obj/item/clothing/mask/chewable/candy/lolli/meds = 20)

/obj/item/storage/medical_lolli_jar
	name = "lollipops jar"
	desc = "A mixed pack of flavored medicinal lollipops. Perfect for small boo-boos."
	icon = 'icons/obj/items/storage/lollijar.dmi'
	icon_state = "lollijar"
	max_storage_space = 20
	startswith = list(/obj/item/clothing/mask/chewable/candy/lolli/weak_meds = 15)
	drop_sound = 'sound/foley/bottledrop1.ogg'
	pickup_sound = 'sound/foley/bottlepickup1.ogg'

/obj/item/storage/medical_lolli_jar/on_update_icon()
	. = ..()
	if(contents.len)
		icon_state = "lollijar"
	else
		icon_state = "lollijar_empty"

/obj/item/storage/guncase
	name = "gun case"
	desc = "A sturdy storage case for firearms."
	icon = 'icons/obj/items/storage/guncase.dmi'
	icon_state = "guncase"
	w_class = ITEM_SIZE_HUGE
	max_w_class = ITEM_SIZE_HUGE
	max_storage_space = DEFAULT_BACKPACK_STORAGE
	load_spreading_coefficient = 0.7 //they are SLIGHTLY easier to carry around
	weight = 0.4
	can_hold = list(/obj/item/gun, /obj/item/ammo_magazine)

/obj/item/storage/guncase/blue
	icon_state = "guncase_blue"

/obj/item/storage/guncase/on_update_icon()
	. = ..()
	if(contents.len)
		icon_state = initial(icon_state)
	else
		icon_state = "[initial(icon_state)]_e"

/obj/item/storage/guncase/service_pistol
	name = "service pistol case"
	desc = "A sturdy storage case for firearms. This one is labeled \"HAMMER .40 Auto\"."
	max_storage_space = DEFAULT_LARGEBOX_STORAGE
	startswith = list(
		/obj/item/gun/projectile/pistol/military_service/empty = 1,
		/obj/item/ammo_magazine/medium_pistol = 3,
		/obj/item/ammo_magazine/medium_pistol/fhp = 1,
		/obj/item/ammo_magazine/medium_pistol/rubber = 2
	)

/obj/item/storage/guncase/small_pistol
	name = "plinker pistol case"
	desc = "A sturdy storage case for firearms. This one is labeled \"Mk. VI .23 Plinker\"."
	max_storage_space = DEFAULT_LARGEBOX_STORAGE
	startswith = list(
		/obj/item/gun/projectile/pistol/low_caliber/empty = 1,
		/obj/item/ammo_magazine/plinker_pistol = 4,
		/obj/item/ammo_magazine/plinker_pistol/rubber = 2,
	)

/obj/item/storage/guncase/pocket_revolver
	name = "pocket revolver case"
	desc = "A sturdy storage case for firearms. This one is labeled \"Pocket Special .40 Auto\"."
	max_storage_space = DEFAULT_LARGEBOX_STORAGE
	startswith = list(
		/obj/item/gun/projectile/revolver/pocket/empty = 1,
		/obj/item/ammo_magazine/speedloader/medium_pistol = 3,
		/obj/item/ammo_magazine/speedloader/medium_pistol/fhp = 2
	)

/obj/item/storage/guncase/heavy_revolver
	name = "heavy revolver case"
	desc = "A sturdy storage case for firearms. This one is labeled \"M33 Harry .45 NMag\"."
	max_storage_space = DEFAULT_LARGEBOX_STORAGE
	startswith = list(
		/obj/item/gun/projectile/revolver/empty = 1,
		/obj/item/ammo_magazine/speedloader = 3,
		/obj/item/ammo_magazine/speedloader/jhp = 2
	)

/obj/item/storage/guncase/bolt_action
	name = "bolt-action rifle case"
	desc = "A sturdy storage case for firearms. This one is labeled \"M3 Mosin .308 SSA\"."
	startswith = list(
		/obj/item/gun/projectile/bolt_action/empty = 1,
		/obj/item/ammo_magazine/shotholder/heavy_rifle = 3,
		/obj/item/ammo_magazine/shotholder/heavy_rifle/hp = 1
	)

/obj/item/storage/guncase/lever_action
	name = "lever-action rifle case"
	desc = "A sturdy storage case for firearms. This one is labeled \"M13 Armstrong .45 NMag\"."
	startswith = list(
		/obj/item/gun/projectile/bolt_action/lever_action/empty = 1,
		/obj/item/ammo_magazine/shotholder/heavy_pistol = 3,
		/obj/item/ammo_magazine/shotholder/heavy_pistol/jhp = 1
	)

/obj/item/storage/guncase/blue/taser
	name = "taser kit case"
	desc = "A sturdy storage case for law enforcement equipment. This one is labeled \"Zeus Taser\"."
	max_storage_space = DEFAULT_BOX_STORAGE
	startswith = list(
		/obj/item/gun/projectile/pistol/taser/empty = 1,
		/obj/item/ammo_casing/taser = 4
	)

/obj/item/storage/guncase/blue/smg
	name = "police SMG case"
	desc = "A sturdy storage case for firearms. This one is labeled \"Viper 7 .40 Auto\"."
	startswith = list(
		/obj/item/gun/projectile/automatic/smg/empty = 1,
		/obj/item/ammo_magazine/smg/medium_pistol = 3,
		/obj/item/ammo_magazine/smg/medium_pistol/ap = 1,
		/obj/item/ammo_magazine/smg/medium_pistol/fhp = 1,
		/obj/item/ammo_magazine/smg/medium_pistol/rubber = 1
	)

/obj/item/storage/guncase/blue/smg_piercer
	name = "special SMG case"
	desc = "A sturdy storage case for firearms. This one is labeled \"Borschevik .35\"."
	startswith = list(
		/obj/item/gun/projectile/automatic/smg/piercer = 1,
		/obj/item/ammo_magazine/smg/light_pistol = 4,
		/obj/item/ammo_magazine/smg/light_pistol/fhp = 2
	)

/obj/item/storage/guncase/blue/assault_rifle
	name = "automatic carbine case"
	desc = "A sturdy storage case for firearms. This one is labeled \"M8 Carbine .223 SSA\"."
	startswith = list(
		/obj/item/gun/projectile/automatic/assault_rifle/empty = 1,
		/obj/item/ammo_magazine/medium_rifle = 3,
		/obj/item/ammo_magazine/medium_rifle/ap = 2,
		/obj/item/ammo_magazine/medium_rifle/hp = 1
	)

/*
/obj/item/storage/guncase/blue/snapdragon
	name = "snapdragon rifle case"
	startswith = list(
		/obj/item/gun/projectile/automatic/snapdragon = 1,
		/obj/item/ammo_magazine/snapdragon = 4
	)
*/