mob
	var
		tmp
			Boolswitch = 0
			Pagenum = 0
			OpenClose = 0

			SkillTreeNode/tree_selection


/*

	[ Tutorial Time ]

     * * * * *

	'How do I make trees?'

	Well, all you have to do is edit the katon_order_h or katon_order_v list. In the future I'll fix the verb that lets you do it in-game.

	-Horizontal Trees-
	These are easy, to be honest. All you do is add the next perk in the horizontal tree in the list. So after Intense Heat, you could put 'Elemental Training - Fire'.

	-Vertical Trees-
	These are also easy, but cooler. Everything has been done for you already, so there's no need to really change the code at all.
	There are specific 'keys' that allow you to 'program' the tree.

		--Keys (in brackets is the key itself)--
		(-) -> the '-' key means you want to leave a blank space on the perk tree.
		(+) -> the '+' key means you want to increase the height of the tree. Think, Tier 1 perk -> Tier 2 perk - Tier 3 perk.
		(v) -> the 'v' key (letter v) means you want to decrease the height of the tree.

		Keep in mind that what goes up must come down. And what goes down, will eventually have to come back up.
		...I guess? It depends on how you want your tree to look. Mess around and find out, I suppose.

    * * * * *

	'How do I make trees for different elements?'

	There are two important variables in for each tree. In the context of the katon tree, thats...
		katon_order_h (the horizontal order of the katon tree)
		katon_order_v (the vertical order of the katon tree)

		These two combined make the 'katon tree'.

	To make a new tree, you need to make another two lists per tree. So for Doton, it'd look like...
		doton_order_h
		doton_order_v

	In programming, you should -always- initiliaze your lists. This means setting it to something.
	So...
		doton_order_h = list()
		doton_order_v = list()

	Now we have two empty lists. Fill them out as you wish to, using what you learned in the first section.
	Then, copy and paste my code from 'Auto_Gen() in the right section. 1 is Katon. 2 is Suiton. etc.

	Copy from this bit: //This is the Horizontal Tree [COPY AND PASTE START HERE]
	And end at the bit that say 'stop here'.
	You will need to do this for every skill tree.

	Make sure you change the list names, specifically replace all mention of 'katon_order_v' and 'katon_order_h'...
	...to whatever your corresponding list names are.

    * * * * *

	'How do I save these lists?'

	This is the important part. EVERY SINGLE LIST MUST BE SAVED!
	Otherwise, no matter what changes you make in runtime, it will refer to the hardcoded lists, and not what you've changed or altered!

		proc/save_tree_order()
			var/savefile/a = new("archive_savefiles/tree_order")
			a["katon_tree_order_h"] << katon_order_h
			a["katon_tree_order_v"] << katon_order_v

		proc/load_tree_order()
			if(fexists("archive_savefiles/tree_order"))
				var/savefile/a = new("archive_savefiles/tree_order")
				a["katon_tree_order_h"] >> katon_order_h
				a["katon_tree_order_v"] >> katon_order_v

				world.log << "ARCHIVE: Loaded skill tree."

	All you need to do is copy and paste the a["texthere"] << list_here structure put in these procs just down below.
	(<<) means 'writes into'.
	(>>) means reads from.

	For 'save_tree_order' Doton would look like...

	a["doton_tree_order_h"] << doton_order_h
	a["doton_tree_order_v"] << doton_order_v

	For 'read_tree_order' Doton would look like...

	a["doton_tree_order_h"] >> doton_order_h
	a["doton_tree_order_v"] >> doton_order_v

	And that's it. You're done.

*/


