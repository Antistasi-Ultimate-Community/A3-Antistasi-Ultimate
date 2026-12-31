let root = HEMTT_RFS.parent();
for name in ["README.md", "LICENSE", "ChangelogUltimate.md"] {
    let source = root.join(name);
    if !source.is_file() {
        fatal(`Cannot include release metadata: ${source} is missing or is not a file.`);
    }
    source.copy(HEMTT_OUT.join(name));
}
