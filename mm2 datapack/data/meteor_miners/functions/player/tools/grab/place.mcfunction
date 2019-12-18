execute as @e[type=minecraft:area_effect_cloud,name=cube] if score @s CubeId = *Temp FindCubeId run tag @s add connect_to
execute if score *Temp FindCubeSide matches 0 run function meteor_miners:player/tools/grab/place/west
execute if score *Temp FindCubeSide matches 1 run function meteor_miners:player/tools/grab/place/east
execute if score *Temp FindCubeSide matches 2 run function meteor_miners:player/tools/grab/place/up
execute if score *Temp FindCubeSide matches 3 run function meteor_miners:player/tools/grab/place/down
execute if score *Temp FindCubeSide matches 4 run function meteor_miners:player/tools/grab/place/north
execute if score *Temp FindCubeSide matches 5 run function meteor_miners:player/tools/grab/place/south
function meteor_miners:player/tools/grab/resetstate

# player feedback
function meteor_miners:text/actionbar/tools/block/connect