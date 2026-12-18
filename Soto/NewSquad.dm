mob
	var
		inSquad = 0
		SquadLevel = ""
		SquadCount = 1

obj/SquadList
	var
		list/members = list()
		SquadLevel = ""
		SquadLeader = ""
		SquadCount = 1
		mission_name = ""
		mission_info = ""
		mission_grade = ""
		mission_client = ""
		mission_reward
		HasMission

mob
	verb
		Recruit()
			set hidden = 1

			for(var/obj/SquadList/C in archive)
				if(usr.SquadName == C.name)
					if(C.SquadLevel == "Genin" && C.SquadCount == 3)
						usr << "You cannot invite more shinobi into your squad."
						return
					if(C.SquadLevel == "Chunin" && C.SquadCount == 3)
						usr << "You cannot invite more shinobi into your squad."
						return
					if(C.SquadLevel == "Jonin" && C.SquadCount == 4)
						usr << "You cannot invite more shinobi into your squad."
						return

			var/list/InView = new/list()
			for(var/mob/M in view(14))
				if(M != usr && usr.SquadLevel == "Genin" && M.Class == "Genin" && usr.Village == M.Village && !M.SquadName)
					InView += M
				if(M != usr && usr.SquadLevel == "Chunin" && M.Class == "Chunin" && usr.Village == M.Village && !M.SquadName)
					InView += M
				if(M != usr && usr.SquadLevel == "Jonin" && M.Class == "Genin" && usr.Village == M.Village && !M.SquadName)
					InView += M

			var/Selected=input("Invite who to your squad?") in InView
			switch(alert(Selected,"[usr] is trying to invite you to the squad [usr.SquadName], do you wish to join?","Squad","Yes","No"))
				if("Yes")
					var/mob/invitee = Selected
					invitee.SquadName = usr.SquadName

					for(var/obj/SquadList/s in archive.contents)
						if(s.name == usr.SquadName)
							s.members += invitee
							s.SquadCount += 1
							invitee.SquadName = s.name
							invitee.inSquad = 1

					usr <<"[Selected] has joined your squad."
				if("No")
					usr << "[Selected] did not join your squad"


		Exile()
			set hidden = 1
			if(!usr.SquadLeader)
				usr << "Only the squad leader can kick members from the squad."
				return
			else
				for(var/obj/SquadList/K in archive)
					if(K.name == usr.SquadName)
						var/mob/KickedMember = input("Who do you want to kick from the squad?") in K.members
						if(KickedMember.name == K.SquadLeader)
							usr << "You cannot kick the squad leader."
						else
							K.members -= KickedMember
							KickedMember.SquadName = ""
							K.SquadCount -= 1
							KickedMember.SquadName = ""
							KickedMember.inSquad = 0
							KickedMember << "You have been kicked from your squad."



		Leave_Squad()
			set hidden = 1
			for(var/obj/SquadList/K in archive)

				if(usr.SquadLeader == 1 && usr.SquadName == K.name)
					usr.SquadLeader = 0
					usr.SquadName = ""
					usr << "You have disbanded your squad."

					usr.ShowSquad()

					for(var/mob/o in K.members)
						for(var/mob/u in world)
							if(u.name == o.name)
								u.SquadName = ""
								u.inSquad = 0
								u.ShowSquad()
								u << "Your squad has been disbanded."
								del(K)

				else
					usr.SquadName = ""
					usr.inSquad = 0
					K.members -= usr
					K.SquadCount -= 1
					usr << "You have left your squad."

					for(var/mob/o in world)
						if(K.SquadLeader == o.name)
							o << "[usr] has left your squad."

					usr.ShowSquad()



mob
	verb
		Create_Squad()
			set hidden = 1
			SquadName = input("What is your Squads Name?") as text
			for(var/obj/SquadList/sl in archive.contents)
				if(sl.name == SquadName)
					usr << "[SquadName] already exists."
					return
			if(SquadName == "Cancel" || SquadName == "cancel")
				SquadName = ""
				return
			if(SquadName != "")
				usr.SquadLeader = 1
				switch(usr.Class)
					if("Genin")
						usr.SquadLevel = "Genin"
					if("Chunin")
						usr.SquadLevel = "Chunin"
					if("Jonin")
						usr.SquadLevel = "Jonin"
					else
						usr << "You are not skilled enough to lead a squad"
						return

				var/obj/SquadList/sl = new /obj/SquadList

				sl.name = SquadName
				sl.members += usr
				sl.SquadLevel = usr.SquadLevel
				sl.SquadLeader = usr.name
				usr.inSquad = 1
				archive.contents += sl

				ShowSquad()

			else
				SquadName = ""
				usr << "Please name your squad"

mob/proc/SquadCheck()  // If the user is in a Squad, check to make sure they have not been kicked out.
	if(src.SquadName != "")
		for(var/obj/SquadList/SL in archive.contents)
			if(SL.name == src.SquadName)
				for(var/mob/o in SL.members)
					if(o.name == src.name)
						src << "You are still in [SL.name]."
					else
						src << "You were removed from your squad while offline."
						src.SquadName = ""

			if(src.SquadName != SL.name)
				src.SquadName = ""
				src << "Your squad disbanded while you were offline."


mob/verb/ShowSquad()
	if(usr.SquadName != "")
		winset(usr,"squadoutput2","is-visible=true")
		winset(src,"mainscreen.childtabpanes", "right=squadoutput2")
		winset(usr,"squadoutput2.squadmembers","cells=0x0")
		winset(usr,"squadoutput2.squadinfo","cells=0x0")

		usr << output("<font color=#DDBE0D>Name", "squadoutput2.squadinfo:1,1")
		usr << output("<font color=#DDBE0D>Rank", "squadoutput2.squadinfo:1,2")
		usr << output("<font color=#DDBE0D>Leader", "squadoutput2.squadinfo:1,3")

		var/row

		for(var/obj/SquadList/j in archive)
			if(j.name == usr.SquadName)
				usr << output("[j.SquadLevel]", "squadoutput2.squadinfo:2,2")
				usr << output("[j.SquadLeader]", "squadoutput2.squadinfo:2,3")
				usr << output("[j.name]", "squadoutput2.squadinfo:2,1")

				for(var/mob/i in j.members)
					if(i.name != usr.name)   // only show squad members (remove if bugs)
						row++
						usr << output(i,"squadoutput2.squadmembers:1,[row]")
	else
		winset(usr,"squadoutput","is-visible=true")
		winset(src,"mainscreen.childtabpanes", "right=squadoutput")