var
	list/katon_order_h = list("Elemental Training - Katon","Katon Adept","Hot Embers","Katon Expert","Raging Fire","Katon Master","Blast Furnace","Katon Grandmaster")
	list/katon_order_v = list("-","-","-","Smokescreen","+","Scorcher","+","Fire Seal Mastery","+","Hinokami's Vitality","v","v","v","-","-","Fire Specialist")
	list/suiton_order_h = list("Elemental Training - Suiton","Suiton Adept","Washed Away","Suiton Expert","Water Pressure","Suiton Master","Whirlpool","Suiton Grandmaster")
	list/suiton_order_v = list("-","-","Rapid Waters","-","Water Seal Mastery","Confused Currents","+","Water Specialist","+","Suijin's Reserves")
	list/doton_order_h = list("Elemental Training - Doton","Doton Adept","Mud Spitter","Doton Expert","Doton Master","Obsidian Edge","Doton Grandmaster")
	list/doton_order_v = list("-","-","Rock Solid","-","Stone Hands","+","Earth Seal Mastery","+","-","Rock Cycle","v","Doton Specialist","v","Dojin's Resilience")
	list/raiton_order_h = list("Elemental Training - Raiton","Raiton Adept","Electrifying","Raiton Expert","Piercing Bolt","Raiton Master","Alternate Current","Raiton Grandmaster")
	list/raiton_order_v = list("-","-","Thunderclap","+","Lightning Seal Mastery","v","-","High Voltage","-","Lightning Specialist","+","Raijin's Velocity")
	list/fuuton_order_h = list("Elemental Training - Fuuton","Fuuton Adept","Summer Monsoon","Fuuton Expert","Updraft","Fuuton Master","Slicing Winds","Fuuton Grandmaster")
	list/fuuton_order_v = list("-","-","Wind Seal Mastery","+","Silent Squall","-","v","Vacuum","Wind Specialist","+","Fujin's Haste")
	list/weap_order_h = list("Shurikenjutsu Training","Shurikenjutsu Adept","Ricochet","Shurikenjutsu Expert","Keen Eye","Soushuriken","Inventory II","Shurikenjutsu Grandmaster")
	list/weap_order_v = list("-","Wire Manipulation","+","Shadow Shuriken","v","-","Inventory I","-","-","Raikou Kenka")


client
	Click(A,B,C)
		world<<"You clicked [A],[B],[C]."
		if(C == "PerkTree1.Tree1")

			if(istype(A,/SkillTreeNode/))
				src.mob.tree_selection = A
				usr.output_details()

		..()
    // the above is for identifying what is clicked and running the function: refreshpublicdatabasemini2() which is a proc and can be found and explained below

