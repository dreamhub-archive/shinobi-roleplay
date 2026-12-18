/obj/GMHelp
	var/msg
	var/user
	var/state
	var/resolved
	var/playername
	var/list/responses = list()
/*
/mob/verb
	GM_Help()
		var/title = input("What is the title of your request? (Be Brief)") as text
		var/leng = lentext(title)
		if(leng < 3 || leng > 30) return
		var help = input("What do you need help with?") as message
		var/obj/GMHelp/X = new /obj/GMHelp
		var msg = "[usr.ckey]([usr.name]): [help]"
		X.name = title
		X.msg = msg
		X.user = src.ckey
		X.state = "New"
		X.resolved = 0
		X.responses += msg
		X.playername = usr.name
		archive.contents += X
		for(var/mob/M in world)
			if(M.Admin)
				M << output("<font color = yellow>[src.ckey] opened a new ticket [title]: [msg]</font>")
		usr << output("<font color = yellow>[src.ckey] opened a new ticket [title]: [msg]</font>")
	GM_Help_Respond()
		set hidden = 1
		if(usr.AdminTicketSelected)
			var msg = input("What would you like to say?") as message
			var X = "[usr.ckey]: [msg]"
			if(!usr.Admin)
				X = "[usr.ckey]([usr.name]): [msg]"
			usr.AdminTicketSelected:responses += X
			usr.AdminTicketSelected:state = "Updated"
			for(var/mob/M in world)
				if(M.Admin)
					M << "[src.ckey] responded to a ticket [usr.AdminTicketSelected:name]: [msg]"
			for(var/mob/MM in world)
				if(MM.ckey == usr.AdminTicketSelected:user)
					MM << "[src.ckey] responded to your ticket [usr.AdminTicketSelected:name]: [msg]"
		else
			usr << output("Please select a ticket")
	GM_Help_Resolve()
		set hidden = 1
		if(usr.AdminTicketSelected)
			var msg = input("What would you like to say? (Note: This will resolve the ticket") as message
			var X = "[usr.ckey]: [msg]"
			usr.AdminTicketSelected:responses += X
			usr.AdminTicketSelected:state = "Resolved"
			for(var/mob/M in world)
				if(M.Admin)
					M << "[src.ckey] responded to a ticket [usr.AdminTicketSelected:name]: [msg]"
			for(var/mob/MM in world)
				if(MM.ckey == usr.AdminTicketSelected:user)
					MM << "[src.ckey] responded to your ticket [usr.AdminTicketSelected:name]: [msg]"
		else
			usr << output("Please select a ticket")
	GM_Help_Delete()
		set hidden = 1
		if(usr.AdminTicketSelected)
			var msg = input("Do you want to delete [usr.AdminTicketSelected:name]?") in list ("Yes","No")
			if(msg == "Yes")
				del(usr.AdminTicketSelected)
		else
			usr << output("Please select a ticket")
	New_Helps()
		set hidden = 1
		winset(src, "GMHelps.HelpType", "left=NewHelps")
		winset(src, "HelpType.NewHelpsGrid", "cells=0x0")
		var/height = 1
		var/width = 0
		for(var/obj/GMHelp/G in archive.contents)
			if(usr.Admin)
				if(G.state == "New")
					if(width>=1)
						width=0
						height+=1
					usr << output(G, "NewHelpsGrid:[++width],[height]")
			else
				if(G.state == "New" && G.user == usr.ckey)
					if(width>=1)
						width=0
						height+=1
					usr << output(G, "NewHelpsGrid:[++width],[height]")
	Updated_Helps()
		set hidden = 1
		winset(src, "GMHelps.HelpType", "left=UpdatedHelps")
		winset(src, "HelpType.UpdatedHelpsGrid", "cells=0x0")
		var/height = 1
		var/width = 0
		for(var/obj/GMHelp/G in archive.contents)
			if(usr.Admin)
				if(G.state == "Updated")
					if(width>=1)
						width=0
						height+=1
					usr << output(G, "UpdatedHelpsGrid:[++width],[height]")
			else
				if(G.state == "Updated" && G.user == usr.ckey)
					if(width>=1)
						width=0
						height+=1
					usr << output(G, "UpdatedHelpsGrid:[++width],[height]")

	Resolved_Helps()
		set hidden = 1
		winset(src, "GMHelps.HelpType", "left=ResolvedHelps")
		winset(src, "HelpType.ResolvedHelpsGrid", "cells=0x0")
		var/height = 1
		var/width = 0
		for(var/obj/GMHelp/G in archive.contents)
			if(usr.Admin)
				if(G.state == "Resolved")
					if(width>=1)
						width=0
						height+=1
					usr << output(G, "ResolvedHelpsGrid:[++width],[height]")
			else
				if(G.state == "Resolved" && G.user == usr.ckey)
					if(width>=1)
						width=0
						height+=1
					usr << output(G, "ResolvedHelpsGrid:[++width],[height]")

	View_GM_Helps()
		winset(src, "NewHelpsGrid", "cells=0x0")
		winshow(src,"GMHelps",1)
		var/height = 1
		var/width = 0
		for(var/obj/GMHelp/G in archive.contents)
			if(usr.Admin)
				if(G.state == "New")
					if(width>=1)
						width=0
						height+=1
					usr << output(G, "NewHelpsGrid:[++width],[height]")
			else
				if(G.state == "New" && G.user == usr.ckey)
					if(width>=1)
						width=0
						height+=1
					usr << output(G, "NewHelpsGrid:[++width],[height]")
	Close_GM_Helps()
		set hidden = 1
		winset(src, "NewHelpsGrid", "cells=0x0")
		winset(src, "ResolvedHelpsGrid", "cells=0x0")
		winset(src, "UpdatedHelpsGrid", "cells=0x0")
		winshow(src,"GMHelps",0)
		usr.AdminTicketSelected = null*/