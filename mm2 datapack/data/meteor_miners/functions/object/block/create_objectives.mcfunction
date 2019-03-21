# Block id. unique id given to each Block
scoreboard objectives add BlockId dummy

# reference to parent cube
scoreboard objectives add BlockCubeId dummy

# block type
# 0 - medium
# 1 - tiny
# 2 - triangle
scoreboard objectives add BlockType dummy

scoreboard players set *Counter BlockId 0