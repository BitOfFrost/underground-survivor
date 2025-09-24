# spawn new players
execute if entity @s[tag=!underground-survivors.spawned] run function underground-survivors:respawn_player

# respawn dead players
execute if entity @s[tag=underground-survivors.died] if score @s underground-survivors.death-time matches 1..3 run function underground-survivors:respawn_player

# detect death
execute if score @s underground-survivors.death matches 1.. run function underground-survivors:handle_death

# cancel detection if not spawned yet
execute if entity @s[tag=!underground-survivors.spawned] run return fail
execute if entity @s[tag=underground-survivors.died] run return fail

execute at @s if predicate underground-survivors:sunlight run return run function underground-survivors:sunlight/tick
execute at @s if predicate underground-survivors:moonshine run return run function underground-survivors:moonshine/tick
execute at @s if predicate underground-survivors:raining run return run function underground-survivors:rain/tick
execute at @s if entity @s[tag=underground-survivors.exposed] run function underground-survivors:safe
