# LPM - Lime Project (Library) Manager 
Tool for managing libraries with only Project.xml `haxelib` tags.

*Made as a my personal substitute to HMM.*

## Usage
Install this library using
```
haxelib --global git https://github.com/Snirozu/lpm
```

Then you can use this library with 
```
haxelib --global run lpm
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