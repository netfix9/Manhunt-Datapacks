#counting ticks for second function
scoreboard players add temp tickLoop 1
execute if score temp tickLoop matches 20 run function manhunt:second
#counter gets reset in the function

#ran every tick only during the game to prevent wierd behaviour when game isnt running and lag
execute if score temp gameHot matches 1 run function manhunt:gametick

#trigger commands
function manhunt:check_trigger

#grab spawn
