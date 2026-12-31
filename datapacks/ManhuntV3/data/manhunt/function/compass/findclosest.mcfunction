execute if score temp runnerDst > @s runnerDst run tag @a[team=runners] remove closestRunner
execute if score temp runnerDst > @s runnerDst run tag @s add closestRunner
execute if score temp runnerDst > @s runnerDst run scoreboard players operation temp runnerDst = @s runnerDst