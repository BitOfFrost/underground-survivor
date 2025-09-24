title @s actionbar [{"text":"☀ DANGER: SUNLIGHT ☀","color":"red"}]
execute unless entity @s[tag=underground-survivors.sunlight] run function underground-survivors:sunlight/start

scoreboard players remove @s underground-survivors.timer 1
particle minecraft:flame ~ ~1 ~ 0.3 0.3 0.3 0.02 5
execute if score @s underground-survivors.timer matches ..40 run damage @s 2 minecraft:on_fire
execute if score @s underground-survivors.timer matches ..20 run setblock ~ ~ ~ minecraft:fire
execute if score @s underground-survivors.timer matches 0 run kill @s
