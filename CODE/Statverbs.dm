/mob/var/using_strength = 1
/mob/var/using_agility = 1
/mob/var/using_endurance = 1

/mob/var/using_vitality = 10
/mob/var/using_control = 1
/mob/var/using_stamina = 10

/mob/var/using_speed = 1

/mob

	verb

		set_stamina()
			set hidden = 1

			var/mob/controlMob = usr
			if(controlMob.MindTransfer) controlMob=controlMob.MindTransfer
			var/c = input(usr,"Your current stamina is [chakra / 10]/[stamina + stamina_boost()]. Set your stamina to?", "Your stamina", chakra / 10) as num

			c = round(c)

			if(!c) return

			var/a = round(chakra / 10)

			chakra = c * 10

			var/d = a - c

			if(character_box)
				character_box.update_bars(src)
			for(var/mob/M in hearers(16,controlMob))
				if(M.MindTransfer) if(M == M.MindTransfer.MindAfflicted) continue
				if(M.MindAfflicted)
					M.MindAfflicted << output("<i>[M.MindAfflicted.getStrangerName(src)] sets their stamina from [a]/[stamina + stamina_boost()] to [c]/[stamina + stamina_boost()] ([d < 1 ? "+[-1 * d]" : "-[d]"]).</i>", "outputall.output")
				else M << output("<i>[M.getStrangerName(src)] sets their stamina from [a]/[stamina + stamina_boost()] to [c]/[stamina + stamina_boost()] ([d < 1 ? "+[-1 * d]" : "-[d]"]).</i>", "outputall.output")

		tile_movement()
			set hidden = 1
			set category = "Combat"
			var/mob/controlMob = usr
			if(controlMob.MindTransfer) controlMob=controlMob.MindTransfer
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_speed) boost += P.boost_speed
			for(var/mob/M in hearers(16,controlMob))
				if(M.MindTransfer) if(M == M.MindTransfer.MindAfflicted) continue
				if(M.MindAfflicted)
					M.MindAfflicted << output("<i>[M.MindAfflicted.getStrangerName(src)] can move [round(3 + (speed+boost)/10)] tiles a turn.</i>", "outputall.output")
				else
					M << output("<i>[M.getStrangerName(src)] can move [round(3 + (speed+boost)/10)] tiles a turn.</i>", "outputall.output")

		strength()
			set hidden = 1
			set category = "Combat"
			var/boost = 0
			var/mob/controlMob = usr
			if(controlMob.MindTransfer) controlMob=controlMob.MindTransfer

			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_strength) boost += P.boost_strength

			var/amount = input("Your strength is [strength] + ([boost]) = [strength + boost]. Use how much strength?", "Use strength", (strength + boost)) as num
			amount = min(strength + boost, amount)
			using_strength = max(1, amount)

			for(var/mob/M in hearers(16,controlMob))
				if(M.MindTransfer) if(M == M.MindTransfer.MindAfflicted) continue
				if(M.MindAfflicted)
					M.MindAfflicted << output("<i>[M.MindAfflicted.getStrangerName(src)] is using [amount] strength.</i>", "outputall.output")
				else M << output("<i>[M.getStrangerName(src)] is using [amount] strength.</i>", "outputall.output")

		agility()
			set hidden = 1
			set category = "Combat"
			var/boost = 0
			var/mob/controlMob = usr
			if(controlMob.MindTransfer) controlMob=controlMob.MindTransfer

			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_agility) boost += P.boost_agility

			var/amount = input("Your agility is [agility] + ([boost]) = [agility + boost]. Use how much agility?", "Use agility", (agility + boost)) as num
			amount = min(agility + boost, amount)
			using_agility = max(1, amount)

			for(var/mob/M in hearers(16,controlMob))
				if(M.MindTransfer) if(M == M.MindTransfer.MindAfflicted) continue
				if(M.MindAfflicted)
					M.MindAfflicted << output("<i>[M.MindAfflicted.getStrangerName(src)] is using [amount] agility.</i>", "outputall.output")
				else M << output("<i>[M.getStrangerName(src)] is using [amount] agility.</i>", "outputall.output")

		endurance()
			set hidden = 1
			set category = "Combat"
			var/boost = 0
			var/mob/controlMob = usr
			if(controlMob.MindTransfer) controlMob=controlMob.MindTransfer

			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_endurance) boost += P.boost_endurance

			var/amount = input("Your endurance is [endurance] + ([boost]) = [endurance + boost]. Use how much endurance?", "Use endurance", (endurance + boost)) as num
			amount = min(endurance + boost, amount)
			using_endurance = max(1, amount)

			for(var/mob/M in hearers(16,controlMob))
				if(M.MindTransfer) if(M == M.MindTransfer.MindAfflicted) continue
				if(M.MindAfflicted)
					M.MindAfflicted << output("<i>[M.MindAfflicted.getStrangerName(src)] is using [amount] endurance.</i>", "outputall.output")
				else M << output("<i>[M.getStrangerName(src)] is using [amount] endurance.</i>", "outputall.output")

		stamina()
			set hidden = 1
			set category = "Combat"
			var/boost = 0
			var/mob/controlMob = usr
			if(controlMob.MindTransfer) controlMob=controlMob.MindTransfer

			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_endurance) boost += P.boost_endurance

			for(var/mob/M in hearers(16,controlMob))
				if(M.MindTransfer) if(M == M.MindTransfer.MindAfflicted) continue
				if(M.MindAfflicted)
					M.MindAfflicted << output("<i>[M.MindAfflicted.getStrangerName(src)]'s stamina is [stamina] + ([boost]) = [stamina + boost]</i>", "outputall.output")
				else M << output("<i>[M.getStrangerName(src)]'s stamina is [stamina] + ([boost]) = [stamina + boost]</i>", "outputall.output")


		control()
			set hidden = 1
			set category = "Combat"
			var/boost = 0
			var/mob/controlMob = usr
			if(controlMob.MindTransfer) controlMob=controlMob.MindTransfer

			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_control) boost += P.boost_control

			var/amount = input("Your control is [control] + ([boost]) = [control + boost]. Use how much control?", "Use control", (control + boost)) as num
			amount = min(control + boost, amount)
			using_control = max(1, amount)

			for(var/mob/M in hearers(16,controlMob))
				if(M.MindTransfer) if(M == M.MindTransfer.MindAfflicted) continue
				if(M.MindAfflicted)
					M.MindAfflicted << output("<i>[M.MindAfflicted.getStrangerName(src)] is using [amount] control.</i>", "outputall.output")
				else M << output("<i>[M.getStrangerName(src)] is using [amount] control.</i>", "outputall.output")


		speed()
			set hidden = 1
			set category = "Combat"
			var/boost = 0
			var/mob/controlMob = usr
			if(controlMob.MindTransfer) controlMob=controlMob.MindTransfer

			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_speed) boost += P.boost_speed

			var/amount = input("Your speed is [speed] + ([boost]) = [speed + boost]. Use how much speed?", "Use speed", (speed + boost)) as num
			amount = min(speed + boost, amount)
			using_speed = max(1, amount)

			for(var/mob/M in hearers(16,controlMob))
				if(M.MindTransfer) if(M == M.MindTransfer.MindAfflicted) continue
				if(M.MindAfflicted)
					M.MindAfflicted << output("<i>[M.MindAfflicted.getStrangerName(src)] is using [amount] speed.</i>", "outputall.output")
				else M << output("<i>[M.getStrangerName(src)] is using [amount] speed.</i>", "outputall.output")






