/datum/job/laboratories
	abstract_type = /datum/job/laboratories
	department_types = list(/decl/department/laboratories)
	total_positions = 0
	spawn_positions = 0
	supervisors = "administration"
	selection_color = "#1a718b"
	guestbanned = 1
	allowed_branches = list(
		/datum/mil_branch/civ
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ
		)
	min_skill = list(
		SKILL_LITERACY    = SKILL_ADEPT
	)
	skill_points = 35
	access = list(
		access_robotics,
		access_tox,
		access_tox_storage,
		access_research,
		access_xenobiology,
		access_xenoarch,
		access_hydroponics,
		access_lab_alpha
	)
	minimal_access = list(
		access_tox,
		access_tox_storage,
		access_research,
		access_xenoarch,
		access_xenobiology,
		access_hydroponics,
		access_lab_alpha
	)
	max_skill = list(
		SKILL_MEDICAL    = SKILL_EXPERT,
		SKILL_ANATOMY   = SKILL_EXPERT
	)

/datum/job/laboratories/lod
	title = "LO Director"
	supervisors = "the CEO"
	total_positions = 1
	spawn_positions = 1
	selection_color = "#138baf"
	skill_points = 45
	outfit_type = /decl/hierarchy/outfit/job/science/rd
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/science/rd/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/med/o5
		)
	access = list(
		access_medical,
		access_medical_equip,
		access_chemistry,
		access_surgery,
		access_rd,
		access_bridge,
		access_tox,
		access_morgue,
		access_tox_storage,
		access_sec_doors,
		access_heads,
		access_research,
		access_robotics,
		access_xenobiology,
		access_ai_upload,
		access_change_ids,
		access_tech_storage,
		access_RC_announce,
		access_keycard_auth,
		access_tcomsat,
		access_gateway,
		access_xenoarch,
		access_network,
		access_lab_alpha,
		access_lab_bravo,
		access_lab_charlie
	)
	minimal_access = list(
		access_medical,
		access_medical_equip,
		access_surgery,
		access_chemistry,
		access_rd,
		access_bridge,
		access_tox,
		access_morgue,
		access_tox_storage,
		access_teleporter,
		access_sec_doors,
		access_heads,
		access_research,
		access_robotics,
		access_xenobiology,
		access_ai_upload,
		access_change_ids,
		access_tech_storage,
		access_RC_announce,
		access_keycard_auth,
		access_tcomsat,
		access_gateway,
		access_xenoarch,
		access_network,
		access_lab_alpha,
		access_lab_bravo,
		access_lab_charlie
	)
	required_whitelists = list(/decl/whitelist/command_executive, /decl/whitelist/medical_high)
	min_skill = list(
		SKILL_SCIENCE = SKILL_EXPERT,
		SKILL_MEDICAL = SKILL_EXPERT,
		SKILL_ANATOMY = SKILL_EXPERT,
		SKILL_LITERACY    = SKILL_ADEPT,
		SKILL_FINANCE = SKILL_ADEPT,
		SKILL_CHEMISTRY = SKILL_ADEPT,
		SKILL_DEVICES = SKILL_ADEPT
	)
	max_skill = list(
		SKILL_MEDICAL    = SKILL_MAX,
		SKILL_ANATOMY   = SKILL_MAX,
		SKILL_CHEMISTRY = SKILL_MAX,
		SKILL_SCIENCE = SKILL_MAX,
		SKILL_DEVICES = SKILL_MAX
	)

