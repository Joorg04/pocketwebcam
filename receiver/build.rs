// Windows only: version info (and the app icon) in pocketwebcam.exe and pocketwebcam-app.exe.
// Code signing needs it: SignPath only signs files whose ProductName is "Pocket Webcam" and
// whose ProductVersion is the release's version (receiver/packaging/windows/signpath/).
fn main() {
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() != Ok("windows") {
        return;
    }
    println!("cargo:rerun-if-changed=packaging/windows/pocketwebcam.ico");
    let mut res = winresource::WindowsResource::new();
    res.set_icon("packaging/windows/pocketwebcam.ico")
        .set("ProductName", "Pocket Webcam")
        .set("FileDescription", "Pocket Webcam");
    res.compile().expect("embedding the Windows version info failed");
}
