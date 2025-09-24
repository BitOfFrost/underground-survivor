execute unless entity @s[tag=underground-survivors.rain] run return fail
effect clear @s minecraft:slowness
effect clear @s minecraft:mining_fatigue
tag @s remove underground-survivors.rain
