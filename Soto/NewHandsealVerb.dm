mob/verb/Handseals()

	var/Seals = input("How many seals are you performing?") as num
	if(Seals == 0)
		return

	var/HSS

	for(var/obj/jutsu/u in usr.contents)
		if(u.name == "Handseal Speed I")
			if(Seals <= 2)
				HSS = "C"
			if(Seals >= 10)
				HSS = "E"
			else
				HSS = "D"
		if(u.name == "Handseal Speed II")
			if(Seals <= 2)
				HSS = "B"
			if(Seals >= 10)
				HSS = "D"
			else
				HSS = "C"
		if(u.name == "Handseal Speed III")
			if(Seals <= 2)
				HSS = "A"
			if(Seals >= 10)
				HSS = "C"
			else
				HSS = "B"
		if(u.name == "Lightning Seals")
			if(Seals <= 2)
				HSS = "S"
			if(Seals >= 10)
				HSS = "B"
			else
				HSS = "A"
		if(u.name == "Blinding Seals")
			if(Seals <= 2)
				HSS = "<u>Unstoppable</u>"
			if(Seals >= 10)
				HSS = "A"
			else
				HSS = "S"
		else
			if(Seals <= 2)
				HSS = "D"
			else
				HSS = "E"

	for(var/mob/M in hearers(20,usr))
		M << output("<i><font size=-3><font color = white>[M.getStrangerName(usr)] has performed [Seals] handseals at [HSS] speed!</i>","outputall.output")


