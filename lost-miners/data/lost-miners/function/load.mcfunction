
gamerule spawnRadius 0

scoreboard objectives add lost-miners.timer dummy
scoreboard objectives add lost-miners.death minecraft.custom:minecraft.deaths
scoreboard objectives add lost-miners.death-time minecraft.custom:minecraft.time_since_death

execute unless data storage lost-miners:spawn spawned run function lost-miners:spawn_spawn