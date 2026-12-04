# Windows code signing (SignPath)

The Windows files are signed through the [SignPath Foundation](https://signpath.org) open
source program: free code signing provided by [SignPath.io](https://about.signpath.io),
certificate by [SignPath Foundation](https://signpath.org). Policy for users:
<https://pocketwebcam.com/code-signing>.

## How a signed build works

`.github/workflows/windows-build.yml`, on a `v*` tag (or a manual run with "sign" ticked):

1. Build and package as usual.
2. Upload `pocketwebcam-app.exe`, `pocketwebcam.exe`, `pocketwebcam_camera.dll` and submit
   them with artifact configuration **binaries** (`binaries.xml`).
3. Approve the request in SignPath (every release needs a manual approval). The workflow
   waits up to an hour, then puts the signed files back and checks the signatures.
4. Build the installer from the signed files, submit it with artifact configuration
   **installer** (`installer.xml`), approve again, check the signature.
5. Checksum, upload, attach to the draft release, as before.

Without the SignPath settings below the workflow skips signing, so other builds are unchanged.

## Settings

| Where | Name | Value |
|---|---|---|
| GitHub repo secret | `SIGNPATH_API_TOKEN` | API token of the SignPath CI user (submitter) |
| GitHub repo variable | `SIGNPATH_ORGANIZATION_ID` | SignPath organization id |
| GitHub repo variable | `SIGNPATH_PROJECT_SLUG` | `pocketwebcam` |
| GitHub repo variable | `SIGNPATH_SIGNING_POLICY_SLUG` | `release-signing` |

In SignPath: project `pocketwebcam`, linked to the trusted build system GitHub.com, with
two artifact configurations, `binaries` and `installer`, whose XML is in this folder. Keep
the copies here in sync with SignPath.

## Version info

SignPath only signs files whose ProductName is "Pocket Webcam" and whose ProductVersion is
the release version. The exe and dll get it from `receiver/build.rs` and
`receiver/wincam/build.rs` (version = `receiver/Cargo.toml`), the installer from the
`VersionInfo*` lines in `pocketwebcam.iss`.

## Not signed

- GStreamer's DLLs and `gst-plugin-scanner.exe`: upstream files, which SignPath's rules
  say we must not sign as ours.
- The uninstaller Inno Setup writes (`unins000.exe`): Inno can only sign it with a local
  signing tool during the build.
