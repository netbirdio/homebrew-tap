


# Netbird's UI Client Cask Formula
cask "netbird-ui" do
  version "0.84.1"

  if Hardware::CPU.intel?
      url "https://github.com/netbirdio/netbird/releases/download/v0.84.1/netbird-ui_0.84.1_darwin_amd64_signed.zip"
      sha256 "deaed2ee338e0426cb3d51360e5faa8168f189f9a7190b4cf2eba23dd0668943"
      app "netbird_ui_darwin", target: "Netbird UI.app"
  else
      url "https://github.com/netbirdio/netbird/releases/download/v0.84.1/netbird-ui_0.84.1_darwin_arm64_signed.zip"
      sha256 "b6d55c70a10f8270dd7e9506368fac8119e6b0514c11aed43c6f458bf249c524"
      app "netbird_ui_darwin", target: "Netbird UI.app"
  end

  depends_on formula: "netbird"

  postflight_steps do
    set_permissions ["Netbird UI.app/installer.sh", "Netbird UI.app/uninstaller.sh"], "0755",
                    base: :appdir, recursive: false
    run "Netbird UI.app/installer.sh", args: ["#{version}"], base: :appdir, sudo: true
  end

  uninstall_preflight_steps do
    run "/bin/launchctl", args: ["bootout", "system/netbird"], sudo: true, must_succeed: false
    run "/bin/launchctl", args: ["unload", "/Library/LaunchDaemons/netbird.plist"],
        sudo: true, must_succeed: false
    remove "/Library/LaunchDaemons/netbird.plist", sudo: true
  end

  name "Netbird UI"
  desc "Netbird UI Client"
  homepage "https://www.netbird.io/"
end
