/mob/proc/give_starter_perk()
	var/to_give
	if(Clan != "None")
		to_give = "[src.Clan] Clan"
	else
		return
	/*
	if(prob(1))
		if(!src.Uchiha && !src.Senju && !src.Kaguya && !src.Hyuuga && !src.Hozuki && !src.Karasu && !src.Memori && !src.Akimichi && !src.Aburame && !src.Inuzuka && !src.Yuki)
			switch(rand(1, 9))
				if(1)
					if(prob(50))
						to_give = "Kekkei Genkai - Boil"
						src.PrimaryElement="Water"
						src.SecondaryElement="Fire"
				if(2)
					if(prob(50))
						to_give = "Kekkei Genkai - Explosion"
						src.PrimaryElement="Lightning"
						src.SecondaryElement="Fire"
				if(3)
					if(prob(50))
						to_give = "Kekkei Genkai - Ice"
						src.PrimaryElement="Water"
						src.SecondaryElement="Wind"
				if(4)
					if(prob(50))
						to_give = "Kekkei Genkai - Lava"
						src.PrimaryElement="Fire"
						src.SecondaryElement="Earth"
				if(5)
					if(prob(50))
						to_give = "Kekkei Genkai - Magnetism"
						src.PrimaryElement="Lightning"
						src.SecondaryElement="Wind"
				if(6)
					if(prob(50))
						to_give = "Kekkei Genkai - Scorch"
						src.PrimaryElement="Fire"
						src.SecondaryElement="Wind"
				if(7)
					if(prob(50))
						to_give = "Kekkei Genkai - Storm"
						src.PrimaryElement="Lightning"
						src.SecondaryElement="Water"
				if(8)
					if(prob(50))
						to_give = "Kekkei Genkai - Wood"
						src.PrimaryElement="Earth"
						src.SecondaryElement="Water"*/
	var/list/L = list()
	for(var/obj/jutsu/P in archive.contents)
		if(P.jutsu_type == "perk")
			L += P
	for(var/obj/jutsu/P in L)
		if(P.name == to_give)
			world<<P
			givePerk(to_give)
			spec_points--