/decl/material/solid/metal
	name = null
	construction_difficulty = MAT_VALUE_HARD_DIY
	reflectiveness = MAT_VALUE_SHINY
	removed_by_welder = TRUE
	wall_name = "bulkhead"
	weight = MAT_VALUE_HEAVY
	hardness = MAT_VALUE_RIGID
	wall_support_value = MAT_VALUE_HEAVY
	wall_blend_icons = list(
		'icons/turf/walls/wood.dmi' = TRUE,
		'icons/turf/walls/stone.dmi' = TRUE
	)
	default_solid_form = /obj/item/stack/material/ingot
	table_icon_base = "metal"
	abstract_type = /decl/material/solid/metal
	min_fluid_opacity = 200
	max_fluid_opacity = 255

/decl/material/solid/metal/radium
	name = "radium"
	uid = "solid_radium"
	lore_text = "Radium is an alkaline earth metal. It is extremely radioactive."
	mechanics_text = "Radium can be used as a neutron source in fission reactors."
	taste_description = "the color blue, and regret"
	color = "#dbabd9"
	value = 0.5
	radioactivity = 2400
	neutron_interactions = list(
		"slow" = list(
			INTERACTION_SCATTER = 8,
			INTERACTION_ABSORPTION = 269
		),
		"fast" = list(
			INTERACTION_SCATTER = 5,
			INTERACTION_ABSORPTION = 141
		)
	)
	absorption_products = list(/decl/material/solid/metal/lead = 1)

/decl/material/solid/metal/gold
	name = "gold"
	codex_name = "elemental gold"
	uid = "solid_gold"
	lore_text = "A heavy, soft, ductile metal. Once considered valuable enough to back entire currencies, now predominantly used in corrosion-resistant electronics."
	color = COLOR_GOLD
	hardness = MAT_VALUE_FLEXIBLE + 5
	integrity = 100
	stack_origin_tech = @'{"materials":4}'
	ore_result_amount = 5
	ore_name = "native gold"
	ore_spread_chance = 10
	ore_scan_icon = "mineral_uncommon"
	ore_icon_overlay = "nugget"
	value = 1.6
	sparse_material_weight = 8
	rich_material_weight = 10
	ore_type_value = ORE_PRECIOUS
	ore_data_value = 2
	neutron_interactions = list(
		"slow" = list(
			INTERACTION_SCATTER = 8.2,
			INTERACTION_ABSORPTION = 98.7
		),
		"fast" = list(
			INTERACTION_SCATTER = 4,
			INTERACTION_ABSORPTION = 0.08
		)
	)

/decl/material/solid/metal/bronze
	name = "bronze"
	codex_name = "bronze alloy"
	uid = "solid_bronze"
	lore_text = "An alloy of copper and tin. Once used in weapons and laboring tools."
	color = "#ccbc63"
	brute_armor = 3
	hardness = MAT_VALUE_RIGID + 10
	icon_base = 'icons/turf/walls/solid.dmi'
	icon_reinf = 'icons/turf/walls/reinforced.dmi'
	wall_flags = PAINT_PAINTABLE|PAINT_STRIPABLE|WALL_HAS_EDGES
	use_reinf_state = null
	value = 1.2
	default_solid_form = /obj/item/stack/material/sheet

/decl/material/solid/metal/blackbronze
	name = "black bronze"
	uid = "solid_black_bronze"
	lore_text = "An alloy of copper and silver. Used in ancient ceremonial gear."
	color = "#3f352a"
	brute_armor = 4
	hardness = MAT_VALUE_HARD
	reflectiveness = MAT_VALUE_MATTE
	icon_base = 'icons/turf/walls/solid.dmi'
	icon_reinf = 'icons/turf/walls/reinforced.dmi'
	wall_flags = PAINT_PAINTABLE|PAINT_STRIPABLE|WALL_HAS_EDGES
	use_reinf_state = null
	value = 1.4
	exoplanet_rarity = MAT_RARITY_UNCOMMON

