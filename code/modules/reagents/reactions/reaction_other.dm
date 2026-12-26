/decl/chemical_reaction/soap_key
	name = "Soap Key"
	result = null
	required_reagents = list(/decl/material/liquid/frostoil = 2, /decl/material/liquid/cleaner = 5)
	hidden_from_codex = TRUE
	var/strength = 3

/decl/chemical_reaction/soap_key/can_happen(var/datum/reagents/holder)
	if(istype(holder.get_reaction_loc(), /obj/item/soap))
		return ..()
	return 0

/decl/chemical_reaction/soap_key/on_reaction(var/datum/reagents/holder)
	var/obj/item/soap/S = holder.get_reaction_loc()
	if(istype(S) && S.key_data)
		var/obj/item/key/soap/key = new(get_turf(S), S.key_data)
		key.uses = strength
	..()

/decl/chemical_reaction/luminol
	name = "Luminol"
	result = /decl/material/liquid/luminol
	required_reagents = list(/decl/material/liquid/fuel/hydrazine = 2, /decl/material/solid/carbon = 2, /decl/material/gas/ammonia = 2)
	result_amount = 6
	mix_message = "The solution begins to gleam with a fey inner light."

/decl/chemical_reaction/nanoblood
	name = "Nanoblood"
	result = /decl/material/liquid/nanoblood
	required_reagents = list(/decl/material/liquid/nanitefluid = 1, /decl/material/solid/metal/iron = 1, /decl/material/liquid/blood = 1)
	result_amount = 3
	mix_message = "The solution thickens slowly into a glossy liquid."

/decl/chemical_reaction/anfo
	name = "Fertilizer ANFO"
	result = /decl/material/liquid/anfo
	required_reagents = list(
		/decl/material/liquid/fertilizer = 20,
		/decl/material/liquid/fuel = 10
	)
	result_amount = 15
	mix_message = "The solution gives off the eye-watering reek of spilled fertilizer and petroleum."

/decl/chemical_reaction/anfo4
	name = "Chemlab ANFO"
	result = /decl/material/liquid/anfo
	required_reagents = list(
		/decl/material/gas/ammonia = 10,
		/decl/material/liquid/fuel = 5
	)
	result_amount = 15
	mix_message = "The solution gives off the eye-watering reek of spilled fertilizer and petroleum."

/decl/chemical_reaction/anfo_plus
	name = "ANFO+"
	result = /decl/material/liquid/anfo/plus
	required_reagents = list(
		/decl/material/liquid/anfo = 15,
		/decl/material/solid/metal/aluminium = 5
	)
	result_amount = 20
	mix_message = "The solution gives off the eye-watering reek of spilled fertilizer and petroleum."

/decl/chemical_reaction/crystal_agent
	name = "Crystallizing Agent"
	result = /decl/material/liquid/crystal_agent
	required_reagents = list(/decl/material/solid/silicon = 1, /decl/material/solid/metal/tungsten = 1, /decl/material/liquid/acid/polyacid = 1)
	minimum_temperature = 150 CELSIUS
	maximum_temperature = 200 CELSIUS
	result_amount = 3

/decl/chemical_reaction/paint
	name = "Paint"
	result = /decl/material/liquid/paint
	required_reagents = list(/decl/material/liquid/plasticide = 1, /decl/material/liquid/water = 3)
	result_amount = 5
	mix_message = "The solution thickens and takes on a glossy sheen."

/decl/chemical_reaction/waste_vitrification
	name = "Actinide Vitrification"
	result = /decl/material/solid/metal/nuclear_waste/actinides/vitrified
	required_reagents = list(/decl/material/solid/metal/nuclear_waste/actinides = 1, /decl/material/solid/silicon = 1)
	result_amount = 2
	minimum_temperature = 1400
	mix_message = "The solution thickens and takes on a glossy sheen."

/decl/chemical_reaction/srec_reformation
	name = "SREC Reformation"
	result = /decl/material/solid/static_crystal
	required_reagents = list(/decl/material/solid/static_crystal/inhibited = 1, /decl/material/solid/silicon = 1)
	result_amount = 1
	minimum_temperature = T0C
	mix_message = "The dust flashes into tiny crystals."

