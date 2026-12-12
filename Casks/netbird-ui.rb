


# Netbird's UI Client Cask Formula
cask "netbird-ui" do
  version "0.85.1"

  if Hardware::CPU.intel?
      url "https://github.com/netbirdio/netbird/releases/download/v0.85.1/netbird-ui_0.85.1_darwin_amd64_signed.zip"
      sha256 "6ab958c6b1d3c3c7471e044b83322ed9fd68ffe78d088df42d29173ac879476a"
      app "netbird_ui_darwin", target: "Netbird UI.app"
  else
      url "https://github.com/netbirdio/netbird/releases/download/v0.85.1/netbird-ui_0.85.1_darwin_arm64_signed.zip"
      sha256 "83f022a92a09251a8e943f5d4fffbf68a0b8eec5d30e3d283e7f71c585af6d81"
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
