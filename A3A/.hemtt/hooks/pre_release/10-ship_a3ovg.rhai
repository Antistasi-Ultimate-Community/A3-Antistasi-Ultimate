fn copy_file(source, directory, name) {
    let target = directory.join(name);
    if target.exists() {
        fatal(`Cannot bundle A3OVG: ${target} already exists.`);
    }
    source.copy(target);
}

let staging = HEMTT_RFS.join(".hemttout").join("a3ovg-staging");
if staging.join("skip").is_file() {
    print("Skipping Open Vehicle Garage bundling.");
    return;
}

let stage = staging.join("@a3ovg");
if !stage.is_dir() {
    fatal("A3OVG is not staged. Run Tools/hemtt-release.ps1 from the repository root.");
}

let source_addons = stage.join("addons");
let pbos = source_addons.list().filter(|file| file.is_file() && file.file_ext() == "pbo");
let keys = stage.join("keys").list().filter(|file| file.is_file() && file.file_ext() == "bikey");
let license = stage.join("LICENSE");
if pbos.is_empty() || keys.len() != 1 || !license.is_file() {
    fatal("A3OVG staging must contain PBOs, one public key, and the upstream LICENSE.");
}

let key = keys[0];
let authority = key.file_name();
authority.replace(".bikey", "");
let addons = HEMTT_OUT.join("addons");
let key_dir = HEMTT_OUT.join("keys");
if !addons.create_dir_all() || !key_dir.create_dir_all() {
    fatal("Cannot create A3OVG addon or key output directories.");
}

for pbo in pbos {
    let name = pbo.file_name();
    let signature = source_addons.join(`${name}.${authority}.bisign`);
    if !signature.is_file() {
        fatal(`A3OVG staging is missing the signature for ${name}.`);
    }
    copy_file(pbo, addons, name);
    copy_file(signature, addons, signature.file_name());
}
copy_file(key, key_dir, key.file_name());
copy_file(license, HEMTT_OUT, "LICENSE-A3OVG");
print("Bundled Open Vehicle Garage with upstream signatures and public key.");
