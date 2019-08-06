execute as @e[type=slime,name=rclickable,limit=1,sort=random,x=0,y=0,z=0,dx=0,dy=0,dz=0] run function meteor_miners:player/rclickfixer/die_slime_die
scoreboard players add *Temp1 Calc 1
execute if score *Temp1 Calc matches ..-1 run function meteor_miners:player/rclickfixer/recursive_kill_slimes