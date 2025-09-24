forceload add -2 -2 2 2

# clear area
fill -3 12 -3 3 25 3 minecraft:air replace

# build a simple underground spawn structure
fill -3 12 -3 3 12 3 minecraft:stone
fill -2 13 -2 2 17 2 minecraft:air
fill -2 13 -2 2 13 2 minecraft:cobblestone
setblock 0 14 0 minecraft:torch
setblock 1 14 0 minecraft:chest[facing=west]
setblock -1 14 0 minecraft:crafting_table
setblock 0 14 1 minecraft:furnace[facing=south]
setblock 0 14 -1 minecraft:bed[facing=north,part=foot]
setblock 0 15 -1 minecraft:bed[facing=north,part=head]

# Set spawn points
setworldspawn 0 14 0 -90 0
execute as @a run spawnpoint @s 0 14 0 -90 0

# Teleport all players
tp @a 0 14 0 -90 0
tag @a add underground-survivors.spawned

# Mark as spawned
data modify storage underground-survivors:spawn spawned set value 1b
forceload remove all
