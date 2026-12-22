# 从原版和地图题库随机抽题
scoreboard players operation quizzer.total_q board = quizzer.count board
data modify storage quizzer:state selected set value []

scoreboard players set quizzer.draw.pos board 0
function minecraft:quizzer/state/draw_loop
