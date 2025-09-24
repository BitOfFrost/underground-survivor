
execute unless entity @s[tag=lost-miners.sunlight] run return fail

tag @s remove lost-miners.sunlight
scoreboard players reset @s lost-miners.timer