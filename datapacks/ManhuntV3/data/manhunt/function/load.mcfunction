#make all the teams runners and hunters and spectators and dead
team add hunters "Hunters"
team add runners "Runnners"
team add spectators "Spectators"
#set the right colors
team modify hunters color red
team modify runners color blue
team modify spectators color gray

#making scoreboards to keep track of runner location
scoreboard objectives add runnerLoc_overworldX dummy
scoreboard objectives add runnerLoc_overworldY dummy
scoreboard objectives add runnerLoc_overworldZ dummy

scoreboard objectives add runnerLoc_netherX dummy
scoreboard objectives add runnerLoc_netherY dummy
scoreboard objectives add runnerLoc_netherZ dummy

scoreboard objectives add runnerLoc_endX dummy
scoreboard objectives add runnerLoc_endY dummy
scoreboard objectives add runnerLoc_endZ dummy

#scoreboard to keep track of hunter location for distance calculation used in overworldcheck
scoreboard objectives add hunterLoc_X dummy
scoreboard objectives add hunterLoc_Y dummy
scoreboard objectives add hunterLoc_Z dummy

#scoreboard for distance calulation math, used in overworldcheck
scoreboard objectives add savedLoc_X dummy
scoreboard objectives add savedLoc_Y dummy
scoreboard objectives add savedLoc_Z dummy
scoreboard objectives add runnerDst dummy

#scoreboard to keep track of dragon health
scoreboard objectives add dragonHealth dummy
#boolean is dragon dead?
scoreboard objectives add dragonDead dummy

#keep track of how many runners there are
scoreboard objectives add runnersAlive dummy
scoreboard objectives add playerHealth health

#how many compass do the hunters have?
scoreboard objectives add compassCount dummy

#scoreboard for second to update stuff every second instead of tick
scoreboard objectives add tickLoop dummy
scoreboard players set temp tickLoop 0

#scoreboards to keep track of game modes
scoreboard objectives add modeInfection dummy
scoreboard objectives add modeHitman dummy
scoreboard objectives add modePowers dummy

#trigger commands
scoreboard objectives add hunter trigger
scoreboard objectives add runner trigger
scoreboard objectives add lobby trigger
scoreboard objectives add spectate trigger
scoreboard objectives add preview trigger
scoreboard objectives add start trigger
scoreboard objectives add generate trigger
scoreboard objectives add headstart trigger

#boolean for what state the game is in
scoreboard objectives add gameHot dummy
scoreboard players set temp gameHot 0
scoreboard objectives add pregame dummy

#do manhunt:overworld... exist? boolean
scoreboard objectives add worldReady dummy

#scoreboard for headstart timer
scoreboard objectives add headStarter dummy
scoreboard objectives add timeTemp dummy


#add the generated dimensions to the manhunt group
worlds group create manhunt:main

tellraw @a {"text":"Buckeye Manhunt 26.4 Loaded","bold":true,"color":"gold"}

#load the seed list into data
function manhunt:worldgenerator/loadseedlist