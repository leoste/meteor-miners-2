# 0 - no block in hand
# 1 - block in hand
scoreboard objectives add ToolBlockState dummy

# id of block currently in hand
scoreboard objectives add ToolBlockId dummy

# id of current block's core
scoreboard objectives add ToolBlockCubeId dummy

# tool 1 - grab tool. grabs loose blocks or drops block in hand.
# tool 2 - rotate tool. rotates block in hand.
# tool 3 - weld tool. welds block in hand to targetted spot or unwelds targetted block and picks it up.