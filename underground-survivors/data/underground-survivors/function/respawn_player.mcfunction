tag @s remove underground-survivors.died
tag @s add underground-survivors.spawned
execute unless entity @s[x=0,y=14,z=0,dx=1,dy=300,dz=1] run return fail

tp @s 0 14 0 -90 0
spawnpoint @s 0 14 0 -90 0
