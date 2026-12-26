/decl/chemical_reaction/diborane
	name = "Diborane"
	result = /decl/material/gas/diborane
	required_reagents = list(/decl/material/solid/sodium = 1, /decl/material/gas/hydrogen = 2, /decl/material/solid/iodine = 1, /decl/material/solid/boron = 1)
	catalysts = list(/decl/material/gas/hydrogen = 2)
	mix_message = "A barely distinguishable vapor begins to form."
	result_amount = 3

/decl/chemical_reaction/hydrazine
	name = "Hydrazine"
	result = /decl/material/liquid/fuel/hydrazine
	required_reagents = list(/decl/material/gas/ammonia = 2, /decl/material/liquid/acid/hydrogen_peroxide = 1)
	result_amount = 1

/decl/chemical_reaction/biodiesel
	name = "Biodiesel"
	result = /decl/material/liquid/biodiesel
	required_reagents = list(/decl/material/liquid/nutriment/cornoil = 5, /decl/material/liquid/ethanol = 1)
	catalysts = list(/decl/material/solid/potash = 10)
	result_amount = 5

/decl/chemical_reaction/methanol
	name = "Methanol"
	result = /decl/material/liquid/methanol
	required_reagents = list(/decl/material/gas/carbon_monoxide = 35.5, /decl/material/gas/hydrogen = 57)
	catalysts = list(/decl/material/solid/metal/copper = 10)
	result_amount = 1
	minimum_temperature = 543
	minimum_pressure = 5000

/decl/chemical_reaction/trinitrotoluene
	name = "Trinitrotoluene"
	result = /decl/material/solid/trinitrotoluene
	required_reagents = list(/decl/material/liquid/btx = 2, /decl/material/liquid/acid = 1, /decl/material/liquid/acid/nitric = 1)
	result_amount = 1
	minimum_temperature = 41 CELSIUS