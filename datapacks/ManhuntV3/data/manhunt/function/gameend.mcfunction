#protocol for hunter victory
execute if score temp runnersAlive matches 0 run title @a title {"bold":true,"color":"red","italic":true,"text":"The Hunters Win!"}

#protocol for runner victory
execute if score temp dragonDead matches 1 run title @a title {"bold":true,"color":"blue","italic":true,"text":"The Runners Win!"}

#grace period between next round
execute as @a[tag=activePlayer] run function manhunt:playerreset
tag @a remove hunter
tag @a remove runnerAlive
tag @a remove runnerDead
tag @a remove trackerTemp

#through gamemode enforcer this changes gamemode to spectator
tag @a[tag=activePlayer] add spectator
tag @a[tag=activePlayer] remove activePlayer

tellraw @a {"bold":true,"color":"gold","text":"Use /trigger lobby to return to the lobby for the next game!"}

#game is over
scoreboard players set temp gameHot 0