// Create a file called ".local" in A3A in order to indicate to hemtt that this
// is a local build. The mod description will be updated to reflect this and
// make it possible to discern workshop variant from a local variant when added
// to the launcher.

if (HEMTT_RFS.join(".local").exists()) {
    let modcpp = HEMTT_VFS.join("mod.cpp").open_file().read();
    modcpp.replace("name = \"Antistasi Ultimate\"", "name = \"Antistasi Ultimate [local " + HEMTT.project().version().to_string() + "]\"");
    HEMTT_VFS.join("mod.cpp").create_file().write(modcpp);
    print("mod.cpp local version tagged");
}
