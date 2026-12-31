#update how many runners are alive
execute as @a[team=runners,tag=runnerAlive] if score @s playerHealth matches 0 run scoreboard players remove temp runnersAlive 1

#mark the dead runner as dead
execute as @a[team=runners] if score @s playerHealth matches 0 run tag @s add runnerDead
execute as @a[team=runners] if score @s playerHealth matches 0 run tag @s add spectator
execute as @a[team=runners,tag=runnerDead] run tag @s remove runnerAlive

#if infection mode, change the runner to a hunter
execute if score temp modeInfection matches 1 as @a[tag=runnerDead] run team join hunters @s
execute if score temp modeInfection matches 1 as @a[tag=runnerDead] run tag @s remove runnerDead

#if there are no runners left, end the game
execute if score temp runnersAlive matches 0 run function manhunt:gameend