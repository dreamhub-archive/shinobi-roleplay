
mob
	verb
		Self_Assess()
			usr<<browse("\
			<body bgcolor=black><font color=red><center><font size=+2>[src] Assess</center>\
			<font color=green>Clan:<font color=white> [src.Clan]<br>\
			<font color=green>Current Stat Cap:<font color=white> [round((total_stats() + stat_points) / 3)]<br>\
			<font color=green>Chakra Pool:<font color=white> [get_grade_stat( ( (src.control + src.stamina) / 2 ) + chakra_boost_pool() )]<br>\
			<font color=green>Stamina Pool: <font color=white>[get_grade_stat(stamina+stamina_boost_pool(),1)]<br>\
			<font color=green>Strength:<font color=white> [src.strength] + ([src.strength_boost()]) - [get_grade_stat(src.strength+src.strength_boost())]<br>\
		//	<font color=green>Agility:<font color=white> [src.agility] + ([src.agility_boost()]) - [get_grade_stat(src.agility+src.agaility_boost())]<br>\
			<font color=green>Stamina:<font color=white> [src.stamina] + ([src.stamina_boost()]) - [get_grade_stat(src.stamina+src.stamina_boost(),1)]<br>\
			<font color=green>Speed:<font color=white> [src.speed] + ([src.speed_boost()]) - [get_grade_stat(src.speed+src.speed_boost())]<br>\
			<font color=green>Control:<font color=white> [src.control] + ([src.control_boost()]) - [get_grade_stat(src.control+ src.control_boost())]<br>\
			<font color=green>Endurance:<font color=white> [src.endurance] + ([src.endurance_boost()]) - [get_grade_stat(src.endurance + src.endurance_boost())]<br>\
			<font color=green>Rank:<font color=white> [src.Class] ([get_rank_grade(src)])([src.Village])<br>\
			<font color=green>Progress Points:<font color=white> [src.progress_points] points<br>\
			<font color=green>Points:<font color=white> [src.stat_points]<br>","window= ")