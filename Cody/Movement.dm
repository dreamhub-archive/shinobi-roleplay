mob/var
    MovementTiles = 3
    MaxMovementTiles = 3
    UsingMoveTiles = 0
    list/MovementGhosts = list()
mob/MovementGhost
mob/verb
    Use_Movement()
        if(usr.MovementGhosts.len == 0)
            var/movetype = input("Do you want to Sprint or Walk?") in list ("Sprint","Walk","Cancel")
            var/boost = 0
            for(var/obj/jutsu/P in src)
                if(P.jutsu_type == "perk" || (P.jutsu_type == "buff" && P.active))
                    if(P.boost_speed) boost += P.boost_speed
            if(movetype == "Sprint")
                usr.MaxMovementTiles = round(3 + ((speed+boost)/8))
                usr.MovementTiles = usr.MaxMovementTiles
            if(movetype == "Walk")
                usr.MaxMovementTiles = round(1 + ((speed+boost)/20))
                usr.MovementTiles = usr.MaxMovementTiles           
            usr.UsingMoveTiles = 1
            var/mob/A=new/mob/MovementGhost
            A.icon=usr.icon
            A.overlays.Add(usr.overlays)
            A.name = "Movement Placeholder"
            A.loc = usr.loc
            A.alpha = 100
            usr.MovementGhosts += A
        else
            usr.Clear_Movement()
    Clear_Movement()
        for(var/mob/MovementGhost/A in usr.MovementGhosts)
            del(A)
        UsingMoveTiles = 0
        MovementGhosts = list()

    Reset_Location()
        for(var/mob/MovementGhost/A in usr.MovementGhosts)
            usr.loc = A.loc
            usr.dir = A.dir
client/Move()
    if(!usr.MovementTiles && usr.UsingMoveTiles)
        return
    if(usr.UsingMoveTiles)
        usr.MovementTiles--
    ..()