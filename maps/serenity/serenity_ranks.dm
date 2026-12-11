/datum/job/submap
	branch = /datum/mil_branch/civ
	rank =   /datum/mil_rank/civ/civ
	allowed_branches = list(/datum/mil_branch/civ)
	allowed_ranks = list(/datum/mil_rank/civ/civ)
	required_language = null

/datum/map/serenity
	branch_types = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army
	)

	spawn_branch_types = list(
		/datum/mil_branch/civ,
		/datum/mil_branch/army
	)

/*
 *  Branches
 *  ========
 */


/datum/mil_branch/army
	name = "Sirius Armed Forces"
	name_short = "SAF"

	rank_types = list(
		/datum/mil_rank/army/e1,
		/datum/mil_rank/army/e2,
		/datum/mil_rank/army/e3,
		/datum/mil_rank/army/e4,
		/datum/mil_rank/army/e5,
		/datum/mil_rank/army/e6,
		/datum/mil_rank/army/e7,
		/datum/mil_rank/army/o1,
		/datum/mil_rank/army/o2,
		/datum/mil_rank/army/o3,
		/datum/mil_rank/army/o4,
		/datum/mil_rank/army/o5,
		/datum/mil_rank/army/o6,
		/datum/mil_rank/army/o7,
		/datum/mil_rank/army/o8,
		/datum/mil_rank/army/o9,
		/datum/mil_rank/army/eng/e3,
		/datum/mil_rank/army/eng/e4,
		/datum/mil_rank/army/eng/e5,
		/datum/mil_rank/army/eng/e6,
		/datum/mil_rank/army/eng/e7,
		/datum/mil_rank/army/eng/o1,
		/datum/mil_rank/army/eng/o2,
		/datum/mil_rank/army/eng/o3,
		/datum/mil_rank/army/eng/o4,
		/datum/mil_rank/army/eng/o5,
		/datum/mil_rank/army/med/e3,
		/datum/mil_rank/army/med/e4,
		/datum/mil_rank/army/med/e5,
		/datum/mil_rank/army/med/e6,
		/datum/mil_rank/army/med/e7,
		/datum/mil_rank/army/med/o1,
		/datum/mil_rank/army/med/o2,
		/datum/mil_rank/army/med/o3,
		/datum/mil_rank/army/med/o4,
		/datum/mil_rank/army/med/o5,
		/datum/mil_rank/army/mp/e3,
		/datum/mil_rank/army/mp/e4,
		/datum/mil_rank/army/mp/e5,
		/datum/mil_rank/army/mp/e6,
		/datum/mil_rank/army/mp/e7
	)

	spawn_rank_types = list(
		/datum/mil_rank/army/e1,
		/datum/mil_rank/army/e2,
		/datum/mil_rank/army/e3,
		/datum/mil_rank/army/e4,
		/datum/mil_rank/army/e5,
		/datum/mil_rank/army/e6,
		/datum/mil_rank/army/o1,
		/datum/mil_rank/army/o2,
		/datum/mil_rank/army/o3,
		/datum/mil_rank/army/o4,
		/datum/mil_rank/army/o5,
		/datum/mil_rank/army/o6,
		/datum/mil_rank/army/eng/e3,
		/datum/mil_rank/army/eng/e4,
		/datum/mil_rank/army/eng/e5,
		/datum/mil_rank/army/eng/e6,
		/datum/mil_rank/army/eng/e7,
		/datum/mil_rank/army/eng/o1,
		/datum/mil_rank/army/eng/o2,
		/datum/mil_rank/army/eng/o3,
		/datum/mil_rank/army/eng/o4,
		/datum/mil_rank/army/eng/o5,
		/datum/mil_rank/army/med/e3,
		/datum/mil_rank/army/med/e4,
		/datum/mil_rank/army/med/e5,
		/datum/mil_rank/army/med/e6,
		/datum/mil_rank/army/med/e7,
		/datum/mil_rank/army/med/o1,
		/datum/mil_rank/army/med/o2,
		/datum/mil_rank/army/med/o3,
		/datum/mil_rank/army/med/o4,
		/datum/mil_rank/army/med/o5,
		/datum/mil_rank/army/mp/e3,
		/datum/mil_rank/army/mp/e4,
		/datum/mil_rank/army/mp/e5,
		/datum/mil_rank/army/mp/e6,
		/datum/mil_rank/army/mp/e7
	)


