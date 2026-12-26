/decl/material/liquid/diesel
	name = "diesel"
	uid = "diesel"
	solid_name = "diesel gel"
	lore_text = "A very easy to obtain hydrocarbon."
	color = "#fda246"
	gas_tile_overlay = "generic"
	gas_overlay_limit = 7
	gas_specific_heat = 30
	molar_mass = 0.012
	boiling_point = 163 CELSIUS
	melting_point = -8.1 CELSIUS
	latent_heat = 50000
	gas_condensation_point = 149 CELSIUS
	gas_symbol_html = "C<sub>12<sub>H<sub>23<sub>"
	gas_symbol = "C12H23"
	scannable = 1
	metabolism = REM
	taste_description = "disgusting oil and freedom"
	glass_name = "gold elixir"
	slipperiness = 8
	dirtiness = DIRTINESS_NEUTRAL
	turf_touch_threshold = 0.1
	liquid_density = 875
	combustion_chamber_fuel_value = 40000
	fuel_value = 2
	gas_flags = XGM_GAS_FUEL
	combustion_energy = 537600
	combustion_activation_energy = 100000
	oxidizer_to_fuel_ratio = 12.5
	combustion_products = list(/decl/material/gas/oxygen = /decl/material/gas/carbon_dioxide)
	burn_product = /decl/material/gas/carbon_monoxide

/decl/material/liquid/biodiesel
	name = "biodiesel"
	uid = "biodiesel"
	solid_name = "biodiesel gel"
	lore_text = "Biodiesel is a renewable, biodegradable fuel manufactured domestically from vegetable oils, animal fats, or recycled restaurant grease."
	color = "#e6b381"
	gas_tile_overlay = "generic"
	gas_overlay_limit = 7
	gas_specific_heat = 2.5
	molar_mass = 0.012
	boiling_point = 325 CELSIUS
	melting_point = -35 CELSIUS
	latent_heat = 50000
	gas_condensation_point = 315 CELSIUS
	gas_symbol_html = "C<sub>17<sub>H<sub>36<sub>"
	gas_symbol = "C17H36"
	scannable = 1
	metabolism = REM
	taste_description = "plant activism"
	glass_name = "gold nectar"
	slipperiness = 6
	dirtiness = DIRTINESS_NEUTRAL
	turf_touch_threshold = 0.1
	liquid_density = 885
	combustion_chamber_fuel_value = 35000 // per ml
	fuel_value = 1.8
	gas_flags = XGM_GAS_FUEL
	combustion_energy = 517600
	combustion_activation_energy = 100000
	oxidizer_to_fuel_ratio = 3
	combustion_products = list(/decl/material/gas/oxygen = /decl/material/gas/carbon_dioxide)
	burn_product = /decl/material/gas/carbon_dioxide

/decl/material/liquid/methanol
	name = "methanol"
	uid = "methanol"
	solid_name = "frozen methanol"
	color = "#ffffff57"
	gas_tile_overlay = "generic"
	gas_overlay_limit = 7
	gas_specific_heat = 30
	molar_mass = 0.032042
	boiling_point = 337.8
	melting_point = 175.6
	latent_heat = 5000
	gas_symbol_html = "CH<sub>3<sub>OH"
	gas_symbol = "CH3OH"
	taste_description = "wrong kind of alcohol"
	glass_name = "alcohol"
	liquid_density = 792
	combustion_chamber_fuel_value = 18000
	fuel_value = 2
	gas_flags = XGM_GAS_FUEL
	combustion_energy = 725700
	combustion_activation_energy = 200000
	oxidizer_to_fuel_ratio = 12.5
	combustion_products = list(/decl/material/gas/oxygen = /decl/material/gas/carbon_dioxide)
	burn_product = /decl/material/gas/carbon_dioxide
	toxicity_targets_organ = BP_EYES
	toxicity = 10

/decl/material/liquid/btx
	name = "BTX"
	uid = "btx"
	color = "#f4ff7c91"
	gas_specific_heat = 134.8
	molar_mass = 0.078114
	boiling_point = 353.2
	melting_point = 278.68
	critical_point = 562
	latent_heat = 33900
	fusion_enthalpy = 9900
	gas_symbol_html = "C<sub>6<sub>H<sub>6<sub>"
	gas_symbol = "C6H6"
	taste_description = "sweet aromatic"
	glass_name = "sweet vodka"
	liquid_density = 876
	gas_flags = XGM_GAS_FUEL
	combustion_energy = 3267600
	combustion_activation_energy = 84000
	oxidizer_to_fuel_ratio = 3.07
	combustion_products = list(/decl/material/gas/oxygen = /decl/material/gas/carbon_dioxide)
	toxicity = 6.7