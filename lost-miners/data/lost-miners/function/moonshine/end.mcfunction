
execute unless entity @s[tag=lost-miners.moonshine] run return fail

effect clear @s minecraft:hunger
effect clear @s minecraft:weakness

tag @s remove lost-miners.moonshine