cask "ddc-control" do
  version "1.3.0"
  sha256 "9cfc2baecf402c17b3f1a3cb59e15169c24b45a971747a5579a6d4514fbe2b64"

  url "https://github.com/ari92p/ddc-control/releases/download/v#{version}/ddc-control-#{version}.zip"
  name "DDC Control"
  desc "Control external display volume and move windows to the MacBook from the menu bar"
  homepage "https://github.com/ari92p/ddc-control"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "m1ddc"
  depends_on macos: :ventura

  app "ddc-control.app"

  # The app is signed with the project's own certificate but not notarized,
  # so Gatekeeper would block it until the user clicks "Open Anyway".
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/ddc-control.app"],
        writable_paths: "ddc-control.app",
        writable_base:  :appdir
  end

  uninstall quit: "io.github.ari92p.DisplayVolumeKeys"

  zap trash: "~/Library/Preferences/io.github.ari92p.DisplayVolumeKeys.plist"
end
