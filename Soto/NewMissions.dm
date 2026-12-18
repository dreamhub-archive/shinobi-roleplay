/*missionSignPost
	parent_type = /obj
	icon='Anvil.dmi'

missionPackage
	parent_type = /obj/items
	icon='AllWeapons.dmi'
	icon_state = "box"

	var/recipient

missionRecipient
	parent_type = /mob
	icon='Base_Pale.dmi'

	New()
		spawn()src.AddHair()
		spawn()src.AddOverlays()
		..()

	Click()
		if(get_dist(src,usr)>2) return

		for(var/missionPackage/P in usr.contents)
			if(P.recipient == src.name)
				del(P)
				usr << output("<font size=-3><font color=green><b>[src.name] says:</b></font color><font color = white>  Thank you for delivering my package!","outputall.output")
				walk_away(src, usr, 5, 0)
				sleep(15)
				del(src)

mission
	parent_type = /obj
	var
		mission_details
		list/objectives = list()
		mission_rank
		mission_reward = 0
		completed = 0
		cashed_in = 0
		destination
		automated = 0

	proc
		complete_mission()
			completed = 1


	Click()
		usr << output("[name]","missionName:1,1")
		usr << output("[mission_details]","missionDetails:1,1")
		usr << output("[mission_rank]","missionRank:1,1")

		var/row
		for(var/i in objectives)
			row++
			usr << output("[i]","missionObjectives:1,[row]")

		usr << output("<center>[num2text(mission_reward)] Ryo","missionReward:1,1")


//Mission Interface


mob/verb/ViewMission()
	winset(usr,"missionpage","is-visible=true")
	winset(usr,"missionList","cells=0x0")

	var/row
	for(var/mission/u in usr.contents)
		row++
		usr << output(u,"missionList:1,[row]")

mob/verb/CloseMission()
	winset(usr,"missionpage","is-visible=false")



//Automated Missions


mob/var/onMission = 0
mob/var/missionCooldown = 0

mob/var/missionFail = 30
mob/var/missionSuccess = 30


mob/proc

	check_location()
		for(var/missionSignPost/S in oview(5))
			for(var/mission/M in usr.contents)
				if(M.destination == S.name && M.completed == 0 && M.automated == 1)
					return "Yes"

	check_nearby_enemies()
		for(var/mob/M in oview(20))
			if(M.Village != usr.Village)
				return "Yes"

	check_mission_status()
		if(onMission == 1)
			if(missionFail == 0)
				usr << "You have failed to complete your mission."
				usr.onMission = 0
				usr.missionCooldown = 30
				sleep(1)
				usr.mission_cooldown()
				for(var/mission/K in usr.contents)
					if(K.automated == 1 && K.completed == 0)
						K.complete_mission()
				for(var/missionPackage/P)
					del(P)

			if(missionSuccess == 0)
				usr << "The package recipient has arrived."
				var/missionRecipient/R = new
				R.loc = locate(usr.x,usr.y+6,usr.z)
				for(var/missionPackage/P in usr.contents)
					R.name = P.recipient
				walk_to(R, usr, 3, 0)

				usr.onMission = 0
				usr.missionCooldown = 15
				sleep(1)
				usr.mission_cooldown()
				for(var/mission/K in usr.contents)
					if(K.automated == 1 && K.completed == 0)
						K.complete_mission()



	mission_countdown()
		set background = 1
		var/atLocation = check_location()
		var/EnemyNearby = check_nearby_enemies()

		if(atLocation == "Yes")
			if(EnemyNearby == "Yes")
				missionSuccess -= 0
			else
				missionSuccess -= 1
				if(missionSuccess > 0)
					spawn(50) mission_countdown()

		if(atLocation != "Yes")
			missionFail -= 1
			if(missionFail > 0)
				spawn(50) mission_countdown()

		check_mission_status()


	mission_cooldown()
		set background = 1
		missionCooldown-=1
		if(missionCooldown>0)
			spawn(50) mission_cooldown()






mob/NPC/Mission_Giver
	icon='Base_Pale.dmi'
	icon_state=""
	attackable=0
	New()
		spawn()src.AddHair()
		spawn()src.AddOverlays()
		..()
	Click()
		if(get_dist(src,usr)>2) return

		switch(input("Do you want to take a mission?","Mission") in list("Yes","No"))
			if("Yes")
				if(usr.onMission == 1)
					usr << "You already have a mission!"
					return
				if(usr.missionCooldown > 0)
					usr << "You must wait to head out again. ([usr.missionCooldown] minute(s) remaining)."
				else
					var/mission/k = new
					k.automated = 1
					k.destination = pick("Valley Creek","Hooknose Falls","Kuntai Bridge","Keeper Ridge")
					k.mission_details = "Deliver this package to [k.destination] and wait the client to arrive. Do not open the package under any circumstances."
					k.mission_rank = "D"
					k.name = "Package Delivery"
					k.mission_reward = pick(400,425,450,475,500)

					var/missionPackage/u = new
					u.recipient = pick("Tosuta", "Kimiko", "Muon", "Kagura")
					u.name = "[u.recipient]'s Package"

					usr.contents+= k
					usr.contents+=u
					usr << "You have been assigned a new mission. Good luck!"
					usr.onMission = 1
					usr.missionFail = 5
					usr.missionSuccess = 5
					usr.mission_countdown()
			else
				return */



missionSignPost
	parent_type = /obj
	icon='Anvil.dmi'

	New()
		name = "Valley Creek"
		..()

missionPackage
	parent_type = /obj/items
	icon='AllWeapons.dmi'
	icon_state = "box"

	var/recipient

