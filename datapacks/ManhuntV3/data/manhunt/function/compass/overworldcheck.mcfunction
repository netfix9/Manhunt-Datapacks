#this is run as @a[team=hunters]

tag @s add trackerTemp

#get hunter location stored with each hunter
execute as @s store result score @s hunterLoc_X run data get entity @s Pos[0]
execute as @s store result score @s hunterLoc_Y run data get entity @s Pos[1]
execute as @s store result score @s hunterLoc_Z run data get entity @s Pos[2]

#copy runner locations to not mess with data
execute as @a[team=runners] run scoreboard players operation @s savedLoc_X = @s runnerLoc_overworldX
execute as @a[team=runners] run scoreboard players operation @s savedLoc_Y = @s runnerLoc_overworldY
execute as @a[team=runners] run scoreboard players operation @s savedLoc_Z = @s runnerLoc_overworldZ

#get distance between each runner and the tracked hunter on each axis
execute as @a[team=runners] run scoreboard players operation @s savedLoc_X -= @a[tag=trackerTemp,limit=1] hunterLoc_X
execute as @a[team=runners] run scoreboard players operation @s savedLoc_Y -= @a[tag=trackerTemp,limit=1] hunterLoc_Y
execute as @a[team=runners] run scoreboard players operation @s savedLoc_Z -= @a[tag=trackerTemp,limit=1] hunterLoc_Z

#square each distance
execute as @a[team=runners] run scoreboard players operation @s savedLoc_X *= @s savedLoc_X
execute as @a[team=runners] run scoreboard players operation @s savedLoc_Y *= @s savedLoc_Y
execute as @a[team=runners] run scoreboard players operation @s savedLoc_Z *= @s savedLoc_Z

#total
#reset it to zero
execute as @a[team=runners] run scoreboard players set @s runnerDst 0
execute as @a[team=runners] run scoreboard players operation @s runnerDst += @s savedLoc_X
execute as @a[team=runners] run scoreboard players operation @s runnerDst += @s savedLoc_Y
execute as @a[team=runners] run scoreboard players operation @s runnerDst += @s savedLoc_Z

#find the runner thats closest to hunter with trackerTemp and give them tag closestRunner
scoreboard players set temp runnerDst 2147483647
execute as @a[team=runners,tag=runnerAlive] run function manhunt:compass/findclosest

#get runner Location and store as variable
execute as @a[tag=closestRunner,limit=1] store result storage manhunt:compassdata X int 1 run scoreboard players get @s runnerLoc_overworldX
execute as @a[tag=closestRunner,limit=1] store result storage manhunt:compassdata Y int 1 run scoreboard players get @s runnerLoc_overworldY
execute as @a[tag=closestRunner,limit=1] store result storage manhunt:compassdata Z int 1 run scoreboard players get @s runnerLoc_overworldZ

execute if entity @a[tag=closestRunner] as @a[tag=trackerTemp] run function manhunt:compass/updatecompassoverworld with storage manhunt:compassdata

tag @s remove trackerTemp