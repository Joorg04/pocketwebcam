// Version info in pocketwebcam_camera.dll, for code signing (see ../build.rs).
fn main() {
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() != Ok("windows") {
        return;
    }
    let mut res = winresource::WindowsResource::new();
    res.set("ProductName", "Pocket Webcam")
        .set("FileDescription", "Pocket Webcam virtual camera");
    res.compile().expect("embedding the Windows version info failed");
}
