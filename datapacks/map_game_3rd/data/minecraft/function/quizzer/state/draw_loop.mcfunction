# 同场不重复
execute if score quizzer.draw.pos board >= quizzer.total_q board run return 0

execute store result score quizzer.rand board run random value 0..109
function minecraft:quizzer/state/check_dup
execute if score quizzer.dup board matches 1 run return run function minecraft:quizzer/state/draw_loop

execute store result storage quizzer:temp rand.idx int 1 run scoreboard players get quizzer.rand board
data modify storage quizzer:state selected append from storage quizzer:temp rand.idx
scoreboard players add quizzer.draw.pos board 1
function minecraft:quizzer/state/draw_loop
