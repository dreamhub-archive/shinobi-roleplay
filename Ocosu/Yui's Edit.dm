obj
	trainin
		TDummy
			icon = 'Training Dummy.dmi'
			layer=999999
		TTarget
			icon = 'Target Practice.dmi'
			layer=999999
			target1
				icon_state = "1"
			target2
				icon_state = "2"
			target3
				icon_state = "3"
			target4
				icon_state = "4"
			target5
				icon_state = "5"


turf/TeleporterAmeOutTwo
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					M<<output("You need to wait atleast one IC day before moving maps again!","OOCout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(2,M.y,11)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(9)






turf/TeleporterAmeInTwo
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					M<<output("You need to wait atleast one IC day before moving maps again!","OOCout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(299,M.y,6)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(9)


turf/TeleporterForestTwo
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					M<<output("You need to wait atleast one IC day before moving maps again!","OOCout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(2,M.y,9)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(9)


turf/TeleporterIwaOut
	Enter(mob/M)
		if(istype(M, /mob/))
			if(M.client)
				if(M.LastTravel["Day"]>=Day&&M.LastTravel["Month"]>=Month&&M.LastTravel["Year"]>=Year)
					M<<output("You need to wait atleast one IC day before moving maps again!","ICout")
					M<<output("You need to wait atleast one IC day before moving maps again!","OOCout")
					return
				M.LastTravel["Day"]=Day
				M.LastTravel["Month"]=Month
				M.LastTravel["Year"]=Year
				for(var/mob/X in world)
					if(X.name==M.grabbee | X.grabber==usr.name)
						viewers(9) << output("[M] loses their grip on [M.grabbee].","ICout")
						X.grabber=null
						M.grabbee=null
						M.attacking=0
						X.pixel_y=0
						X.pixel_x=0
				M.sd_SetLuminosity(0)
				M.loc = locate(299,M.y,3)
				M.overlays -= 'Swim.dmi'
				M.swim=0
				var/Torch=0
				for(var/obj/items/Weapon/Torch/T in M.contents)
					if(T.worn) Torch=1
				if(Torch)
					M.sd_SetLuminosity(9)