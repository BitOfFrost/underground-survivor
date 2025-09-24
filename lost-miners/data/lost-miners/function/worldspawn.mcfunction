
tag @s remove lost-miners.died
tag @s add lost-miners.spawned
execute unless entity @s[x=0,y=20,z=0,dx=1,dy=300,dz=1] run return fail

tp @s 0 15 0 -90 0
function lost-miners:setspawnpoint
