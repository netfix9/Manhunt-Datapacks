worlds tp manhunt:lobby @s



#if runner goes to lobby drop remaing runners by 1
execute if score temp gameHot matches 1 if entity @s[tag=runnerAlive] run scoreboard players remove temp runnersAlive 1

execute as @a[scores={lobby=1..}] run scoreboard players set @s lobby 0