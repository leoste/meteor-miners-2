# run game object setups
execute run function meteor_miners:player/connector/setup/delete
execute run function meteor_miners:player/cubefinder/setup/delete
execute run function meteor_miners:player/rclickfixer/setup/delete

scoreboard objectives remove PlayerBlockState
scoreboard objectives remove PlayerRightClick