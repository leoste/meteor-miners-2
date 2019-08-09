tp @e[type=slime,name=rclickable,nbt={Size:1}] 0.0 0.0 0.0

# make sure that the amount of slimes is proportional to the amount of players
execute store result score *Temp1 Calc if entity @a[tag=ingame]
execute store result score *Temp2 Calc if entity @e[type=minecraft:slime,name=rclickable,x=0,y=0,z=0,dx=0,dy=0,dz=0]
scoreboard players operation *Temp1 Calc -= *Temp2 Calc
execute if score *Temp1 Calc matches 1.. run function meteor_miners:player/rclickfixer/recursive_summon_slimes
execute if score *Temp1 Calc matches ..-1 run function meteor_miners:player/rclickfixer/recursive_kill_slimes

team join rclickfixers @e[type=minecraft:slime,name=rclickable,x=0,y=0,z=0,dx=0,dy=0,dz=0,team=!rclickfixers]