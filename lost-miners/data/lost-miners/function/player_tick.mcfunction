
# spawn new players
execute if entity @s[tag=!lost-miners.spawned] run function lost-miners:worldspawn

# respawn dead players
execute if entity @s[tag=lost-miners.died] if score @s lost-miners.death-time matches 1..3 run function lost-miners:worldspawn

# detect death
execute if score @s lost-miners.death matches 1.. run function lost-miners:died

# cancel detection if not fully spawned yet
execute if entity @s[tag=!lost-miners.spawned] run return fail
execute if entity @s[tag=lost-miners.died] run return fail

execute at @s if predicate lost-miners:sunlight run return run function lost-miners:sunlight/tick
execute at @s if predicate lost-miners:moonshine run return run function lost-miners:moonshine/tick
execute at @s if predicate lost-miners:raining run return run function lost-miners:raining/tick
execute at @s if entity @s[tag=lost-miners.exposed] run function lost-miners:clear