/decl/material/solid/metal/redgold
	name = "red gold"
	uid = "solid_red_gold"
	lore_text = "An alloy of copper and gold. A soft metal used for its ornamental properties."
	color = "#ff7a59"
	reflectiveness = MAT_VALUE_SHINY
	value = 1.4
	exoplanet_rarity = MAT_RARITY_UNCOMMON

/decl/material/solid/metal/brass
	name = "brass"
	uid = "solid_brass"
	lore_text = "An alloy of copper and zinc. Renowned for its golden color."
	color = "#dab900"
	reflectiveness = MAT_VALUE_VERY_SHINY
	value = 1.2
	default_solid_form = /obj/item/stack/material/sheet
	exoplanet_rarity = MAT_RARITY_UNCOMMON

/decl/material/solid/metal/copper
	name = "copper"
	uid = "solid_copper"
	lore_text = "A metal used in some components and many alloys. Known for its color-shifting properties when oxidized."
	color = COLOR_COPPER
	weight = MAT_VALUE_NORMAL
	hardness = MAT_VALUE_FLEXIBLE + 10
	toxicity = 2.5
	ore_spread_chance = 20
	stack_origin_tech = @'{"materials":2}'

/decl/material/solid/metal/silver
	name = "silver"
	uid = "solid_silver"
	lore_text = "A soft, white, lustrous transition metal. Has many and varied industrial uses in electronics, solar panels and mirrors."
	color = "#d1e6e3"
	hardness = MAT_VALUE_FLEXIBLE + 10
	stack_origin_tech = @'{"materials":3}'
	ore_result_amount = 5
	ore_spread_chance = 10
	ore_name = "native silver"
	ore_scan_icon = "mineral_uncommon"
	ore_icon_overlay = "shiny"
	value = 1.2
	sparse_material_weight = 8
	rich_material_weight = 10
	ore_type_value = ORE_PRECIOUS
	ore_data_value = 2

/decl/material/solid/metal/steel
	name = "steel"
	codex_name = "carbon steel"
	uid = "solid_steel"
	lore_text = "A strong, flexible alloy of iron and carbon. Probably the single most fundamentally useful and ubiquitous substance in human space."
	weight = MAT_VALUE_NORMAL
	wall_support_value = MAT_VALUE_VERY_HEAVY // Ideal construction material.
	integrity = 150
	brute_armor = 5
	icon_base = 'icons/turf/walls/solid.dmi'
	icon_reinf = 'icons/turf/walls/reinforced.dmi'
	wall_flags = PAINT_PAINTABLE|PAINT_STRIPABLE|WALL_HAS_EDGES
	use_reinf_state = null
	color = COLOR_STEEL
	hitsound = 'sound/weapons/smash.ogg'
	construction_difficulty = MAT_VALUE_NORMAL_DIY
	value = 1.1
	dissolves_into = list(
		/decl/material/solid/metal/iron = 0.98,
		/decl/material/solid/carbon = 0.02
	)
	default_solid_form = /obj/item/stack/material/sheet
	melting_point = 1510 CELSIUS
	boiling_point = 2800 CELSIUS
	fusion_enthalpy = 270000
	latent_heat = 335000
	molar_mass = 0.056
	gas_specific_heat = 25
	solid_density = 7800
	liquid_density = 7000

/decl/material/solid/metal/steel/generate_recipes(var/reinforce_material)
	. = ..()
	if(reinforce_material)	//recipes below don't support composite materials
		return
	. += new/datum/stack_recipe/key(src)
	. += new/datum/stack_recipe/furniture/closet(src)
	. += new/datum/stack_recipe/furniture/canister(src)
	. += new/datum/stack_recipe/furniture/tank(src)
	. += new/datum/stack_recipe/cannon(src)
	. += new/datum/stack_recipe_list("tiling", create_recipe_list(/datum/stack_recipe/tile/metal))
	. += new/datum/stack_recipe/furniture/computerframe(src)
	. += new/datum/stack_recipe/furniture/machine(src)
	. += new/datum/stack_recipe/furniture/turret(src)
	. += new/datum/stack_recipe_list("airlock assemblies", create_recipe_list(/datum/stack_recipe/furniture/door_assembly))
	. += new/datum/stack_recipe/grenade(src)
	. += new/datum/stack_recipe/light(src)
	. += new/datum/stack_recipe/light_small(src)
	. += new/datum/stack_recipe/light_switch(src)
	. += new/datum/stack_recipe/light_switch/windowtint(src)
	. += new/datum/stack_recipe/apc(src)
	. += new/datum/stack_recipe/air_alarm(src)
	. += new/datum/stack_recipe/fire_alarm(src)
	. += new/datum/stack_recipe_list("modular computer frames", create_recipe_list(/datum/stack_recipe/computer))

