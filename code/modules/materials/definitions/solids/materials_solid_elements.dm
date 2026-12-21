/decl/material/solid/boron
	name = "boron"
	uid = "solid_boron"
	lore_text = "Boron is a chemical element with the symbol B and atomic number 5."
	flags = MAT_FLAG_FUSION_FUEL | MAT_FLAG_FISSIBLE

	neutron_interactions = list(
		"slow" = list(
			INTERACTION_SCATTER = 2,
			INTERACTION_ABSORPTION = 3840
		),
		"fast" = list(
			INTERACTION_SCATTER = 2,
			INTERACTION_ABSORPTION = 0.4
		)
	)
	absorption_products = list(
		/decl/material/solid/lithium = 0.5,
		/decl/material/gas/helium = 0.5
	)
	toxicity = 3.125
	neutron_absorption = 2000
	melting_point = 2076 CELSIUS
	boiling_point = 3927 CELSIUS
	fusion_enthalpy = 50200
	latent_heat = 508000
	molar_mass = 0.01081
	gas_specific_heat = 11.1
	solid_density = 2340
	liquid_density = 2080

/decl/material/solid/lithium
	name = "lithium"
	uid = "solid_lithium"
	lore_text = "A chemical element, used as antidepressant."
	flags = MAT_FLAG_FUSION_FUEL | XGM_GAS_FUEL
	combustion_energy = 2380
	burn_product = /decl/material/gas/oxygen
	taste_description = "metal"
	color = "#808080"
	value = 0.5
	narcosis = 5
	absorption_products = list(
		/decl/material/gas/hydrogen/tritium = 1
	)
	neutron_interactions = list(
		"slow" = list(
			INTERACTION_SCATTER = 0.67,
			INTERACTION_ABSORPTION = 940
		),
		"fast" = list(
			INTERACTION_SCATTER = 0.03,
			INTERACTION_ABSORPTION = 0.13
		)
	)
	melting_point = 180.5 CELSIUS
	boiling_point = 1342 CELSIUS
	fusion_enthalpy = 3000
	latent_heat = 147000
	molar_mass = 0.00694
	gas_specific_heat = 24.9
	solid_density = 535
	liquid_density = 512

/decl/material/solid/carbon
	name = "carbon"
	uid = "solid_carbon"
	lore_text = "A chemical element, the building block of life."
	taste_description = "sour chalk"
	taste_mult = 1.5
	color = "#1c1300"
	value = 0.5
	dirtiness = 30
	neutron_interactions = list(
		"slow" = list(
			INTERACTION_SCATTER = 5,
			INTERACTION_ABSORPTION = 0.002
		),
		"fast" = list(
			INTERACTION_SCATTER = 2,
			INTERACTION_ABSORPTION = 0.00001
		)
	)
	ore_spread_chance = 20
	melting_point = 3823
	boiling_point = 5100
	combustion_energy = 393500
	combustion_activation_energy = 150000
	combustion_products = list(/decl/material/gas/oxygen = /decl/material/gas/carbon_dioxide)
	oxidizer_to_fuel_ratio = 2
	fusion_enthalpy = 117000
	latent_heat = 710000
	molar_mass = 0.01201
	gas_specific_heat = 8.5
	solid_density = 2260
	liquid_density = 2500

/decl/material/solid/carbon/affect_ingest(var/mob/living/M, var/removed, var/datum/reagents/holder)
	var/datum/reagents/ingested = M.get_ingested_reagents()
	if(ingested && LAZYLEN(ingested.reagent_volumes) > 1)
		var/effect = 1 / (LAZYLEN(ingested.reagent_volumes) - 1)
		for(var/R in ingested.reagent_volumes)
			if(R != type)
				ingested.remove_reagent(R, removed * effect)

/decl/material/solid/phosphorus
	name = "phosphorus"
	uid = "solid_phosphorus"
	lore_text = "A chemical element, the backbone of biological energy carriers."
	flags = XGM_GAS_FUEL
	combustion_energy = 137600
	burn_product = /decl/material/gas/carbon_dioxide
	taste_description = "vinegar"
	color = "#832828"
	fire_color = "#ffd271"
	value = 0.5
	melting_point = 44.1 CELSIUS
	boiling_point = 280.5 CELSIUS
	fusion_enthalpy = 640
	latent_heat = 12400
	molar_mass = 0.03097
	gas_specific_heat = 24
	solid_density = 1820
	liquid_density = 1740

