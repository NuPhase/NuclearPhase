/datum/job/reactor_operations
	abstract_type = /datum/job/reactor_operations
	department_types = list(/decl/department/reactor_operations)
	total_positions = 1
	spawn_positions = 1
	supervisors = "administration"
	selection_color = "#adaf14"
	guestbanned = 1
	allowed_branches = list(
		/datum/mil_branch/civ
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ
		)
	min_skill = list(
		SKILL_LITERACY    = SKILL_ADEPT,
		SKILL_CONSTRUCTION = SKILL_ADEPT,
		SKILL_ELECTRICAL = SKILL_ADEPT,
		SKILL_ATMOS = SKILL_ADEPT,
		SKILL_DEVICES = SKILL_ADEPT,
		SKILL_ENGINES = SKILL_ADEPT,
		SKILL_FITNESS  = SKILL_BASIC,
		SKILL_STRENGTH = SKILL_BASIC
	)
	max_skill = list(
		SKILL_CONSTRUCTION = SKILL_MAX,
		SKILL_ELECTRICAL   = SKILL_MAX,
		SKILL_ATMOS        = SKILL_MAX,
		SKILL_ENGINES      = SKILL_MAX,
		SKILL_COMPUTER  = SKILL_MAX,
		SKILL_DEVICES  = SKILL_MAX
	)
	skill_points = 34
	access = list(
		access_eva,
		access_engine,
		access_engine_equip,
		access_tech_storage,
		access_maint_tunnels,
		access_external_airlocks,
		access_construction,
		access_atmospherics,
		access_emergency_storage
	)
	minimal_access = list(
		access_eva,
		access_engine,
		access_engine_equip,
		access_tech_storage,
		access_maint_tunnels,
		access_external_airlocks,
		access_construction,
		access_atmospherics,
		access_emergency_storage
	)

/datum/job/reactor_operations/rod
	title = "RO Director"
	head_position = 1
	supervisors = "the CEO"
	selection_color = "#d5d82d"
	outfit_type = /decl/hierarchy/outfit/job/rod
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/rod/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/eng/o5
		)
	access = list(
		access_engine,
		access_engine_equip,
		access_tech_storage,
		access_maint_tunnels,
		access_heads,
		access_teleporter,
		access_external_airlocks,
		access_atmospherics,
		access_emergency_storage,
		access_eva,
		access_bridge,
		access_construction,
		access_sec_doors,
		access_ce,
		access_RC_announce,
		access_keycard_auth,
		access_tcomsat,
		access_ai_upload
	)
	minimal_access = list(
		access_engine,
		access_engine_equip,
		access_tech_storage,
		access_maint_tunnels,
		access_heads,
		access_teleporter,
		access_external_airlocks,
		access_atmospherics,
		access_emergency_storage,
		access_eva,
		access_bridge,
		access_construction,
		access_sec_doors,
		access_ce,
		access_RC_announce,
		access_keycard_auth,
		access_tcomsat,
		access_ai_upload
	)
	skill_points = 43
	required_whitelists = list(/decl/whitelist/command_executive, /decl/whitelist/engineering_high)
	description = "You are the literal head of the shelter's engineering team. Your responsibilities are in making sure the shelter keeps running in perfect order."
	goals = list(
		"Assign your subordinates to important tasks.",
		"Make sure the reactor stays operational.",
		"Handle requests from other departmemnts and coordinate your staff."
	)

/datum/job/reactor_operations/road
	title = "RO Assistant Director"
	head_position = 1
	supervisors = "the Reactor Operations Director"
	selection_color = "#d5d82d"
	outfit_type = /decl/hierarchy/outfit/job/rod/assistant
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/rod/assistant/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/eng/o4
		)
	access = list(
		access_engine,
		access_engine_equip,
		access_tech_storage,
		access_maint_tunnels,
		access_heads,
		access_teleporter,
		access_external_airlocks,
		access_atmospherics,
		access_emergency_storage,
		access_eva,
		access_bridge,
		access_construction,
		access_sec_doors,
		access_ce,
		access_RC_announce,
		access_keycard_auth,
		access_tcomsat,
		access_ai_upload
	)
	minimal_access = list(
		access_engine,
		access_engine_equip,
		access_tech_storage,
		access_maint_tunnels,
		access_heads,
		access_teleporter,
		access_external_airlocks,
		access_atmospherics,
		access_emergency_storage,
		access_eva,
		access_bridge,
		access_construction,
		access_sec_doors,
		access_ce,
		access_RC_announce,
		access_keycard_auth,
		access_tcomsat,
		access_ai_upload
	)
	skill_points = 40
	required_whitelists = list(/decl/whitelist/engineering_high)
	description = "You are the second head of the shelter's engineering team. You're responsible for assisting the director in running the RO team, and replacing them when absent."
	goals = list(
		"Assist the Reactor Operations Director",
		"Assign your subordinates to important tasks.",
		"Make sure the reactor stays operational.",
		"Handle requests from other departmemnts and coordinate your staff."
	)

