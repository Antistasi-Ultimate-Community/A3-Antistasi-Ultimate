let file = HEMTT_VFS.join("addons/a3ovg/.init");

if (!file.exists()) {
    error("Looks like ""Open Vehicle Garage"" is not correctly integrated.");
    error("This can usually be fixed by running the tooling at project root (see ""How to build.md"")");
    fail("A3OVG missing");
}
