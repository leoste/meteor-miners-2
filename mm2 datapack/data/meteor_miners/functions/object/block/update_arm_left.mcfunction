data modify entity @s Pose.LeftArm set value [0.1f,0.0f,0.0f]
execute as @s store result entity @s Pose.LeftArm[0] float 0.001 run scoreboard players get *Info SeatInputRotY
execute as @s store result entity @s Pose.LeftArm[1] float 0.001 run scoreboard players get *Info SeatInputRotX