# Block id. unique id given to each Block
scoreboard objectives add BlockId dummy

# block type
# 1 - tiny
# 2 - triangle
# 3 - medium
scoreboard objectives add BlockType dummy

# mostly just block rotation, meaning of values depends on each block
scoreboard objectives add BlockData dummy

scoreboard players set *Counter BlockId 0