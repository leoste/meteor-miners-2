# Block id. unique id given to each Block
scoreboard objectives add BlockId dummy

# block type
# 1 - tiny
# 2 - medium
# 3 - slope
# 6 - corner
# 8 - core
# 9 - cabin
# 10 - emp
# 11 - 
scoreboard objectives add BlockType dummy

# 0 - none
# 1 - core. block structure core block. centre block that other blocks connect to
# 2 - block. just a normal building block
# 3 - movement controller. block that controls the movement of the ship
# 4 - booster. blocks that enable the structure to change its motion
scoreboard objectives add BlockPurpose dummy

# mostly just block rotation, meaning of values depends on each block
scoreboard objectives add BlockData dummy
scoreboard objectives add BlockDataOld dummy