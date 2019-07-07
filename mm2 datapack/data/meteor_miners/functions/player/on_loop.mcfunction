# run different actions a player might be doing
execute if entity @s[nbt={SelectedItem:{tag:{ItemType:"tool"}}}] run function meteor_miners:player/tools/on_tool

function meteor_miners:player/tools/on_loop

# rightclick feedback for testing
execute if score @s PlayerRightClick matches 1.. run title @s actionbar "rightclick!!"

# could also subtract 1 instead of setting 1 to catch players up after they lag but might be very bad ingame
execute if score @s PlayerRightClick matches 1.. run scoreboard players set @s PlayerRightClick 0