#reset timeTemp to zero
scoreboard players set temp timeTemp 0

#reset attributes
execute as @a[tag=hunter] run attribute @s minecraft:movement_speed base reset
execute as @a[tag=hunter] run attribute @s minecraft:jump_strength base reset

#end the stopwatch
stopwatch remove manhunt:headstart