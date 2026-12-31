execute as @a[scores={hunter=1..}] if score temp gameHot matches 0 run team join hunters
execute as @a[scores={hunter=1..}] if score temp gameHot matches 0 run tag @s remove spectator

#exception for late join
execute as @a[scores={hunter=1..},tag=!activePlayer] if score temp gameHot matches 1 run team join hunters

#exception for infection mode
