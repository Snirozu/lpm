import sys.io.File;
import sys.FileSystem;

using StringTools;

function main() {
    // set cwd to project path (library path by default)
	var args:Array<String> = Sys.args();
	final PROJECT_PATH:String = args[args.length - 1];
	Sys.setCwd(PROJECT_PATH);
	args.pop();

    var project_file_path:String = null;
	if (FileSystem.exists("Project.xml"))
		project_file_path = "Project.xml";
    if (FileSystem.exists("project.xml"))
		project_file_path = "project.xml";

    if (project_file_path == null) {
        echo("Not in a valid Lime Project! (It must contain Project.xml)", ANSI_RED);
        return;
    }

    if (!FileSystem.exists(".haxelib/"))
		run_command('haxelib', ['--never', 'newrepo']);

    // will just forward to the default
    args[0] ??= '';

	switch (args[0]) {
		case "install":
            install_library(project_file_path, args[1]);
        default:
            command_default();
	}
}

function install_library(project_file_path:String, ?selected_library:String) {
    var xml_content = File.getContent(project_file_path);
    var xml = Xml.parse(xml_content);
    
    var project_node = first_element_named(xml, 'project');
    if (project_node == null) {
        echo("Not a valid Project.xml! (Missing <section> element)", ANSI_RED);
        return;
    }

    echo('Installing from ${project_file_path}...');

    var is_success = false;

    for (child in search_for_lib_nodes(project_node)) {
        var library_info = {
            name: child.get('name'),
            version: child.get('version'),
            url: child.get('url'),
            ref: child.get('ref'),
            subdir: child.get('subdir'),
        };

        if (selected_library != null && library_info.name != selected_library)
            continue;

        var flags:Array<String> = [
            '--never',
            '--quiet',
        ];

        if (library_info.version == 'git') {
            run_command('haxelib', flags.concat([
                'git',
                library_info.name,
                library_info.url,
                library_info.ref,
                library_info.subdir
            ]));
            is_success = true;
            continue;
        }
        
        run_command('haxelib', flags.concat([
            'install',
            library_info.name,
            library_info.version
        ]));
        is_success = true;
    }

    if (is_success)
        echo("Done!", ANSI_GREEN);
    else 
        echo("Task Failed! (Does the library exist in the config?)", ANSI_RED);

}

function run_command(cmd:String, args:Array<String>) {
    while (args.indexOf(null) != -1)
        args.remove(null);
    
    echo('> ${cmd} ${args.join(' ')}');
    var exit_code = Sys.command(cmd, args);
    if (exit_code != 0) {
        // process terminated
        echo('Ended with exit code: ${exit_code}');
        Sys.exit(exit_code);
    }
}

function search_for_lib_nodes(node:Xml) {
    var list:Array<Xml> = [];
    for (child in node) {
        if (child.nodeType != Element)
            continue;

        switch (child.nodeName) {
            case "section":
                list = list.concat(search_for_lib_nodes(child));
            case "haxelib":
                list.push(child);
        }
    }
    return list;
}

function first_element_named(node:Xml, name:String) {
    for (child in node)
        if (child.nodeType == Element && child.nodeName == name)
            return child;
    return null;
}

function command_default() {
    echo("======= Lime Project (Library) Manager =======", ANSI_GREEN);
    echo("> lpm install - Installs all of the selected libraries defined for the project.");
    echo("> lpm install <library> - Installs a selected library defined for the project.");
}

final ANSI_RESET = "\u001B[0m";
final ANSI_BLACK = "\u001B[30m";
final ANSI_RED = "\u001B[31m";
final ANSI_GREEN = "\u001B[32m";
final ANSI_YELLOW = "\u001B[33m";
final ANSI_BLUE = "\u001B[34m";
final ANSI_PURPLE = "\u001B[35m";
final ANSI_CYAN = "\u001B[36m";
final ANSI_WHITE = "\u001B[37m";

function echo(s, color = "\u001B[33m") {
	Sys.println(color + s + ANSI_RESET);
}