/datum/job/reactor_operations/rce
	title = "RO Chief Engineer"
	head_position = 1
	supervisors = "the Reactor Operations Director or their assistant"
	selection_color = "#c8ca2a"
	outfit_type = /decl/hierarchy/outfit/job/engineering/chief_engineer
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/engineering/chief_engineer/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/eng/o2,
		/datum/mil_rank/army/eng/o3
		)
	skill_points = 43
	required_whitelists = list(/decl/whitelist/engineering_high)
	description = "You are the first shoulder of the Reactor Operations team. You're responsible for keeping the 'software' side of the department running. Your subordinates control the reactor, the power grid and make sure everything is calibrated to work efficiently and safely."
	goals = list(
		"Coordinate with the Reactor Maintenance Director to keep the reactor running.",
		"Direct your subordinates to operate engineering systems: the reactor, electrical and climate control."
	)

/datum/job/reactor_operations/rmd
	title = "RO Maintenance Director"
	head_position = 1
	supervisors = "the Reactor Operations Director or their assistant"
	selection_color = "#c8ca2a"
	outfit_type = /decl/hierarchy/outfit/job/engineering/rmd
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/engineering/rmd/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/eng/o1
		)
	skill_points = 40
	required_whitelists = list(/decl/whitelist/engineering_low)
	description = "You are the second shoulder of the Reactor Operations team. You're responsible for keeping the 'hardware' side of the department running. Your subordinates repair machinery, fix leaks and power outages, as well as other complex technical issues."
	goals = list(
		"Coordinate with the Reactor Chief Engineer to keep the reactor running.",
		"Direct your subordinates to maintain engineering systems: the reactor, electrical and climate control.",
		"Handle requests from the shelter to direct your repair crews."
	)

/datum/job/reactor_operations/ros
	title = "RO Specialist"
	total_positions = 10
	spawn_positions = 10
	supervisors = "the Reactor Chief Engineer"
	outfit_type = /decl/hierarchy/outfit/job/engineering/ros
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/engineering/ros/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/eng/e3,
		/datum/mil_rank/army/eng/e4,
		/datum/mil_rank/army/eng/e5,
		/datum/mil_rank/army/eng/e6
		)
	skill_points = 38
	required_whitelists = list(/decl/whitelist/engineering_low)
	description = "You are one of many legs of the Reactor Operations team. You operate the facility's systems."
	goals = list(
		"Keep the reactor running.",
		"Refuel the backup generators.",
		"Communicate with Site Maintenance Technicians about ongoing technical issues.",
		"Handle service outage requests."
	)

/datum/job/reactor_operations/sme
	title = "Site Maintenance Engineer"
	total_positions = 10
	spawn_positions = 10
	supervisors = "the Chief Architect, Laboratory Operations Director and Reactor Maintenance Director"
	outfit_type = /decl/hierarchy/outfit/job/engineering/engineer
	access = list(
		access_eva,
		access_tech_storage,
		access_maint_tunnels,
		access_external_airlocks,
		access_construction,
		access_engine,
		access_emergency_storage,
		access_lab_alpha
	)
	minimal_access = list(
		access_eva,
		access_tech_storage,
		access_maint_tunnels,
		access_external_airlocks,
		access_construction,
		access_engine,
		access_emergency_storage,
		access_lab_alpha
	)
	allowed_branches = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army = /decl/hierarchy/outfit/job/engineering/engineer/saf
	)
	allowed_ranks = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/army/e1,
		/datum/mil_rank/army/e2,
		/datum/mil_rank/army/e3,
		/datum/mil_rank/army/e4
		)
	skill_points = 35
	min_skill = list(
		SKILL_LITERACY = SKILL_ADEPT,
		SKILL_CONSTRUCTION = SKILL_ADEPT,
		SKILL_DEVICES = SKILL_ADEPT,
		SKILL_FITNESS  = SKILL_BASIC,
		SKILL_STRENGTH = SKILL_BASIC,
		SKILL_ELECTRICAL = SKILL_BASIC,
		SKILL_ATMOS = SKILL_BASIC
	)
	description = "You are the backbone of the facility's technical systems."
	goals = list(
		"Repair broken equipment and machinery.",
		"Coordinate with the Reactor Operations team.",
		"Assist other departments when no other work is available."
	)