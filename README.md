# LPM - Lime Project (Library) Manager 
Tool for managing libraries for the local project with only Project.xml.

*Made as a my personal substitute to HMM, planning to make it work sorta like npm.*

## Usage
Install this library using
```
haxelib --global git https://github.com/Snirozu/lpm
```

Then you can use this library with 
```
haxelib --global run lpm setup
lpm
```

## Project.xml Example Usage
``` xml
<project>
    <!-- Using HaxeLibs -->
    <haxelib name="openfl" version="9.3.3" />

    <!-- Using Git HaxeLibs -->
	<haxelib name="away3d" version="git" url="https://github.com/Snirozu/away3d" ref="master" />
</project>
```