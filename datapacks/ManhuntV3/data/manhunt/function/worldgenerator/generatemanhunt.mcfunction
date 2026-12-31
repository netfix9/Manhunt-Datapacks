#delete old worlds
worlds delete manhunt:overworld
worlds delete manhunt:the_nether
worlds delete manhunt:the_end


#generate dimensions using selected seeds
$worlds create manhunt:overworld from-dimension minecraft:overworld $(currentSeed)
$worlds create manhunt:the_nether from-dimension minecraft:the_nether $(currentSeed)
$worlds create manhunt:the_end from-dimension minecraft:the_end $(currentSeed)
scoreboard players set temp worldReady 1


#multiverse command to make a world group
execute in manhunt:overworld run worlds group join manhunt:main
execute in manhunt:the_end run worlds group join manhunt:main
execute in manhunt:the_nether run worlds group join manhunt:main


#pregen spawn area
chunky start manhunt:overworld square 0 0 250 250
chunky start manhunt:the_nether square 0 0 250 250

#set worldborders