/datum/mil_branch/civ
	name = "Civilian"


	rank_types = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/civ/synth
	)

	spawn_rank_types = list(
		/datum/mil_rank/civ/civ,
		/datum/mil_rank/civ/synth
	)

/*
 *  Army
 *  ====
 */
/datum/mil_rank/army/e1
	name = "Recruit"
	name_short = "Rct"
	accessory = list(/obj/item/clothing/accessory/rank/army)
	sort_order = 1

/datum/mil_rank/army/e2
	name = "Specialist Trainee"
	name_short = "SpcT"
	accessory = list(/obj/item/clothing/accessory/rank/army/e2)
	sort_order = 2

/datum/mil_rank/army/e3
	name = "Junior Specialist"
	name_short = "JSpc"
	accessory = list(/obj/item/clothing/accessory/rank/army/e3)
	sort_order = 3

/datum/mil_rank/army/eng/e3
	name = "Junior Reactor Technician"
	name_short = "JROT"
	accessory = list(/obj/item/clothing/accessory/rank/army/eng)
	sort_order = 3

/datum/mil_rank/army/med/e3
	name = "Junior Medical Technician"
	name_short = "JMT"
	accessory = list(/obj/item/clothing/accessory/rank/army/med)
	sort_order = 3

/datum/mil_rank/army/mp/e3
	name = "Junior Military Policeman"
	name_short = "JMP"
	accessory = list(/obj/item/clothing/accessory/rank/army/mp)
	sort_order = 3

/datum/mil_rank/army/e4
	name = "Specialist Second Class"
	name_short = "Spc2C"
	accessory = list (/obj/item/clothing/accessory/rank/army/e4)
	sort_order = 4

/datum/mil_rank/army/eng/e4
	name = "Reactor Technician Second Class"
	name_short = "ROT2C"
	accessory = list (/obj/item/clothing/accessory/rank/army/eng/e4)
	sort_order = 4

/datum/mil_rank/army/med/e4
	name = "Medical Technician Second Class"
	name_short = "MT2C"
	accessory = list(/obj/item/clothing/accessory/rank/army/med/e4)
	sort_order = 7

/datum/mil_rank/army/mp/e4
	name = "Military Policeman Second Class"
	name_short = "MP2C"
	accessory = list (/obj/item/clothing/accessory/rank/army/mp/e4)
	sort_order = 4

/datum/mil_rank/army/e5
	name = "Specialist First Class"
	name_short = "Spc1C"
	accessory = list(/obj/item/clothing/accessory/rank/army/e5)
	sort_order = 5

/datum/mil_rank/army/eng/e5
	name = "Reactor Technician First Class"
	name_short = "ROT1C"
	accessory = list(/obj/item/clothing/accessory/rank/army/eng/e5)
	sort_order = 5

/datum/mil_rank/army/med/e5
	name = "Medical Technician First Class"
	name_short = "MT1C"
	accessory = list(/obj/item/clothing/accessory/rank/army/med/e5)
	sort_order = 5

/datum/mil_rank/army/mp/e5
	name = "Military Policeman First Class"
	name_short = "MP1C"
	accessory = list(/obj/item/clothing/accessory/rank/army/mp/e5)
	sort_order = 5

/datum/mil_rank/army/e6
	name = "Senior Specialist"
	name_short = "SrSpc"
	accessory = list(/obj/item/clothing/accessory/rank/army/e6)
	sort_order = 6

/datum/mil_rank/army/eng/e6
	name = "Senior Reactor Technician"
	name_short = "SrROT"
	accessory = list(/obj/item/clothing/accessory/rank/army/eng/e6)
	sort_order = 6

/datum/mil_rank/army/med/e6
	name = "Senior Medical Technician"
	name_short = "SMT"
	accessory = list(/obj/item/clothing/accessory/rank/army/med/e6)
	sort_order = 6

/datum/mil_rank/army/mp/e6
	name = "Senior Military Policeman"
	name_short = "SMP"
	accessory = list(/obj/item/clothing/accessory/rank/army/mp/e6)
	sort_order = 6