mob
	proc
		output_details()

			clear_output()

			/*src << output("[tree_selection.mimic.name]","PerkTree1.NameOutput")
			src << output("[tree_selection.mimic.desc]","PerkTree1.DescOutput")
			for(var/i in tree_selection.mimic.prerequisites)
				src << output("[i]","PerkTree1.ReqsOutput")*/
			var/reqs
			for(var/i in tree_selection.mimic.prerequisites)
				reqs = i

			src << output({"
	<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<style>
	a{
	color:#DDBE0D;
	}
	body{
	color:[tree_selection.mimic.perk_color];
	background-color:black;
	font-family:calibri;
	}
	table, th, td {
	  vertical-align: top;
	  padding-left: 0px;
	  padding-right: 13px;
	  font-size:13px;
	}
	.leftcolumn {
	color:#DDBE0D;
	}
	</style>
	</head>
	<body>
	<table style="width:100%">
	  <tr>
	    <td><div class=leftcolumn>Name</div></td>
	    <td><b>[tree_selection.mimic.name] </b></td>
	  </tr>
	  <tr>
	    <td><div class=leftcolumn>Desc</div></td>
	    <td><font color=white>[tree_selection.mimic.desc]</font></td>
	  </tr>
	   <tr>
	    <td><div class=leftcolumn>Note</div></td>
	    <td><i>[tree_selection.mimic.perk_note]</i></td>
	  </tr>
	     <tr>
	    <td><div class=leftcolumn>Reqs</div></td>
	    <td><font color=white>[reqs]</td>
	  </tr>
	     <tr>
	    <td><div class=leftcolumn>Cost</div></td>
	    <td> <font color=white>[tree_selection.mimic.point_cost] point(s)</td>
	  </tr>
	</table>
	</body>
"},"PerkTree1.DescOutput")

		clear_output()
			/*src << output(null,"PerkTree1.NameOutput")
			src << output(null,"PerkTree1.DescOutput")
			src << output(null,"PerkTree1.ReqsOutput")*/
			src << output("<body bgcolor=black>","PerkTree1.DescOutput")

//when this proc is called, it checks if what was clicked by the above Click() function is a perk and if it is, it outputs it's variable details in the places written

obj/jutsu/perk/databaseperk
// calling upon the databaseperk object that's used in the Click() function and refreshpublicdatabasemini proc. perk gets stored in this variable

mob/verb
	PublicSkillTree()
		set hidden = 1
		winset(usr,"PerkTree1","is-visible=true")
		src << output("<body bgcolor=black>","PerkTree1.DescOutput")
		ClickForward()

	// the above is a verb connected to the 'Specialization' button which can be found in the skin_backup.dmf file, opens skill tree and also spawns first Node

	ClickForward()
		set hidden = 1

		Boolswitch += 1
		if(Boolswitch>=18)
			Boolswitch = 18
		Pagenum = Boolswitch

		Clear_Tree() //Clears tree
		Auto_Gen() //Automaticaly generates the tree depending on the page number

		if(Pagenum>18)
			Pagenum = 18

	ClickBackward()
		set hidden = 1

		Boolswitch = Boolswitch - 1
		if(Boolswitch<1)
			Boolswitch = 1
		Pagenum = Boolswitch

		Clear_Tree()
		Auto_Gen()

	ResetTree()
		set hidden=1
		Boolswitch = 0
		Pagenum = 0

mob
	Admin6
		verb
			Change_SkillTrees()
				set category = "Skill Trees"
				var/i = input("Which skilltree would you like to change?") in list("Katon","Suiton","Doton","Raiton","Fuuton")
				switch(i)
					if("Katon")
						var/ii = input("Vertical Tree, or Horizontal Tree?") in list("Vertical","Horizontal")
						switch(ii)
							if("Vertical")
								var/c = input("Choose the Perk") in katon_order_v
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = katon_order_h.Find(c)
								var/new_c = rename.name
								katon_order_v.Remove(c)
								katon_order_v.Insert(the_index,new_c)

							if("Horizontal")
								var/c = input("Choose the Perk") in katon_order_h
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = katon_order_h.Find(c)
								var/new_c = rename.name
								katon_order_h.Remove(c)
								katon_order_h.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")
					if("Suiton")
						var/ii = input("Vertical Tree, or Horizontal Tree?") in list("Vertical","Horizontal")
						switch(ii)
							if("Vertical")
								var/c = input("Choose the Perk") in suiton_order_v
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = suiton_order_v.Find(c)
								var/new_c = rename.name
								suiton_order_v.Remove(c)
								suiton_order_v.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")

							if("Horizontal")
								var/c = input("Choose the Perk") in suiton_order_h
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = suiton_order_h.Find(c)
								var/new_c = rename.name
								suiton_order_h.Remove(c)
								suiton_order_h.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")
					if("Doton")
						var/ii = input("Vertical Tree, or Horizontal Tree?") in list("Vertical","Horizontal")
						switch(ii)
							if("Vertical")
								var/c = input("Choose the Perk") in doton_order_v
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = doton_order_h.Find(c)
								var/new_c = rename.name
								doton_order_v.Remove(c)
								doton_order_v.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")

							if("Horizontal")
								var/c = input("Choose the Perk") in doton_order_h
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = doton_order_h.Find(c)
								var/new_c = rename.name
								doton_order_h.Remove(c)
								doton_order_h.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")
					if("Raiton")
						var/ii = input("Vertical Tree, or Horizontal Tree?") in list("Vertical","Horizontal")
						switch(ii)
							if("Vertical")
								var/c = input("Choose the Perk") in raiton_order_v
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = raiton_order_h.Find(c)
								var/new_c = rename.name
								raiton_order_v.Remove(c)
								raiton_order_v.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")

							if("Horizontal")
								var/c = input("Choose the Perk") in raiton_order_h
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = raiton_order_h.Find(c)
								var/new_c = rename.name
								raiton_order_h.Remove(c)
								raiton_order_h.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")
					if("Fuuton")
						var/ii = input("Vertical Tree, or Horizontal Tree?") in list("Vertical","Horizontal")
						switch(ii)
							if("Vertical")
								var/c = input("Choose the Perk") in fuuton_order_v
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = fuuton_order_v.Find(c)
								var/new_c = rename.name
								fuuton_order_v.Remove(c)
								fuuton_order_v.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")

							if("Horizontal")
								var/c = input("Choose the Perk") in fuuton_order_h
								var/obj/rename = input("Replace with which perk?") in world_perks
								var/the_index = fuuton_order_h.Find(c)
								var/new_c = rename.name
								fuuton_order_h.Remove(c)
								fuuton_order_h.Insert(the_index,new_c)
								alert("Changed [c] to [new_c].")


// from below and on will just be list of perks added to tree and their variables, first is doton. jutsu_type is commented out cause it procs error, may be needed in future though.
// refer to PerkSSO2.0.dmi file to get the references for icon states, screen_loc key is MapControl:X,Y


//okowo's way

// Save/Load the _order lists AKA the tree structure //

proc/save_tree_order()
	var/savefile/a = new("archive_savefiles/tree_order")
	a["katon_tree_order_h"] << katon_order_h
	a["katon_tree_order_v"] << katon_order_v
	a["suiton_tree_order_h"] << suiton_order_h
	a["suiton_tree_order_v"] << suiton_order_v
	a["doton_tree_order_h"] << doton_order_h
	a["doton_tree_order_v"] << doton_order_v
	a["fuuton_tree_order_h"] << fuuton_order_h
	a["fuuton_tree_order_v"] << fuuton_order_v
	a["raiton_tree_order_h"] << raiton_order_h
	a["raiton_tree_order_v"] << raiton_order_v
	a["weap_tree_order_h"] << weap_order_h
	a["weap_tree_order_v"] << weap_order_v

proc/load_tree_order()
	if(fexists("archive_savefiles/tree_order"))
		var/savefile/a = new("archive_savefiles/tree_order")
		a["katon_tree_order_h"] >> katon_order_h
		a["katon_tree_order_v"] >> katon_order_v
		a["suiton_tree_order_h"] >> suiton_order_h
		a["suiton_tree_order_v"] >> suiton_order_v
		a["doton_tree_order_h"] >> doton_order_h
		a["doton_tree_order_v"] >> doton_order_v
		a["fuuton_tree_order_h"] >> fuuton_order_h
		a["fuuton_tree_order_v"] >> fuuton_order_v
		a["raiton_tree_order_h"] >> raiton_order_h
		a["raiton_tree_order_v"] >> raiton_order_v
		a["weap_tree_order_h"] >> weap_order_h
		a["weap_tree_order_v"] >> weap_order_v

		world.log << "ARCHIVE: Loaded skill tree."


// This proc will clear the map of the trees //

mob
	proc
		Clear_Tree()
			for(var/SkillTreeNode/o in src.client.screen)
				del(o)
			for(var/NodeLines/o in src.client.screen)
				del(o)

//This proc automatically generates the perk trees by referring to the relevant perk list. The convention is perk_order i.e. katon_order, uchiha_order, etc. //
//Please note that only the perks are really 'generated', you still have to define a structure for the tree in here. (like where everything is placed)

		Auto_Gen()

			switch(Pagenum)
				if(1) //Katon Page

					//This adds the big Katon image

					winset(src,"PerkTree1.PerkTreeImage","image=\ref[fcopy_rsc('Katon.png')]")
					winset(src,"PerkTree1.PerkTreeImage","image-mode=stretch")
					src << output(null,"PerkTree1.TreePageOutput")
					src << output("Katon Progression Tree","PerkTree1.TreePageOutput")

					//This is the Horizontal Tree [COPY AND PASTE START HERE]

					var/tree_length = katon_order_h.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems
					var/noodle_length = katon_order_h.len

					var/node_x = 16 //For the perks
					var/node_xx = 15 //For the spacers

					for(var/i=1, i<tree_length, i++)

						node_x -= 2

						var/SkillTreeNode/node = new
						node.name = katon_order_h[i]
						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],-4"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						src.client.screen += node


					for(var/i=1, i<noodle_length, i++)

						node_xx -= 2

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Horizontal"
						noodle.screen_loc = "Tree1:-[node_xx],-4"

						src.client.screen += noodle


					//It's possible to add perks in different x positions (heights) by changing the '-4' in screen loc. We can do this for progressive perks/side perks, or whatever you want.

					//This is the Vertical Tree

					var/tree_length_v = katon_order_v.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems

					node_x = 14 //For the perks
					node_xx = 14 //For the spacers

					var/node_y = -2
					var/node_yy = -3

					for(var/i=1, i<tree_length_v, i++)

						if(katon_order_v[i] == "-") //If we want this bit to be blank...
							node_x -= 2  //Make space!
							node_xx -= 2
							continue //Go to the next iteration of the loop

						if(katon_order_v[i] == "+") //If we want to go even higher up the tree...
							node_y += 2 //We allow it to go higher, but this will affect every other future node
							node_yy += 2 //Then we go to the next iteration of the loop.
							continue

						if(katon_order_v[i] == "v") //So we must bring it back down after doing something like that unless we want each future node to be...
							node_y -= 2 //...On that same level.
							node_yy -= 2 //Though we can also just put 'v' in the list to make the tree have vertical lines going down too!
							continue //Then we go to the next iteration of the loop.

						var/SkillTreeNode/node = new
						node.name = katon_order_v[i]

						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],[node_y]"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Vertical"
						noodle.screen_loc = "Tree1:-[node_xx],[node_yy]"
						src.client.screen += node
						src.client.screen += noodle

						var/next_link = i+1
						if((katon_order_v[next_link] == "+") || (katon_order_v[next_link] == "v")) //If the next thing in the tree is just a perk higher or lower than the current one...
							continue //On the same x-axis, then we're not gonna change the x-axis value, yeah? Then we go to the next iteration of the loop.
						else
							node_x -= 2  //Otherwise, we move the tree along, as we should!
							node_xx -= 2

						//[COPY AND PASTE END HERE]

				if(2) //Suiton Page

					winset(src,"PerkTree1.PerkTreeImage","image=\ref[fcopy_rsc('Suiton.png')]")
					winset(src,"PerkTree1.PerkTreeImage","image-mode=stretch")
					src << output(null,"PerkTree1.TreePageOutput")
					src << output("Suiton Progression Tree","PerkTree1.TreePageOutput")

					var/tree_length = suiton_order_h.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems
					var/noodle_length = suiton_order_h.len

					var/node_x = 16 //For the perks
					var/node_xx = 15 //For the spacers

					for(var/i=1, i<tree_length, i++)

						node_x -= 2

						var/SkillTreeNode/node = new
						node.name = suiton_order_h[i]
						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],-4"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						src.client.screen += node


					for(var/i=1, i<noodle_length, i++)

						node_xx -= 2

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Horizontal"
						noodle.screen_loc = "Tree1:-[node_xx],-4"

						src.client.screen += noodle


					//It's possible to add perks in different x positions (heights) by changing the '-4' in screen loc. We can do this for progressive perks/side perks, or whatever you want.

					//This is the Vertical Tree

					var/tree_length_v = suiton_order_v.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems

					node_x = 14 //For the perks
					node_xx = 14 //For the spacers

					var/node_y = -2
					var/node_yy = -3

					for(var/i=1, i<tree_length_v, i++)

						if(suiton_order_v[i] == "-") //If we want this bit to be blank...
							node_x -= 2  //Make space!
							node_xx -= 2
							continue //Go to the next iteration of the loop

						if(suiton_order_v[i] == "+") //If we want to go even higher up the tree...
							node_y += 2 //We allow it to go higher, but this will affect every other future node
							node_yy += 2 //Then we go to the next iteration of the loop.
							continue

						if(suiton_order_v[i] == "v") //So we must bring it back down after doing something like that unless we want each future node to be...
							node_y -= 2 //...On that same level.
							node_yy -= 2 //Though we can also just put 'v' in the list to make the tree have vertical lines going down too!
							continue //Then we go to the next iteration of the loop.

						var/SkillTreeNode/node = new
						node.name = suiton_order_v[i]

						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],[node_y]"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Vertical"
						noodle.screen_loc = "Tree1:-[node_xx],[node_yy]"
						src.client.screen += node
						src.client.screen += noodle

						var/next_link = i+1
						if((suiton_order_v[next_link] == "+") || (suiton_order_v[next_link] == "v")) //If the next thing in the tree is just a perk higher or lower than the current one...
							continue //On the same x-axis, then we're not gonna change the x-axis value, yeah? Then we go to the next iteration of the loop.
						else
							node_x -= 2  //Otherwise, we move the tree along, as we should!
							node_xx -= 2


				if(3) //Doton Page

					winset(src,"PerkTree1.PerkTreeImage","image=\ref[fcopy_rsc('Doton.png')]")
					winset(src,"PerkTree1.PerkTreeImage","image-mode=stretch")
					src << output(null,"PerkTree1.TreePageOutput")
					src << output("Doton Progression Tree","PerkTree1.TreePageOutput")

					var/tree_length = doton_order_h.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems
					var/noodle_length = doton_order_h.len

					var/node_x = 16 //For the perks
					var/node_xx = 15 //For the spacers

					for(var/i=1, i<tree_length, i++)

						node_x -= 2

						var/SkillTreeNode/node = new
						node.name = doton_order_h[i]
						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],-4"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						src.client.screen += node


					for(var/i=1, i<noodle_length, i++)

						node_xx -= 2

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Horizontal"
						noodle.screen_loc = "Tree1:-[node_xx],-4"

						src.client.screen += noodle


					//It's possible to add perks in different x positions (heights) by changing the '-4' in screen loc. We can do this for progressive perks/side perks, or whatever you want.

					//This is the Vertical Tree

					var/tree_length_v = doton_order_v.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems

					node_x = 14 //For the perks
					node_xx = 14 //For the spacers

					var/node_y = -2
					var/node_yy = -3

					for(var/i=1, i<tree_length_v, i++)

						if(doton_order_v[i] == "-") //If we want this bit to be blank...
							node_x -= 2  //Make space!
							node_xx -= 2
							continue //Go to the next iteration of the loop

						if(doton_order_v[i] == "+") //If we want to go even higher up the tree...
							node_y += 2 //We allow it to go higher, but this will affect every other future node
							node_yy += 2 //Then we go to the next iteration of the loop.
							continue

						if(doton_order_v[i] == "v") //So we must bring it back down after doing something like that unless we want each future node to be...
							node_y -= 2 //...On that same level.
							node_yy -= 2 //Though we can also just put 'v' in the list to make the tree have vertical lines going down too!
							continue //Then we go to the next iteration of the loop.

						var/SkillTreeNode/node = new
						node.name = doton_order_v[i]

						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],[node_y]"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Vertical"
						noodle.screen_loc = "Tree1:-[node_xx],[node_yy]"
						src.client.screen += node
						src.client.screen += noodle

						var/next_link = i+1
						if((doton_order_v[next_link] == "+") || (doton_order_v[next_link] == "v")) //If the next thing in the tree is just a perk higher or lower than the current one...
							continue //On the same x-axis, then we're not gonna change the x-axis value, yeah? Then we go to the next iteration of the loop.
						else
							node_x -= 2  //Otherwise, we move the tree along, as we should!
							node_xx -= 2

				if(4) //Raiton Page

					winset(src,"PerkTree1.PerkTreeImage","image=\ref[fcopy_rsc('Raiton.png')]")
					winset(src,"PerkTree1.PerkTreeImage","image-mode=stretch")
					src << output(null,"PerkTree1.TreePageOutput")
					src << output("Raiton Progression Tree","PerkTree1.TreePageOutput")

					var/tree_length = raiton_order_h.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems
					var/noodle_length = raiton_order_h.len

					var/node_x = 16 //For the perks
					var/node_xx = 15 //For the spacers

					for(var/i=1, i<tree_length, i++)

						node_x -= 2

						var/SkillTreeNode/node = new
						node.name = raiton_order_h[i]
						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],-4"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						src.client.screen += node


					for(var/i=1, i<noodle_length, i++)

						node_xx -= 2

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Horizontal"
						noodle.screen_loc = "Tree1:-[node_xx],-4"

						src.client.screen += noodle


					//It's possible to add perks in different x positions (heights) by changing the '-4' in screen loc. We can do this for progressive perks/side perks, or whatever you want.

					//This is the Vertical Tree

					var/tree_length_v = raiton_order_v.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems

					node_x = 14 //For the perks
					node_xx = 14 //For the spacers

					var/node_y = -2
					var/node_yy = -3

					for(var/i=1, i<tree_length_v, i++)

						if(raiton_order_v[i] == "-") //If we want this bit to be blank...
							node_x -= 2  //Make space!
							node_xx -= 2
							continue //Go to the next iteration of the loop

						if(raiton_order_v[i] == "+") //If we want to go even higher up the tree...
							node_y += 2 //We allow it to go higher, but this will affect every other future node
							node_yy += 2 //Then we go to the next iteration of the loop.
							continue

						if(raiton_order_v[i] == "v") //So we must bring it back down after doing something like that unless we want each future node to be...
							node_y -= 2 //...On that same level.
							node_yy -= 2 //Though we can also just put 'v' in the list to make the tree have vertical lines going down too!
							continue //Then we go to the next iteration of the loop.

						var/SkillTreeNode/node = new
						node.name = raiton_order_v[i]

						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],[node_y]"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Vertical"
						noodle.screen_loc = "Tree1:-[node_xx],[node_yy]"
						src.client.screen += node
						src.client.screen += noodle

						var/next_link = i+1
						if((raiton_order_v[next_link] == "+") || (raiton_order_v[next_link] == "v")) //If the next thing in the tree is just a perk higher or lower than the current one...
							continue //On the same x-axis, then we're not gonna change the x-axis value, yeah? Then we go to the next iteration of the loop.
						else
							node_x -= 2  //Otherwise, we move the tree along, as we should!
							node_xx -= 2


				if(5) //Fuuton Page

					winset(src,"PerkTree1.PerkTreeImage","image=\ref[fcopy_rsc('Fuuton.png')]")
					winset(src,"PerkTree1.PerkTreeImage","image-mode=stretch")
					src << output(null,"PerkTree1.TreePageOutput")
					src << output("Fuuton Progression Tree","PerkTree1.TreePageOutput")

					var/tree_length = fuuton_order_h.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems
					var/noodle_length = fuuton_order_h.len

					var/node_x = 16 //For the perks
					var/node_xx = 15 //For the spacers

					for(var/i=1, i<tree_length, i++)

						node_x -= 2

						var/SkillTreeNode/node = new
						node.name = fuuton_order_h[i]
						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],-4"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						src.client.screen += node


					for(var/i=1, i<noodle_length, i++)

						node_xx -= 2

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Horizontal"
						noodle.screen_loc = "Tree1:-[node_xx],-4"

						src.client.screen += noodle


					//It's possible to add perks in different x positions (heights) by changing the '-4' in screen loc. We can do this for progressive perks/side perks, or whatever you want.

					//This is the Vertical Tree

					var/tree_length_v = fuuton_order_v.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems

					node_x = 14 //For the perks
					node_xx = 14 //For the spacers

					var/node_y = -2
					var/node_yy = -3

					for(var/i=1, i<tree_length_v, i++)

						if(fuuton_order_v[i] == "-") //If we want this bit to be blank...
							node_x -= 2  //Make space!
							node_xx -= 2
							continue //Go to the next iteration of the loop

						if(fuuton_order_v[i] == "+") //If we want to go even higher up the tree...
							node_y += 2 //We allow it to go higher, but this will affect every other future node
							node_yy += 2 //Then we go to the next iteration of the loop.
							continue

						if(fuuton_order_v[i] == "v") //So we must bring it back down after doing something like that unless we want each future node to be...
							node_y -= 2 //...On that same level.
							node_yy -= 2 //Though we can also just put 'v' in the list to make the tree have vertical lines going down too!
							continue //Then we go to the next iteration of the loop.

						var/SkillTreeNode/node = new
						node.name = fuuton_order_v[i]

						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],[node_y]"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Vertical"
						noodle.screen_loc = "Tree1:-[node_xx],[node_yy]"
						src.client.screen += node
						src.client.screen += noodle

						var/next_link = i+1
						if((fuuton_order_v[next_link] == "+") || (fuuton_order_v[next_link] == "v")) //If the next thing in the tree is just a perk higher or lower than the current one...
							continue //On the same x-axis, then we're not gonna change the x-axis value, yeah? Then we go to the next iteration of the loop.
						else
							node_x -= 2  //Otherwise, we move the tree along, as we should!
							node_xx -= 2

				if(6) //Weapon Page

					winset(src,"PerkTree1.PerkTreeImage","image=\ref[fcopy_rsc('Shurikenjutsu.png')]")
					winset(src,"PerkTree1.PerkTreeImage","image-mode=stretch")
					src << output(null,"PerkTree1.TreePageOutput")
					src << output("Weapon Progression Tree","PerkTree1.TreePageOutput")

					var/tree_length = weap_order_h.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems
					var/noodle_length = weap_order_h.len

					var/node_x = 16 //For the perks
					var/node_xx = 15 //For the spacers

					for(var/i=1, i<tree_length, i++)

						node_x -= 2

						var/SkillTreeNode/node = new
						node.name = weap_order_h[i]
						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],-4"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						src.client.screen += node


					for(var/i=1, i<noodle_length, i++)

						node_xx -= 2

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Horizontal"
						noodle.screen_loc = "Tree1:-[node_xx],-4"

						src.client.screen += noodle


					//It's possible to add perks in different x positions (heights) by changing the '-4' in screen loc. We can do this for progressive perks/side perks, or whatever you want.

					//This is the Vertical Tree

					var/tree_length_v = weap_order_v.len + 1 //This gives the full size of the list. For some reason, setting i=0 is problems

					node_x = 14 //For the perks
					node_xx = 14 //For the spacers

					var/node_y = -2
					var/node_yy = -3

					for(var/i=1, i<tree_length_v, i++)

						if(weap_order_v[i] == "-") //If we want this bit to be blank...
							node_x -= 2  //Make space!
							node_xx -= 2
							continue //Go to the next iteration of the loop

						if(weap_order_v[i] == "+") //If we want to go even higher up the tree...
							node_y += 2 //We allow it to go higher, but this will affect every other future node
							node_yy += 2 //Then we go to the next iteration of the loop.
							continue

						if(weap_order_v[i] == "v") //So we must bring it back down after doing something like that unless we want each future node to be...
							node_y -= 2 //...On that same level.
							node_yy -= 2 //Though we can also just put 'v' in the list to make the tree have vertical lines going down too!
							continue //Then we go to the next iteration of the loop.

						var/SkillTreeNode/node = new
						node.name = weap_order_v[i]

						node.Find_Mimic()
						node.screen_loc = "Tree1:-[node_x],[node_y]"
						for(var/obj/jutsu/O in src.contents)
							if(O.name == node.name)
								node.icon = 'purchased.dmi'

						var/NodeLines/noodle = new
						noodle.name = "Noodle[i]"
						noodle.icon_state = "Vertical"
						noodle.screen_loc = "Tree1:-[node_xx],[node_yy]"
						src.client.screen += node
						src.client.screen += noodle

						var/next_link = i+1
						if((weap_order_v[next_link] == "+") || (weap_order_v[next_link] == "v")) //If the next thing in the tree is just a perk higher or lower than the current one...
							continue //On the same x-axis, then we're not gonna change the x-axis value, yeah? Then we go to the next iteration of the loop.
						else
							node_x -= 2  //Otherwise, we move the tree along, as we should!
							node_xx -= 2


// Datums (Classes)

SkillTreeNode
	parent_type = /obj

	icon='PerkTreeCards.dmi'

	var
		obj/jutsu/mimic // This will be the Jutsu that the node refers to
						// We'll output the name of the mimic alongside other vars


	MouseEntered()
		overlays += 'TreeNodeHighlight.dmi'
		usr << sound('perk-mouse-over.wav',volume=50)

	MouseExited()
		overlays = new

	New()
		..()
		Find_Mimic()
		src.alpha=0
		animate(src,alpha=255,time=5)

	Click()
		if(mimic == null) return

	DblClick()
		for(var/obj/jutsu/O in archive)
			if(O.name == src.name)
				usr.databaseperk = O
				usr.BuySelectedPerk()


	proc
		Find_Mimic()
			for(var/obj/o in world_perks)
				if(o.name == src.name)
					src.mimic = o
					src.icon_state = o.icon_state
					return


NodeLines
	parent_type =/obj
	icon ='NodeLine.dmi'

	New()
		..()
		src.alpha=0
		animate(src,alpha=255,time=5)