missionRecipient
	parent_type = /mob
	icon='Base_Pale.dmi'

	New()
		spawn()src.AddHair()
		spawn()src.AddOverlays()
		..()

	Click()
		if(get_dist(src,usr)>2) return

		for(var/missionPackage/P in usr.contents)
			if(P.recipient == src.name)
				del(P)
				usr << output("<font size=-3><font color=green><b>[src.name] says:</b></font color><font color = white>  Thank you for delivering my package!","outputall.output")
				walk_away(src, usr, 5, 0)
				sleep(15)
				del(src)

mission
	parent_type = /obj
	var
		mission_details
		list/objectives = list()
		mission_rank
		mission_reward = 0
		completed = 0
		cashed_in = 0
		destination
		automated = 0

	proc
		complete_mission()
			completed = 1


	Click()
		usr << output("[name]","missionName:1,1")
		usr << output("[mission_details]","missionDetails:1,1")
		usr << output("[mission_rank]","missionRank:1,1")

		var/row
		for(var/i in objectives)
			row++
			usr << output("[i]","missionObjectives:1,[row]")

		usr << output("<center>[num2text(mission_reward)] Ryo","missionReward:1,1")


//Mission Interface


mob/verb/ViewMission()
	winset(usr,"missionpage","is-visible=true")
	winset(usr,"missionList","cells=0x0")

	var/row
	for(var/mission/u in usr.contents)
		row++
		usr << output(u,"missionList:1,[row]")

mob/verb/CloseMission()
	winset(usr,"missionpage","is-visible=false")



//Automated Missions

mob/var/missionCooldown = 0
obj/SquadList/var/missionFail = 30
obj/SquadList/var/missionSuccess = 30


obj/SquadList/proc

	check_location()
		for(var/mob/L in members)
			if(L.SquadLeader==1)
				for(var/missionSignPost/S in oview(5,L))
					for(var/mission/M in L.contents)
						if(M.destination == S.name && M.completed == 0 && M.automated == 1)
							return TRUE

	check_nearby_enemies()
		for(var/mob/L in members)
			if(L.SquadLeader==1)
				for(var/mob/M in oview(20,L))
					if(L.Village != M.Village)
						return TRUE

	check_mission_status()
		if(HasMission == 1)
			if(missionFail == 0)
				HasMission = 0
				for(var/mob/M in members)
					M << "You have failed to complete your mission."
					M.missionCooldown = 30
					sleep(1)
					M.mission_cooldown()
					for(var/mission/K in M.contents)
						if(K.automated == 1 && K.completed == 0)
							K.complete_mission()
					for(var/missionPackage/P)
						del(P)

			if(missionSuccess == 0)
				HasMission = 0
				for(var/mob/M in members)
					M << "The package recipient has arrived."
					if(M.SquadLeader == 1)
						var/missionRecipient/R = new
						R.loc = locate(M.x,M.y+6,M.z)
						for(var/missionPackage/P in M.contents)
							R.name = P.recipient
						walk_to(R, M, 3, 0)

					M.missionCooldown = 15
					sleep(1)
					M.mission_cooldown()
					for(var/mission/K in M.contents)
						if(K.automated == 1 && K.completed == 0)
							K.complete_mission()



	mission_countdown()
		set background = 1
		var/atLocation = check_location()
		var/EnemyNearby = check_nearby_enemies()

		if(atLocation == TRUE)
			if(EnemyNearby == TRUE)
				missionSuccess -= 0
			else
				missionSuccess -= 1
				if(missionSuccess > 0)
					spawn(50) mission_countdown()

		if(atLocation != TRUE)
			missionFail -= 1
			if(missionFail > 0)
				spawn(50) mission_countdown()

		check_mission_status()


mob/proc
	mission_cooldown()
		set background = 1
		missionCooldown-=1
		if(missionCooldown>0)
			spawn(50) mission_cooldown()






mob/NPC/Mission_Giver
	icon='Base_Pale.dmi'
	icon_state=""
	attackable=0
	New()
		spawn()src.AddHair()
		spawn()src.AddOverlays()
		..()
	Click()
		if(get_dist(src,usr)>2) return

		switch(input("Do you want to take a delivery mission?","Mission") in list("Yes","No"))
			if("Yes")
				if(usr.inSquad != 1)
					usr << "You must be in a squad to take a mission."
					return

				if(usr.SquadLeader != 1)
					usr << "Only the squad leader can accept a mission."
					return

				for(var/obj/SquadList/S in archive)
					if(S.SquadLeader == usr.name)
						if(S.HasMission == 1)
							usr << "You have already been assigned a mission."
							return

						else
							for(var/mob/M in S.members)
								if(M.missionCooldown > 0)
									usr << "You must wait [max(M.missionCooldown)] minute(s) before a delivery mission becomes available again"
									return

							var/mission/k = new
							k.automated = 1
							k.destination = pick("Valley Creek")
							k.mission_details = "Deliver this package to [k.destination] and wait the client to arrive. Do not open the package under any circumstances."
							k.mission_rank = "C"
							k.name = "Package Delivery"
							k.mission_reward = pick(400,425,450,475,500)

							var/missionPackage/u = new
							u.recipient = pick("Tosuta", "Kimiko", "Muon", "Kagura")
							u.name = "[u.recipient]'s Package"

							usr.contents += u

							S.missionFail = 5
							S.missionSuccess = 5
							S.HasMission = 1
							S.mission_countdown()

							for(var/mob/M in S.members)
								M.contents += k
								M << "You have been assigned a new mission. Good luck!"

			if("No")
				usr << "Come back when you want a mission!"

