#teleport all players to manhunt overworld
execute as @a[team=runners] run worlds tp manhunt:overworld
execute as @a[team=hunters] run worlds tp manhunt:overworld
execute as @a[team=spectators] run worlds tp manhunt:overworld

#set game state to pregame
scoreboard players set temp pregame 1

#all players should have spectator tag from last round, players get it assigned anyways in second.mcfunction