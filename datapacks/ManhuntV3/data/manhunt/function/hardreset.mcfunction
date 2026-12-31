#this resets everything to lobby state
tag @a remove activePlayer
tag @a remove closestRunner
tag @a remove hunter
tag @a remove runnerAlive
tag @a remove runnerDead
tag @a remove spectator
tag @a remove trackerTemp
tag @a remove lobby


execute as @a run function manhunt:playerreset

team leave @a

execute as @a run worlds tp manhunt:lobby


#delete old worlds
worlds delete manhunt:overworld
worlds delete manhunt:the_nether
worlds delete manhunt:the_end
scoreboard players set temp worldReady 0

scoreboard players set temp dragonDead 0
scoreboard players set temp gameHot 0
scoreboard players set temp modeHitman 0
scoreboard players set temp modeInfection 0
scoreboard players set temp modePowers 0
scoreboard players set temp runnersAlive 0
scoreboard players set temp pregame 0
