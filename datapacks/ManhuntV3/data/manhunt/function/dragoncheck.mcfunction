execute as @s store result score @s dragonHealth run data get entity @s Health
execute as @s if score @s dragonHealth matches ..1 run scoreboard players set @s dragonDead 1
execute if score @s dragonDead matches 1 run function manhunt:gameend
