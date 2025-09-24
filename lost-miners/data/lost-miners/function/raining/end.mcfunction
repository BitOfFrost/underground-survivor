
execute unless entity @s[tag=lost-miners.raining] run return fail

effect clear @s minecraft:slowness
effect clear @s minecraft:weakness

tag @s remove lost-miners.raining