/datum/job/laboratories/load
	title = "LO Assistant Director"
	supervisors = "the Laboratory Operations Director"
	total_positions = 1
	spawn_positions = 1
	selection_color = "#1887a8"
	skill_points = 40
	outfit_type = /decl/hierarchy/outfit/job/science/rd
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/science/rd/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/med/o4
		)
	access = list(
		access_medical,
		access_medical_equip,
		access_chemistry,
		access_surgery,
		access_rd,
		access_bridge,
		access_tox,
		access_morgue,
		access_tox_storage,
		access_heads,
		access_research,
		access_robotics,
		access_xenobiology,
		access_tech_storage,
		access_RC_announce,
		access_xenoarch,
		access_network,
		access_lab_alpha,
		access_lab_bravo,
		access_lab_charlie
	)
	minimal_access = list(
		access_medical,
		access_medical_equip,
		access_chemistry,
		access_surgery,
		access_rd,
		access_bridge,
		access_tox,
		access_morgue,
		access_tox_storage,
		access_heads,
		access_research,
		access_robotics,
		access_xenobiology,
		access_tech_storage,
		access_RC_announce,
		access_xenoarch,
		access_network,
		access_lab_alpha,
		access_lab_bravo,
		access_lab_charlie
	)
	required_whitelists = list(/decl/whitelist/medical_high)
	min_skill = list(
		SKILL_SCIENCE = SKILL_ADEPT,
		SKILL_MEDICAL = SKILL_ADEPT,
		SKILL_ANATOMY = SKILL_ADEPT,
		SKILL_LITERACY    = SKILL_ADEPT,
		SKILL_FINANCE = SKILL_BASIC,
		SKILL_CHEMISTRY = SKILL_ADEPT,
		SKILL_DEVICES = SKILL_BASIC
	)
	max_skill = list(
		SKILL_MEDICAL    = SKILL_EXPERT,
		SKILL_ANATOMY   = SKILL_EXPERT,
		SKILL_CHEMISTRY = SKILL_EXPERT,
		SKILL_SCIENCE = SKILL_EXPERT,
		SKILL_DEVICES = SKILL_EXPERT
	)

/datum/job/laboratories/pps
	title = "Particle Physics Specialist"
	supervisors = "the Laboratory Operations Director"
	total_positions = 3
	spawn_positions = 3
	skill_points = 45
	outfit_type = /decl/hierarchy/outfit/job/science/scientist
	required_whitelists = list(/decl/whitelist/engineering_high)
	min_skill = list(
		SKILL_SCIENCE = SKILL_ADEPT,
		SKILL_LITERACY    = SKILL_ADEPT,
		SKILL_FINANCE = SKILL_BASIC,
		SKILL_DEVICES = SKILL_ADEPT,
		SKILL_ELECTRICAL = SKILL_ADEPT,
		SKILL_CHEMISTRY = SKILL_ADEPT,
		SKILL_ATMOS = SKILL_EXPERT,
		SKILL_ENGINES = SKILL_ADEPT
	)
	access = list(
		access_medical,
		access_chemistry,
		access_tox,
		access_tox_storage,
		access_research,
		access_robotics,
		access_xenobiology,
		access_tech_storage,
		access_xenoarch,
		access_lab_alpha,
		access_lab_bravo,
		access_lab_charlie,
		access_engine,
		access_engine_equip,
		access_atmospherics
	)
	minimal_access = list(
		access_medical,
		access_chemistry,
		access_tox,
		access_tox_storage,
		access_research,
		access_robotics,
		access_xenobiology,
		access_tech_storage,
		access_xenoarch,
		access_lab_alpha,
		access_lab_bravo,
		access_lab_charlie,
		access_engine,
		access_engine_equip,
		access_atmospherics
	)

/datum/job/laboratories/ggs
	title = "LO Genetics Specialist"
	supervisors = "the Laboratory Operations Director"
	total_positions = 2
	spawn_positions = 2
	skill_points = 45
	outfit_type = /decl/hierarchy/outfit/job/science/scientist
	alt_titles = list(
		"LO Emergency Physician",
		"LO ICU Expert",
		"LO Anaesthesiologist",
		"LO General Surgeon",
		"LO Therapist"
	)
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/science/scientist/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/med/o2,
		/datum/mil_rank/army/med/o3
		)
	access = list(
		access_medical,
		access_medical_equip,
		access_morgue,
		access_surgery,
		access_chemistry,
		access_virology,
		access_eva,
		access_maint_tunnels,
		access_external_airlocks,
		access_psychiatrist,
		access_lab_alpha,
		access_lab_bravo,
		access_lab_charlie
	)
	minimal_access = list(
		access_medical,
		access_medical_equip,
		access_surgery,
		access_morgue,
		access_chemistry,
		access_eva,
		access_maint_tunnels,
		access_external_airlocks,
		access_lab_alpha,
		access_lab_bravo,
		access_lab_charlie
	)
	required_whitelists = list(/decl/whitelist/medical_high)
	min_skill = list(
		SKILL_SCIENCE = SKILL_ADEPT,
		SKILL_LITERACY    = SKILL_ADEPT,
		SKILL_FINANCE = SKILL_BASIC,
		SKILL_DEVICES = SKILL_ADEPT,
		SKILL_MECH = SKILL_BASIC,
		SKILL_MEDICAL = SKILL_ADEPT,
		SKILL_CHEMISTRY = SKILL_ADEPT,
		SKILL_ANATOMY = SKILL_ADEPT,
	)
	max_skill = list(
		SKILL_MEDICAL    = SKILL_MAX,
		SKILL_ANATOMY   = SKILL_MAX,
		SKILL_CHEMISTRY = SKILL_MAX,
		SKILL_SCIENCE = SKILL_MAX,
		SKILL_DEVICES = SKILL_MAX
	)