/decl/material/solid/metal/steel/holographic
	name = "holographic steel"
	uid = "solid_holographic_steel"
	shard_type = SHARD_NONE
	conductive = 0
	hidden_from_codex = TRUE
	value = 0
	exoplanet_rarity = MAT_RARITY_NOWHERE

/decl/material/solid/metal/steel/holographic/get_recipes(reinf_mat)
	return list()

/decl/material/solid/metal/stainlesssteel
	name = "stainless steel"
	uid = "solid_stainless_steel"
	lore_text = "A reflective alloy of steel and chromium. Used for its reflective and sturdy properties."
	wall_support_value = MAT_VALUE_HEAVY
	integrity = 175
	burn_armor = 10
	color = "#b4c4db"
	icon_base = 'icons/turf/walls/solid.dmi'
	icon_reinf = 'icons/turf/walls/reinforced.dmi'
	wall_flags = PAINT_PAINTABLE|PAINT_STRIPABLE|WALL_HAS_EDGES
	use_reinf_state = null
	hitsound = 'sound/weapons/smash.ogg'
	construction_difficulty = MAT_VALUE_VERY_HARD_DIY
	reflectiveness = MAT_VALUE_MIRRORED
	table_icon_base = "solid"
	value = 1.3
	exoplanet_rarity = MAT_RARITY_UNCOMMON
	melting_point = 1800
	dissolves_in = MAT_SOLVENT_SUPER

/decl/material/solid/metal/aluminium
	name = "aluminium"
	uid = "solid_aluminium"
	lore_text = "A low-density ductile metal with a silvery-white sheen."
	integrity = 125
	weight = MAT_VALUE_LIGHT
	icon_base = 'icons/turf/walls/solid.dmi'
	icon_reinf = 'icons/turf/walls/reinforced.dmi'
	wall_flags = PAINT_PAINTABLE|PAINT_STRIPABLE|WALL_HAS_EDGES
	use_reinf_state = null
	color = "#c2e8ec"
	hitsound = 'sound/weapons/smash.ogg'
	taste_description = "metal"
	default_solid_form = /obj/item/stack/material/shiny
	toxicity = 1.8
	melting_point = 660.3 CELSIUS
	boiling_point = 2519 CELSIUS
	fusion_enthalpy = 10700
	latent_heat = 294000
	molar_mass = 0.02698
	gas_specific_heat = 24.2
	solid_density = 2700
	liquid_density = 2375

/decl/material/solid/metal/aluminium/generate_recipes(var/reinforce_material)
	. = ..()
	if(reinforce_material)	//recipes below don't support composite materials
		return
	. += new/datum/stack_recipe/grenade(src)

/decl/material/solid/metal/aluminium/holographic
	name = "holoaluminium"
	uid = "solid_holographic_aluminium"
	shard_type = SHARD_NONE
	conductive = 0
	hidden_from_codex = TRUE
	exoplanet_rarity = MAT_RARITY_NOWHERE

/decl/material/solid/metal/aluminium/holographic/get_recipes(reinf_mat)
	return list()

