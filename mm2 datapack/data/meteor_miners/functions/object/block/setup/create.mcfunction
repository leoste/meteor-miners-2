# how this stuff works:
# block type goes in groups of 16. so block type 2 is actually value 32. 3 is 48, etc
# block data goes +4 each time. if a block uses more than 4 unique blockdata, then block type following it is blocked
# for example: block 3 uses 5 unique data slots. this means that there cant be a block 4 anymore, next free is block 5
# block style goes +1 each time. there cant be more than 4 styles, or well, could but then blockdata gets a bit messy similarly to blocktype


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

# block style
# used for different styles, for example: normal, blue, red
# specific styles depend on block
# 0 - normal
# 1 - blue
# 2 - red
scoreboard objectives add BlockStyle dummy

# 0 - none
# 1 - core. block structure core block. centre block that other blocks connect to
# 2 - block. just a normal building block
# 3 - movement controller. block that controls the movement of the ship
# 4 - booster. blocks that enable the structure to change its motion
# 5 - weapon. this includes rotating and nonrotating weapons
scoreboard objectives add BlockPurpose dummy

# mostly just block rotation, meaning of values depends on each block
scoreboard objectives add BlockData dummy
scoreboard objectives add BlockDataOld dummy

# lol selfexplanatory
scoreboard objectives add BlockHealth dummy