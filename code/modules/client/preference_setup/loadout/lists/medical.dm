/decl/loadout_category/medical
	name = "Medical"

/decl/loadout_option/medical
	category = /decl/loadout_category/medical

/decl/loadout_option/medical/gauze
	name = "gauze roll"
	description = "A roll of sterile medical gauze."
	path = /obj/item/stack/medical/bruise_pack
	cost = 15

/decl/loadout_option/medical/cotton
	name = "expansive cotton"
	description = "A pack of expansive cotton balls. Can be used to pack puncture wounds."
	path = /obj/item/stack/medical/wound_filler
	cost = 15

/decl/loadout_option/medical/splints
	name = "makeshift splints"
	description = "For holding your limbs in place with duct tape and scrap metal."
	path = /obj/item/stack/medical/splint/ghetto
	cost = 20

/decl/loadout_option/medical/military_medkit
	name = "IFAK kit"
	description = "Individual First Aid Kit."
	path = /obj/item/storage/firstaid/ifak
	cost = 40

/decl/loadout_option/medical/medkit
	name = "first aid kit"
	description = "It's an emergency medical kit for those serious boo-boos."
	path = /obj/item/storage/firstaid/regular
	cost = 60

/decl/loadout_option/medical/srec
	name = "SREC inhibitor autoinjector"
	description = "A simple SREC-I autoinjector."
	path = /obj/item/chems/hypospray/autoinjector/srec
	cost = 30

/decl/loadout_option/medical/srec/elite
	name = "elite SREC inhibitor autoinjector"
	description = "A SREC-IE autoinjector with a complex mixture of medication inside. Negates some symptoms of SREC."
	path = /obj/item/chems/hypospray/autoinjector/srec
	cost = 50

/decl/loadout_option/medical/stethoscope
	name = "stethoscope"
	description = "A medical device for listening to heart or lung sounds."
	path = /obj/item/clothing/accessory/stethoscope
	cost = 10