/decl/material/solid/metal/plasteel
	name = "plasteel"
	codex_name = "plasteel alloy"
	uid = "solid_plasteel"
	lore_text = "An alloy of steel and platinum. When regular high-tensile steel isn't tough enough to get the job done, the smart consumer turns to frankly absurd alloys of steel and platinum."
	integrity = 400
	melting_point = 6000
	icon_base = 'icons/turf/walls/solid.dmi'
	icon_reinf = 'icons/turf/walls/reinforced.dmi'
	wall_flags = PAINT_PAINTABLE|PAINT_STRIPABLE|WALL_HAS_EDGES
	use_reinf_state = null
	color = "#b39696"
	explosion_resistance = 900
	brute_armor = 8
	burn_armor = 10
	hardness = MAT_VALUE_VERY_HARD
	stack_origin_tech = @'{"materials":2}'
	hitsound = 'sound/weapons/smash.ogg'
	value = 1.4
	reflectiveness = MAT_VALUE_MATTE
	default_solid_form = /obj/item/stack/material/reinforced
	exoplanet_rarity = MAT_RARITY_UNCOMMON

/decl/material/solid/metal/plasteel/generate_recipes(var/reinforce_material)
	. = ..()
	if(reinforce_material)	//recipes below don't support composite materials
		return
	. += new/datum/stack_recipe/ai_core(src)
	. += new/datum/stack_recipe/furniture/crate(src)
	. += new/datum/stack_recipe/grip(src)

/decl/material/solid/metal/titanium
	name = "titanium"
	uid = "solid_titanium"
	lore_text = "A light, strong, corrosion-resistant metal. Perfect for cladding high-velocity ballistic supply pods."
	brute_armor = 10
	burn_armor = 8
	integrity = 200
	ore_spread_chance = 20
	weight = MAT_VALUE_LIGHT
	icon_base = 'icons/turf/walls/metal.dmi'
	wall_flags = PAINT_PAINTABLE
	door_icon_base = "metal"
	color = "#a0b3b4"
	icon_reinf = 'icons/turf/walls/reinforced_metal.dmi'
	construction_difficulty = MAT_VALUE_VERY_HARD_DIY
	value = 1.5
	explosion_resistance = 900
	hardness = MAT_VALUE_VERY_HARD
	stack_origin_tech = @'{"materials":2}'
	hitsound = 'sound/weapons/smash.ogg'
	reflectiveness = MAT_VALUE_MATTE
	default_solid_form = /obj/item/stack/material/reinforced
	melting_point = 1668 CELSIUS
	boiling_point = 3287 CELSIUS
	fusion_enthalpy = 14800
	latent_heat = 425000
	molar_mass = 0.04787
	gas_specific_heat = 25.1
	solid_density = 4506
	liquid_density = 4110

/decl/material/solid/metal/titanium/generate_recipes(var/reinforce_material)
	. = ..()
	if(reinforce_material)	//recipes below don't support composite materials
		return
	. += new/datum/stack_recipe/ai_core(src)
	. += new/datum/stack_recipe/furniture/crate(src)
	. += new/datum/stack_recipe/grip(src)

/decl/material/solid/metal/plasteel/ocp
	name = "osmium-carbide plasteel"
	codex_name = null
	uid = "solid_osmium_carbide_plasteel"
	integrity = 200
	melting_point = 12000
	icon_base = 'icons/turf/walls/solid.dmi'
	icon_reinf = 'icons/turf/walls/reinforced.dmi'
	wall_flags = PAINT_PAINTABLE|PAINT_STRIPABLE|WALL_HAS_EDGES
	use_reinf_state = null
	color = "#9bc6f2"
	brute_armor = 4
	burn_armor = 20
	stack_origin_tech = @'{"materials":3}'
	construction_difficulty = MAT_VALUE_VERY_HARD_DIY
	value = 1.8
	exoplanet_rarity = MAT_RARITY_UNCOMMON

/decl/material/solid/metal/osmium
	name = "osmium"
	uid = "solid_osmium"
	lore_text = "An extremely hard form of platinum."
	color = "#6d78b4"
	stack_origin_tech = @'{"materials":5}'
	construction_difficulty = MAT_VALUE_VERY_HARD_DIY
	value = 1.3

