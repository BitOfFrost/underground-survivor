
title @s actionbar [{"text":"⚠","color":"gold"}, {"text":" ☀ ","color":"yellow"}, {"text":"⚠","color":"gold"}] 
execute unless entity @s[tag=lost-miners.sunlight] run function lost-miners:sunlight/start

scoreboard players remove @s lost-miners.timer 1
setblock ~ ~ ~ fire
execute if score @s lost-miners.timer matches ..20 run summon tnt ~ ~ ~ {explosion_power:3,fuse:0}
execute if score @s lost-miners.timer matches 0 run kill @s