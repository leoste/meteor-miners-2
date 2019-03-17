execute if entity @s[tag=lobby] run function meteor_miners:lobby/loop
execute if entity @s[tag=starting] run function meteor_miners:game/starting
execute if entity @s[tag=running] run function meteor_miners:game/running
execute if entity @s[tag=ending] run function meteor_miners:game/ending
