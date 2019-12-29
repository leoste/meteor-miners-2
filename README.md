# meteor-miners-2
Meteor Mining game

# development process

## working on the resource pack
1. do your work in folder "/mm2 resourcepack"
2. open file /build.bat
3. load mm2 resource pack or (if already selected) reload resources in minecraft

## working on the datapack
1. do your work in folder "/mm2 datapack"
2. run /build.bat
3. first time: run following server command /datapack enable "file/mm2" after vanilla
otherwise: run /reload

## building or testing the world
1. open file /server/server*.jar
2. connect to localhost

##adding new block

###new files:
- block/create/<name>
- block/<name>/on_create/run
. block/<name>/on_rotate/run
- block/<name>/on_update_structure/run

###add entries to files:
- block/update_structure/tagged
- block/rotate