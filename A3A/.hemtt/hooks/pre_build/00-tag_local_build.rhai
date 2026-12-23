// When building with "hemtt dev", update mod description to reflect this and
// make it possible to discern workshop variant from a local variant when added
// to the launcher.

if (HEMTT.is_dev() || HEMTT_RFS.join(".local").exists()) {
    let version = HEMTT.project().version().to_string_short();
    let date = date("[year repr:last_two][month][day]-[hour][minute][second]");
    let mode = HEMTT.mode();
    let name = `Antistasi Ultimate ${version} [local-${mode} ${date}]`;

    let modcpp = HEMTT_VFS.join("mod.cpp").open_file().read();
    modcpp.replace("name = \"Antistasi Ultimate\"", `name = "${name}"`);
    HEMTT_VFS.join("mod.cpp").create_file().write(modcpp);
    print("mod.cpp local version tagged");
}
