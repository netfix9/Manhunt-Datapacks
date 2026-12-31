#reset tick counter
scoreboard players set temp tickLoop 0

#make sure hunters have a compass
execute if score temp gameHot matches 1 as @a[team=hunters] unless items entity @s inventory.* minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}] unless items entity @s hotbar.* minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}] unless items entity @s weapon.offhand minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}] unless items entity @s player.crafting.* minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}] unless items entity @s player.cursor minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}] run give @s minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}]
execute if score temp gameHot matches 1 as @a[team=hunters] store result score @s compassCount run clear @s minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}] 0

execute if score temp gameHot matches 1 as @a[team=hunters,scores={compassCount=2..}] run clear @s minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}]
execute if score temp gameHot matches 1 as @a[team=hunters,scores={compassCount=2..}] run give @s minecraft:compass[minecraft:custom_data={Manhunt_tracker:1b}]

kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{Manhunt_tracker:1b}}}}]

#gamemode enforcement
    #lobby - adventure
    execute as @a[tag=lobby,tag=!debug] run gamemode adventure @s

    #specatate
    execute as @a[tag=spectator,tag=!debug] run gamemode spectator @s

    #survival
    execute as @a[tag=activePlayer,tag=!debug] run gamemode survival @s
    #debug/admin

#tag enforcement
#new players in game preview
execute as @a[tag=!spectator] at @s if score temp pregame matches 1 if dimension manhunt:overworld run tag @s add spectator

#players who left during preview and returned midgame
execute as @a[tag=spectator,team=!spectators] if score temp gameHot matches 1 run team join spectators

#players who left mid game and returned post-game or preview
execute as @a[tag=activePlayer] if score temp gameHot matches 0 run team leave @s
execute as @a[tag=activePlayer] if score temp gameHot matches 0 run tag @s remove hunter
execute as @a[tag=activePlayer] if score temp gameHot matches 0 run tag @s remove runnerAlive
execute as @a[tag=activePlayer] if score temp gameHot matches 0 run tag @s add spectator
execute as @a[tag=activePlayer] if score temp gameHot matches 0 run tag @s remove activePlayer
    
#spectators with the wrong tag
execute as @a[team=spectators,tag=activePlayer] run tag @s remove activePlayer
execute as @a[team=spectators,tag=runnerAlive] run tag @s remove runnerAlive
execute as @a[team=spectators,tag=hunter] run tag @s remove hunter