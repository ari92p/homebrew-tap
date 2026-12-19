cask "ddc-control" do
  version "1.2.0"
  sha256 "566b6013276061894db141a9efde5bdce719c4c3bdcf57ce96828ca980801e32"

  url "https://github.com/ari92p/ddc-control/releases/download/v#{version}/DDCControl-#{version}.zip"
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

  app "DDCControl.app"

  # The app is signed with the project's own certificate but not notarized,
  # so Gatekeeper would block it until the user clicks "Open Anyway".
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/DDCControl.app"],
        writable_paths: "DDCControl.app",
        writable_base:  :appdir
  end

  uninstall quit: "io.github.ari92p.DisplayVolumeKeys"

  zap trash: "~/Library/Preferences/io.github.ari92p.DisplayVolumeKeys.plist"
end
