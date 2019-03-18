# block id. unique id given to each block
scoreboard objectives remove BlockId
scoreboard objectives add BlockId dummy

# block face ids. says what other block connects to this face.
scoreboard objectives remove BlockNorthId
scoreboard objectives remove BlockNorthX
scoreboard objectives remove BlockNorthY
scoreboard objectives add BlockNorthId dummy
scoreboard objectives add BlockNorthX dummy
scoreboard objectives add BlockNorthY dummy

scoreboard objectives remove BlockSouthId
scoreboard objectives remove BlockSouthX
scoreboard objectives remove BlockSouthY
scoreboard objectives add BlockSouthId dummy
scoreboard objectives add BlockSouthX dummy
scoreboard objectives add BlockSouthY dummy

scoreboard objectives remove BlockEastId
scoreboard objectives remove BlockEastX
scoreboard objectives remove BlockEastY
scoreboard objectives add BlockEastId dummy
scoreboard objectives add BlockEastX dummy
scoreboard objectives add BlockEastY dummy

scoreboard objectives remove BlockWestId
scoreboard objectives remove BlockWestX
scoreboard objectives remove BlockWestY
scoreboard objectives add BlockWestId dummy
scoreboard objectives add BlockWestX dummy
scoreboard objectives add BlockWestY dummy

scoreboard objectives remove BlockUpId
scoreboard objectives remove BlockUpX
scoreboard objectives remove BlockUpY
scoreboard objectives add BlockUpId dummy
scoreboard objectives add BlockUpX dummy
scoreboard objectives add BlockUpY dummy

scoreboard objectives remove BlockDownId
scoreboard objectives remove BlockDownX
scoreboard objectives remove BlockDownY
scoreboard objectives add BlockDownId dummy
scoreboard objectives add BlockDownX dummy
scoreboard objectives add BlockDownY dummy

# used to assign ids to new blocks. increments each time a new block is created
scoreboard players set *Counter BlockId 0