/datum/job/laboratories/los
	title = "LO Specialist"
	supervisors = "the Laboratory Operations Director"
	total_positions = 5
	spawn_positions = 5
	skill_points = 40
	outfit_type = /decl/hierarchy/outfit/job/science/scientist
	alt_titles = list(
		"LO Surface Scout",
		"LO Manufacturing Specialist",
		"LO Chemistry Specialist",
		"LO Medical Resident",
		"LO Medical Doctor",
		"LO	Research Specialist"
	)
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/science/scientist/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/med/o1,
		/datum/mil_rank/army/med/o2,
		/datum/mil_rank/army/med/o3
		)
	access = list(
		access_medical,
		access_medical_equip,
		access_morgue,
		access_surgery,
		access_chemistry,
		access_virology,
		access_eva,
		access_maint_tunnels,
		access_external_airlocks,
		access_psychiatrist,
		access_lab_alpha,
		access_lab_bravo
	)
	minimal_access = list(
		access_medical,
		access_medical_equip,
		access_surgery,
		access_morgue,
		access_eva,
		access_maint_tunnels,
		access_external_airlocks,
		access_lab_alpha,
		access_lab_bravo
	)
	required_whitelists = list(/decl/whitelist/medical_low, /decl/whitelist/engineering_low)
	min_skill = list(
		SKILL_SCIENCE = SKILL_ADEPT,
		SKILL_LITERACY    = SKILL_ADEPT,
		SKILL_FINANCE = SKILL_BASIC,
		SKILL_DEVICES = SKILL_ADEPT,
		SKILL_MECH = SKILL_BASIC,
		SKILL_MEDICAL = SKILL_BASIC,
		SKILL_CHEMISTRY = SKILL_ADEPT,
		SKILL_ANATOMY = SKILL_BASIC,
		SKILL_CONSTRUCTION = SKILL_BASIC,
		SKILL_ELECTRICAL = SKILL_BASIC
	)
	max_skill = list(
		SKILL_MEDICAL    = SKILL_EXPERT,
		SKILL_ANATOMY   = SKILL_EXPERT,
		SKILL_CHEMISTRY = SKILL_EXPERT,
		SKILL_SCIENCE = SKILL_EXPERT,
		SKILL_DEVICES = SKILL_EXPERT,
		SKILL_MECH = SKILL_EXPERT
	)

/datum/job/laboratories/loa
	title = "LO Assistant"
	supervisors = "the Laboratory Operations Director"
	total_positions = 3
	spawn_positions = 3
	outfit_type = /decl/hierarchy/outfit/job/science/scientist
	alt_titles = list(
		"LO Medical Intern",
		"LO Medical Nurse",
		"LO Candidate",
		"LO ICU Nurse"
	)
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/science/science_assistant/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/e1,
		/datum/mil_rank/army/e2,
		/datum/mil_rank/army/med/e3,
		/datum/mil_rank/army/med/e4
		)
	access = list(
		access_medical,
		access_medical_equip,
		access_morgue,
		access_surgery,
		access_chemistry,
		access_virology,
		access_maint_tunnels,
		access_lab_alpha
	)
	minimal_access = list(
		access_medical,
		access_medical_equip,
		access_morgue,
		access_maint_tunnels,
		access_lab_alpha
	)
	min_skill = list(
		SKILL_SCIENCE = SKILL_BASIC,
		SKILL_LITERACY    = SKILL_BASIC,
		SKILL_DEVICES = SKILL_BASIC,
		SKILL_MEDICAL = SKILL_BASIC,
		SKILL_CHEMISTRY = SKILL_BASIC,
		SKILL_ANATOMY = SKILL_BASIC
	)