/decl/chemical_reaction/srec_reformation/on_reaction(var/datum/reagents/holder, var/created_volume, var/reaction_flags)
	..()
	var/location = get_turf(holder.get_reaction_loc())
	if(location)
		var/datum/effect/effect/system/smoke_spread/chem/S = new /datum/effect/effect/system/smoke_spread/chem
		S.attach(location)
		S.set_up(holder, created_volume, 0, location)
		playsound(location, 'sound/effects/smoke.ogg', 50, 1, -3)
		spawn(0)
			S.start()
	holder.clear_reagents()

/decl/chemical_reaction/srec_inhibitor_one
	name = "SREC Inhibitor I"
	result = /decl/material/liquid/srec_inhibitor
	required_reagents = list(/decl/material/solid/static_crystal/inhibited = 1, /decl/material/liquid/separated_blood = 10)
	result_amount = 10
	minimum_temperature = T0C
	mix_message = "The solution bubbles and gets thicker."

/decl/chemical_reaction/srec_inhibitor_two
	name = "SREC Inhibitor II"
	result = /decl/material/liquid/srec_inhibitor
	required_reagents = list(/decl/material/solid/static_crystal/inhibited = 0.1, /decl/material/liquid/opium/codeine/desomorphine = 0.1, /decl/material/liquid/suxamethonium = 0.1, /decl/material/liquid/noradrenaline = 0.1, /decl/material/liquid/water = 10)
	result_amount = 10
	minimum_temperature = T0C
	mix_message = "The solution bubbles and gets thicker."

/decl/chemical_reaction/ft_synthesis
	name = "Fischer-Tropsch Synthesis"
	result = /decl/material/liquid/btx
	required_reagents = list(/decl/material/gas/carbon_dioxide = 1.28, /decl/material/gas/hydrogen = 1)
	catalysts = list(/decl/material/solid/metal/rare_metals = 100)
	result_amount = 3.3
	minimum_temperature = 270 CELSIUS
	maximum_temperature = 300 CELSIUS
	minimum_pressure = 1000

/decl/chemical_reaction/sabatier
	name = "Sabatier Reaction"
	result = /decl/material/gas/methane
	required_reagents = list(/decl/material/solid/carbon = 1, /decl/material/gas/hydrogen = 4)
	catalysts = list(/decl/material/solid/metal/osmium = 10)
	result_amount = 1
	minimum_temperature = 300 CELSIUS
	thermal_product = 310 CELSIUS

/decl/chemical_reaction/saline
	name = "Saline Solution"
	result = /decl/material/liquid/nanoblood/saline
	required_reagents = list(/decl/material/solid/sodiumchloride = 0.9, /decl/material/liquid/water = 100)
	result_amount = 100

/decl/chemical_reaction/anthraquinone
	name = "Anthraquinone"
	result = /decl/material/liquid/anthraquinone
	required_reagents = list(/decl/material/liquid/tar = 1, /decl/material/liquid/water = 10, /decl/material/gas/oxygen = 10)
	result_amount = 0.8
	reaction_sound = 'sound/chemistry/bufferadd.ogg'

/decl/chemical_reaction/hydrogen_peroxide
	name = "Hydrogen Peroxide"
	result = /decl/material/liquid/acid/hydrogen_peroxide
	required_reagents = list(/decl/material/gas/hydrogen = 1.2, /decl/material/gas/oxygen = 1.2)
	catalysts = list(/decl/material/liquid/anthraquinone = 10, /decl/material/solid/metal/beryllium = 10)
	result_amount = 1

/decl/chemical_reaction/water_purifier
	name = "Water Purifying Compound"
	result = /decl/material/solid/water_purifier_first
	required_reagents = list(/decl/material/gas/chlorine = 1, /decl/material/solid/potash = 2)
	result_amount = 1

/decl/chemical_reaction/cyanide
	name = "Cyanide Synthesis"
	result = /decl/material/liquid/cyanide
	required_reagents = list(/decl/material/gas/methane = 2, /decl/material/gas/ammonia = 2, /decl/material/gas/oxygen = 3)
	catalysts = list(/decl/material/solid/metal/platinum = 10)
	result_amount = 2

/decl/chemical_reaction/hydrogen_peroxide
	name = "Uranium Tetrafluoride"
	result = /decl/material/solid/uranium_tetrafluoride
	required_reagents = list(/decl/material/solid/yellowcake = 5, /decl/material/liquid/acid/hydrofluoric = 1)
	minimum_temperature = 400 CELSIUS
	result_amount = 4