scoreboard players enable @a lobby
scoreboard players enable @a runner
scoreboard players enable @a hunter
#scoreboard players enable @a spectate
scoreboard players enable @a preview
scoreboard players enable @a start
scoreboard players enable @a generate
scoreboard players enable @a headstart

#lobby
execute as @a[scores={lobby=1..}] run function manhunt:lobby

#join hunters
execute as @a[scores={hunter=1..}] run function manhunt:joinhunter
execute as @a[scores={hunter=1..}] run scoreboard players set @s hunter 0

#join runners
execute as @a[scores={runner=1..}] run function manhunt:joinrunner
execute as @a[scores={runner=1..}] run scoreboard players set @s runner 0

#preview and start pregame
execute as @a[scores={preview=1..}] if score temp worldReady matches 1 run function manhunt:pregame
execute as @a[scores={preview=1..}] run scoreboard players set @s preview 0

#start
execute as @a[scores={start=1..}] run function manhunt:gamestart with storage manhunt:headstart
execute as @a[scores={start=1..}] run scoreboard players set @s start 0

#generate world with manhunt:seeddata
execute as @a[scores={generate=1..}] store result storage manhunt:seedlist selector int 1 run random value 0..14
execute as @a[scores={generate=1..}] run function manhunt:worldgenerator/pickseed with storage manhunt:seedlist
execute as @a[scores={generate=1..}] run scoreboard players set @s generate 0

#headstart
execute as @a[scores={headstart=1..}] run scoreboard players operation temp headStarter = @s headstart
execute as @a[scores={headstart=1..}] store result storage manhunt:headstart time int 1 run scoreboard players get temp headStarter
execute as @a[scores={headstart=1..}] run scoreboard players set @s headstart 0