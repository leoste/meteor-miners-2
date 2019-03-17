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
3. first time: run following server command
```mcfunction
/datapack enable "file/mm2" after vanilla
```
otherwise: run
```mcfunction
/reload
```

## building or testing the world
1. open file /server/server*.jar
2. connect to localhost
