
forceload add -1 -1 1 1

fill -2 13 -6 10 26 6 minecraft:air replace
place template lost-miners:spawn -2 13 -6
function lost-miners:setworldspawn
execute as @a run function lost-miners:setspawnpoint
tp @a 0 15 0 -90 0
tag @a add lost-miners.spawned
data modify storage lost-miners:spawn spawned set value 1b

forceload remove all
