#tp @e[type=slime,name=rclickable,nbt={Size:1}] 0.0 0.0 0.0

# make sure that the amount of slimes is proportional to the amount of players
execute store result score *Temp1 Calc if entity @a[tag=ingame]
execute store result score *Temp2 Calc if entity @e[type=minecraft:slime,name=rclickable]
scoreboard players operation *Temp1 Calc -= *Temp2 Calc
#players that dont have slimes need to create slimes for themselves
execute if score *Temp1 Calc matches 1.. as @a run function meteor_miners:player/rclickfixer/player_try_spawn
#slimes that dont have players need to die
execute if score *Temp1 Calc matches ..-1 as @e[type=minecraft:slime,name=rclickable] run function meteor_miners:player/rclickfixer/slime_try_die

team join rclickfixers @e[type=minecraft:slime,name=rclickable,x=0,y=0,z=0,dx=0,dy=0,dz=0,team=!rclickfixers]