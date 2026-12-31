#reset dragon
scoreboard players set temp dragonDead 0
scoreboard players set temp compassCount 0


#set tags
execute as @a[team=runners] run tag @s add runnerAlive
execute as @a[team=runners] run tag @s add activePlayer

execute as @a[team=hunters] run tag @s add hunter
execute as @a[team=hunters] run tag @s add activePlayer

execute as @a[tag=activePlayer] run tag @s remove spectator

#count how many runners are there
scoreboard players set temp runnersAlive 0
execute as @a[team=runners] run scoreboard players add temp runnersAlive 1

#end preview mode
scoreboard players set temp pregame 0

#player reset
execute as @a[tag=activePlayer] run function manhunt:playerreset

#tp all players to runners choice
tp @a[tag=activePlayer] @r[team=runners,limit=1]
execute as @a[tag=activePlayer] at @s run spawnpoint @s ~ ~ ~

#change everyones gamemodes to make this shit seamless
gamemode survival @a[tag=activePlayer]

#start the game clock
scoreboard players set temp gameHot 1

#headstart
execute if score temp headStarter matches 0.. as @a[tag=hunter] run attribute @s minecraft:movement_speed base set 0
execute if score temp headStarter matches 0.. as @a[tag=hunter] run attribute @s minecraft:jump_strength base set 0
$execute if score temp headStarter matches 0.. as @a[tag=hunter] run effect give @s minecraft:blindness $(time) 100

execute if score temp headStarter matches 0.. run stopwatch create manhunt:headstart