/datum/mil_rank/army/e7
	name = "Chief Specialist"
	name_short = "CSpc"
	accessory = list(/obj/item/clothing/accessory/rank/army/e7)
	sort_order = 7

/datum/mil_rank/army/eng/e7
	name = "Chief Reactor Technician"
	name_short = "CROT"
	accessory = list(/obj/item/clothing/accessory/rank/army/eng/e7)
	sort_order = 7

/datum/mil_rank/army/med/e7
	name = "Chief Medical Technician"
	name_short = "CMT"
	accessory = list(/obj/item/clothing/accessory/rank/army/med/e7)
	sort_order = 7

/datum/mil_rank/army/mp/e7
	name = "Chief Military Policeman"
	name_short = "CMP"
	accessory = list(/obj/item/clothing/accessory/rank/army/mp/e7)
	sort_order = 7

/datum/mil_rank/army/o1
	name = "Lieutenant Junior-Grade"
	name_short = "LtJG"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer)
	sort_order = 9

/datum/mil_rank/army/eng/o1
	name = "Reactor Lieutenant Junior-Grade"
	name_short = "ROLtJG"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/eng)
	sort_order = 9

/datum/mil_rank/army/med/o1
	name = "Medical Lieutenant Junior-Grade"
	name_short = "MOLtJG"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/med)
	sort_order = 9

/datum/mil_rank/army/o2
	name = "Lieutenant"
	name_short = "Lt"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/o2)
	sort_order = 10

/datum/mil_rank/army/eng/o2
	name = "Reactor Ops Lieutenant"
	name_short = "ROLt"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/eng/o2)
	sort_order = 10

/datum/mil_rank/army/med/o2
	name = "Medical Ops Lieutenant"
	name_short = "MOLt"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/med/o2)
	sort_order = 10

/datum/mil_rank/army/o3
	name = "Captain"
	name_short = "Cpt"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/o3)
	sort_order = 11

/datum/mil_rank/army/eng/o3
	name = "Reactor Ops Captain"
	name_short = "ROCpt"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/eng/o3)
	sort_order = 11

/datum/mil_rank/army/med/o3
	name = "Medical Ops Captain"
	name_short = "MOCpt"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/med/o3)
	sort_order = 11

/datum/mil_rank/army/o4
	name = "Major"
	name_short = "Maj"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/o4)
	sort_order = 12

/datum/mil_rank/army/eng/o4
	name = "Reactor Ops Major"
	name_short = "ROMaj"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/eng/o4)
	sort_order = 12

/datum/mil_rank/army/med/o4
	name = "Medical Ops Major"
	name_short = "MOMaj"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/med/o4)
	sort_order = 12

/datum/mil_rank/army/o5
	name = "Lieutenant Colonel"
	name_short = "LtCol"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/o5)
	sort_order = 13

/datum/mil_rank/army/eng/o5
	name = "Reactor Ops Lieutenant Colonel"
	name_short = "ROLtCol"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/eng/o5)
	sort_order = 13

/datum/mil_rank/army/med/o5
	name = "Medical Ops Lieutenant Colonel"
	name_short = "MOLtCol"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/med/o5)
	sort_order = 13

/datum/mil_rank/army/o6
	name = "Colonel"
	name_short = "Col"
	accessory = list(/obj/item/clothing/accessory/rank/army/officer/o6)
	sort_order = 14

/datum/mil_rank/army/o7
	name = "Brigadier"
	name_short = "Brg"
	accessory = list(/obj/item/clothing/accessory/rank/army/general)
	sort_order = 15

/datum/mil_rank/army/o8
	name = "Corps Commander"
	name_short = "CorCO"
	accessory = list(/obj/item/clothing/accessory/rank/army/general/o8)
	sort_order = 16

/datum/mil_rank/army/o9
	name = "Commander of the Armed Forces"
	name_short = "SAFCO"
	accessory = list(/obj/item/clothing/accessory/rank/army/general/o9)
	sort_order = 17

/*
 *  Civilians
 *  =========
 */

/datum/mil_rank/civ/civ
	name = "Civilian"
	name_short = "Civ"

/datum/mil_rank/civ/synth
	name = "Synthetic"
	name_short = "Synth"