/decl/material/solid/metal/platinum
	name = "platinum"
	uid = "solid_platinum"
	lore_text = "A very dense, unreactive, precious metal. Has many industrial uses, particularly as a catalyst."
	color = "#fcffdd"
	weight = MAT_VALUE_VERY_HEAVY
	wall_support_value = MAT_VALUE_VERY_HEAVY
	stack_origin_tech = @'{"materials":2}'
	ore_compresses_to = /decl/material/solid/metal/osmium
	ore_result_amount = 5
	ore_spread_chance = 10
	ore_name = "raw platinum"
	ore_scan_icon = "mineral_rare"
	ore_icon_overlay = "shiny"
	value = 1.5
	sparse_material_weight = 8
	rich_material_weight = 10
	ore_type_value = ORE_EXOTIC
	ore_data_value = 4

/decl/material/solid/metal/iron
	name = "iron"
	uid = "solid_iron"
	lore_text = "A ubiquitous, very common metal. The epitaph of stars and the primary ingredient in Earth's core."
	color = "#5c5454"
	hitsound = 'sound/weapons/smash.ogg'
	construction_difficulty = MAT_VALUE_NORMAL_DIY
	reflectiveness = MAT_VALUE_MATTE
	taste_description = "metal"
	neutron_interactions = list(
		"slow" = list(
			INTERACTION_SCATTER = 10,
			INTERACTION_ABSORPTION = 2
		),
		"fast" = list(
			INTERACTION_SCATTER = 20,
			INTERACTION_ABSORPTION = 0.003
		)
	)
	melting_point = 1538 CELSIUS
	boiling_point = 2862 CELSIUS
	fusion_enthalpy = 13800
	latent_heat = 340000
	molar_mass = 0.05585
	gas_specific_heat = 25.1
	solid_density = 7874
	liquid_density = 6980

/decl/material/solid/metal/iron/affect_ingest(var/mob/living/M, var/removed, var/datum/reagents/holder)
	if(M.HasTrait(/decl/trait/metabolically_inert))
		return

	M.add_chemical_effect(CE_BLOODRESTORE, 8 * removed)

/decl/material/solid/metal/tin
	name = "tin"
	uid = "solid_tin"
	lore_text = "A soft metal that can be cut without much force. Used in many alloys."
	color = "#c5c5a8"
	hardness = MAT_VALUE_SOFT + 10
	construction_difficulty = MAT_VALUE_EASY_DIY
	reflectiveness = MAT_VALUE_MATTE
	toxicity = 3.125
	melting_point = 505.08
	boiling_point = 2875
	molar_mass = 0.11871
	liquid_density = 6990
	solid_density = 7289
	latent_heat = 296100
	fusion_enthalpy = 7030
	gas_specific_heat = 27.112

/decl/material/solid/metal/lead
	name = "lead"
	uid = "solid_lead"
	lore_text = "A very soft, heavy and poisonous metal. You probably shouldn't lick it."
	color = "#3f3f4d"
	ore_spread_chance = 20
	hardness = MAT_VALUE_SOFT
	construction_difficulty = MAT_VALUE_NORMAL_DIY
	reflectiveness = MAT_VALUE_MATTE
	toxicity = 1.35
	taste_description = "metallic sugar"
	toxicity = 1

/decl/material/solid/metal/zinc
	name = "zinc"
	uid = "solid_zinc"
	lore_text = "A dull-looking metal with some use in alloying."
	ore_spread_chance = 20
	color = "#92aae4"
	construction_difficulty = MAT_VALUE_NORMAL_DIY
	reflectiveness = MAT_VALUE_MATTE
	dissolves_in = MAT_SOLVENT_MILD
	dissolves_into = list(/decl/material/gas/hydrogen=1, /decl/material/solid/slag=1)
	dissolve_sound = null
	dissolve_message = null

/decl/material/solid/metal/chromium
	name = "chromium"
	uid = "solid_chromium"
	lore_text = "A heavy metal with near perfect reflectiveness. Used in stainless alloys."
	color = "#dadada"
	integrity = 200
	burn_armor = 15 // Strong against laser weaponry, but not as good as OCP.
	melting_point = 6000
	icon_base = 'icons/turf/walls/solid.dmi'
	icon_reinf = 'icons/turf/walls/reinforced.dmi'
	wall_flags = PAINT_PAINTABLE|PAINT_STRIPABLE|WALL_HAS_EDGES
	use_reinf_state = null
	value = 1.5
	weight = MAT_VALUE_VERY_HEAVY
	hardness = MAT_VALUE_HARD + 10
	construction_difficulty = MAT_VALUE_VERY_HARD_DIY
	reflectiveness = MAT_VALUE_MIRRORED

