# set world spawn
setworldspawn 0 14 0 -90 0
gamerule spawnRadius 0

scoreboard objectives add underground-survivors.timer dummy
scoreboard objectives add underground-survivors.death minecraft.custom:minecraft.deaths
scoreboard objectives add underground-survivors.death-time minecraft.custom:minecraft.time_since_death

# only build structure once but always set spawn
execute unless data storage underground-survivors:spawn spawned run function underground-survivors:setup_spawn
