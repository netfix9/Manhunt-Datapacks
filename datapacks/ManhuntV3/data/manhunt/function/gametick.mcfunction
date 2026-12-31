
#grab runner location for each dimension
    #overworld
    execute as @a[team=runners] at @s if dimension manhunt:overworld store result score @s runnerLoc_overworldX run data get entity @s Pos[0]
    execute as @a[team=runners] at @s if dimension manhunt:overworld store result score @s runnerLoc_overworldY run data get entity @s Pos[1]
    execute as @a[team=runners] at @s if dimension manhunt:overworld store result score @s runnerLoc_overworldZ run data get entity @s Pos[2]
    #nether
    execute as @a[team=runners] at @s if dimension manhunt:the_nether store result score @s runnerLoc_netherX run data get entity @s Pos[0]
    execute as @a[team=runners] at @s if dimension manhunt:the_nether store result score @s runnerLoc_netherY run data get entity @s Pos[1]
    execute as @a[team=runners] at @s if dimension manhunt:the_nether store result score @s runnerLoc_netherZ run data get entity @s Pos[2]
    #end
    execute as @a[team=runners] at @s if dimension manhunt:the_end store result score @s runnerLoc_endX run data get entity @s Pos[0]
    execute as @a[team=runners] at @s if dimension manhunt:the_end store result score @s runnerLoc_endY run data get entity @s Pos[1]
    execute as @a[team=runners] at @s if dimension manhunt:the_end store result score @s runnerLoc_endZ run data get entity @s Pos[2]

#determine which runner is closest and update compass
execute as @a[team=hunters] at @s if dimension manhunt:overworld run function manhunt:compass/overworldcheck
execute as @a[team=hunters] at @s if dimension manhunt:the_nether run function manhunt:compass/nethercheck
execute as @a[team=hunters] at @s if dimension manhunt:the_end run function manhunt:compass/endcheck

#dragon death detection
execute in manhunt:the_end as @e[type=ender_dragon,limit=1] run function manhunt:dragoncheck

#runner death detection
function manhunt:runnercheck

#headstart
execute store result score temp timeTemp run stopwatch query manhunt:headstart 1
execute if score temp timeTemp >= temp headStarter run function manhunt:releasehunters