// Adminspawn only, do not let anyone get this.
/decl/material/solid/metal/alienalloy
	name = "dense alloy"
	uid = "solid_alienalloy"
	color = "#6c7364"
	integrity = 1200
	melting_point = 6000       // Hull plating.
	explosion_resistance = 900 // Hull plating.
	hardness = 500
	weight = MAT_VALUE_VERY_HEAVY
	wall_support_value = MAT_VALUE_VERY_HEAVY
	hidden_from_codex = TRUE
	value = 3
	default_solid_form = /obj/item/stack/material/cubes
	exoplanet_rarity = MAT_RARITY_NOWHERE

// Likewise.
/decl/material/solid/metal/alienalloy/elevatorium
	name = "elevator panelling"
	uid = "solid_elevator"
	color = "#666666"
	hidden_from_codex = TRUE
	default_solid_form = /obj/item/stack/material/sheet
	exoplanet_rarity = MAT_RARITY_NOWHERE

/decl/material/solid/metal/tungsten
	name = "tungsten"
	uid = "solid_tungsten"
	lore_text = "A chemical element, and a strong oxidising agent."
	weight = MAT_VALUE_VERY_HEAVY
	taste_mult = 0 //no taste
	color = "#8a91a1"
	value = 0.5
	ore_spread_chance = 20
	melting_point = 3695 CELSIUS
	boiling_point = 5825 CELSIUS
	fusion_enthalpy = 824000
	latent_heat = 335000
	molar_mass = 0.18385
	gas_specific_heat = 24.8
	solid_density = 19250
	liquid_density = 17600

/decl/material/solid/metal/inconel
	name = "inconel"
	uid = "inconel"
	color = "#7197c5"
	value = 1.2
	weight = MAT_VALUE_HEAVY
	hardness = MAT_VALUE_HARD
	construction_difficulty = MAT_VALUE_HARD_DIY
	dissolves_in = MAT_SOLVENT_SUPER
	melting_point = 2575
	boiling_point = 3000
	solid_density = 8200

/decl/material/solid/metal/beryllium
	name = "beryllium"
	uid = "beryllium"
	lore_text = "A rare, lightweight metal with a pale silver sheen, known for its incredible strength and high melting point."
	mechanics_text = "Handling beryllium can be dangerous without proper protection, as its dust is toxic."
	weight = MAT_VALUE_LIGHT
	color = "#74b986"
	taste_description = "sticky metal"
	default_solid_form = /obj/item/stack/material/shiny
	toxicity = 31.25
	neutron_interactions = list(
		"slow" = list(
			INTERACTION_SCATTER = 6,
			INTERACTION_ABSORPTION = 2
		),
		"fast" = list(
			INTERACTION_SCATTER = 6,
			INTERACTION_ABSORPTION = 0.003
		)
	)

/decl/material/solid/metal/rare_metals
	name = "rare metals"
	uid = "rare_metals"
	lore_text = "A mixture of many, many rare metals."
	weight = MAT_VALUE_VERY_LIGHT
	hardness = MAT_VALUE_FLEXIBLE
	reflectiveness = MAT_VALUE_SHINY
	neutron_interactions = list(
		"slow" = list(
			INTERACTION_SCATTER = 2,
			INTERACTION_ABSORPTION = 254000
		),
		"fast" = list(
			INTERACTION_SCATTER = 2,
			INTERACTION_ABSORPTION = 25400
		)
	)
	absorption_products = list(
		/decl/material/solid/boron = 0.5,
		/decl/material/gas/helium = 0.5
	)
	default_solid_form = /obj/item/stack/material/shiny
	color = "#af6161"
	liquid_density = 2800
	solid_density = 2989
	latent_heat = 332700
	gas_specific_heat = 25.52
	melting_point = 1814
	boiling_point = 3109