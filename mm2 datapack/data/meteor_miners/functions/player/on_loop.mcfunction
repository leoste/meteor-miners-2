# run different actions a player might be doing
execute if entity @s[tag=connector] run function meteor_miners:player/connector/run

# rightclick feedback for testing
execute if score @s PlayerRightClick matches 1.. run say rightclick!!

# could also subtract 1 instead of setting 1 to catch players up after they lag but might be very bad ingame
execute if score @s PlayerRightClick matches 1.. run scoreboard players set @s PlayerRightClick 0