mob/var/featsOn = 1

/mob/var/decline_age = 35
/mob/var/decline_period = 20     /* 20 years, decline at 30, decline ends at 50 at 66% */
/mob/var/percentage_decline = 34 /* the player loses 34% of their power at their prime, ending at 66% of their original strength */


/mob
	proc
		studious_boost()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				switch(P.name)
					if("Studious 1")
						boost += 5
					if("Studious 2")
						boost += 10
					if("Studious 3")
						boost += 15
					if("Studious 4")
						boost += 20
			return boost

		strength_boost()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk")
					if(P.boost_strength) boost += P.boost_strength

			var/total_str = strength + boost
			var/years_into_decline = min(max(0, Age - decline_age), decline_period)
			var/percentage_loss = round(percentage_decline * (years_into_decline / decline_period))
			var/decline_loss = round((total_str * percentage_loss) / 100)

			return boost - decline_loss

		agility_boost()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_agility) boost += P.boost_agility

			var/total_agi = agility + boost
			var/years_into_decline = min(max(0, Age - decline_age), decline_period)
			var/percentage_loss = round(percentage_decline * (years_into_decline / decline_period))
			var/decline_loss = round((total_agi * percentage_loss) / 100)

			return boost - decline_loss

		endurance_boost()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_endurance) boost += P.boost_endurance

			var/total_end = endurance + boost
			var/years_into_decline = min(max(0, Age - decline_age), decline_period)
			var/percentage_loss = round(percentage_decline * (years_into_decline / decline_period))
			var/decline_loss = round((total_end * percentage_loss) / 100)

			return boost - decline_loss

		stamina_boost()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_stamina) boost += P.boost_stamina

			var/total_stam = stamina + boost
			var/years_into_decline = min(max(0, Age - decline_age), decline_period)
			var/percentage_loss = round(percentage_decline * (years_into_decline / decline_period))
			var/decline_loss = round((total_stam * percentage_loss) / 100)

			return boost - decline_loss

		control_boost()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_control) boost += P.boost_control

			//var/total_con = control + boost
			//var/years_into_decline = min(max(0, Age - decline_age), decline_period)
			//var/percentage_loss = round(percentage_decline * (years_into_decline / decline_period))
			//var/decline_loss = round((total_con * percentage_loss) / 100)

			return boost// - decline_loss

		speed_boost()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_speed) boost += P.boost_speed

			var/total_spd = speed + boost
			var/years_into_decline = min(max(0, Age - decline_age), decline_period)
			var/percentage_loss = round(percentage_decline * (years_into_decline / decline_period))
			var/decline_loss = round((total_spd * percentage_loss) / 100)

			return boost - decline_loss

		vitality_boost()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_vitality) boost += P.boost_vitality
			return boost


		chakra_boost_pool()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_chakra_pool) boost += P.boost_chakra_pool
			return boost
		stamina_boost_pool()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_stamina_pool) boost += P.boost_stamina_pool
			return boost
		calories_boost_pool()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_calories_pool) boost += P.boost_calories_pool
			return boost

		swarms_boost_pool()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_swarms_pool) boost += P.boost_swarms_pool
			return boost

		hydration_stacks_boost_pool()
			var/boost = 0
			for(var/obj/jutsu/P in src)
				if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
					if(P.boost_swarms_pool) boost += P.boost_swarms_pool
			return boost


mob
	proc
		get_feat(stat,level)