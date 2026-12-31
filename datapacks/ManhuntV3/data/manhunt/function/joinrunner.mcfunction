execute as @a[scores={runner=1..}] if score temp gameHot matches 0 run team join runners
execute as @a[scores={runner=1..}] if score temp gameHot matches 0 run tag @s remove spectator
#no exception for runner late join