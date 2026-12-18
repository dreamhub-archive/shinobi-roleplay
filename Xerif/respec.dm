
/mob/proc/respec_perks()
	for(var/obj/jutsu/perk in src)
		if(perk.name == "Bandit") continue
		if(perk.jutsu_type == "perk")
			del(perk)

	progress_points = lifetime_progress_points
	spec_points = 2

/mob/proc/respec_jutsu()
	for(var/obj/jutsu/perk in src)
		if(perk.name == "Bandit") continue
		if(perk.jutsu_type == "Jutsu" || perk.jutsu_type == null || perk.jutsu_type == "")
			del(perk)

/mob/proc/respec_points()

	//var/rerolled_points = total_stats()

	strength = 1
	endurance = 1
	speed = 1
	agility = 1
	stamina = 1
	control = 1

	stat_points = lifetime_progress_points

/archive/var/respec_new_logins = 1

/mob/var/respec_check = 1
/mob/proc/complete_respec()
	var/text = ""
	for(var/obj/jutsu/perk in src)
		text += "[perk.name], "
	src << "Refunded [text]"
	respec_perks()
	respec_jutsu()
	respec_points()
	give_starter_perk()
	src << "Your stats & perks have been reset and all points refunded."

/mob/proc/respec_check()
	/*if(archive.respec_new_logins && respec_check < 2)
		respec_check = 2
		complete_respec()*/

/mob/Admin3/verb/Complete_Respec(mob/m as mob in world)
	set category = "Admin"
	m.complete_respec()

/mob/Admin3/verb/Perk_Respec(mob/m as mob in world)
	set category = "Admin"
	m.respec_perks()
	m.respec_points()
	m << "Your stats & perks have been reset and all points refunded."