/decl/material/solid/silicon
	name = "silicon"
	uid = "solid_silicon"
	lore_text = "A tetravalent metalloid, silicon is less reactive than its chemical analog carbon."
	color = "#a8a8a8"
	value = 0.5
	melting_point = 1414 CELSIUS
	boiling_point = 3265 CELSIUS
	fusion_enthalpy = 50200
	latent_heat = 383000
	molar_mass = 0.02809
	gas_specific_heat = 19.8
	solid_density = 2330
	liquid_density = 2570

/decl/material/solid/sodium
	name = "sodium"
	uid = "solid_sodium"
	lore_text = "A chemical element, readily reacts with water."
	taste_description = "salty metal"
	color = "#808080"
	value = 0.5
	melting_point = 97.8 CELSIUS
	boiling_point = 883 CELSIUS
	fusion_enthalpy = 2600
	latent_heat = 97400
	molar_mass = 0.02299
	gas_specific_heat = 28.2
	solid_density = 968
	liquid_density = 927

/decl/material/solid/caesium
	name = "caesium"
	uid = "caesium"
	lore_text = "A radioactive element commonly found in reactors."
	taste_description = "nothing"
	color = "#585858"
	toxicity = 3.5
	value = 1
	melting_point = 28.4 CELSIUS
	boiling_point = 671 CELSIUS
	fusion_enthalpy = 2100
	latent_heat = 64000
	molar_mass = 0.13291
	gas_specific_heat = 32
	solid_density = 1879
	liquid_density = 1840

/decl/material/solid/iodine
	name = "iodine"
	uid = "iodine"
	lore_text = "A very common element in chemistry."
	taste_description = "fish"
	color = "#663a66"
	value = 1
	melting_point = 113.7 CELSIUS
	boiling_point = 184.3 CELSIUS
	fusion_enthalpy = 15200
	latent_heat = 41800
	molar_mass = 0.25381
	gas_specific_heat = 36
	solid_density = 4930
	liquid_density = 3100

/decl/material/solid/iodine/isotope135
	name = "iodine-135"
	uid = "iodine135"
	lore_text = "A radioactive isotope of Iodine. A common fission product, decays into xenon."
	fission_energy = 186000000000
	neutron_interactions = list(
		"slow" = list(
			INTERACTION_DECAY = 0.0001
		)
	)
	fission_products = list(
		/decl/material/gas/xenon = 1
	)
	radioactivity = 100000 //death

/decl/material/solid/sulfur
	name = "sulfur"
	uid = "solid_sulfur"
	lore_text = "A chemical element with a pungent smell."
	taste_description = "old eggs"
	color = "#bf8c00"
	value = 0.5
	ore_spread_chance = 20
	melting_point = 115.2 CELSIUS
	boiling_point = 444.6 CELSIUS
	fusion_enthalpy = 1700
	latent_heat = 25800
	molar_mass = 0.03207
	gas_specific_heat = 22
	solid_density = 2070
	liquid_density = 1800

/decl/material/solid/potassium
	name = "potassium"
	uid = "solid_potassium"
	lore_text = "A soft, low-melting solid that can easily be cut with a knife. Reacts violently with water."
	taste_description = "sweetness" //potassium is bitter in higher doses but sweet in lower ones.
	color = "#a0a0a0"
	value = 0.5
	melting_point = 63.5 CELSIUS
	boiling_point = 759 CELSIUS
	fusion_enthalpy = 2300
	latent_heat = 79000
	molar_mass = 0.03910
	gas_specific_heat = 29
	solid_density = 862
	liquid_density = 820

/decl/material/solid/potassium/affect_blood(var/mob/living/carbon/human/H, var/removed, var/datum/reagents/holder)
	var/volume = REAGENT_VOLUME(holder, type)
	var/obj/item/organ/internal/heart/heart = GET_INTERNAL_ORGAN(H, BP_HEART)
	heart.bpm_modifiers[name] = volume * -8
	heart.cardiac_output_modifiers[name] = 1 - volume * 0.005