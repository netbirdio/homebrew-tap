


# Netbird's UI Client Cask Formula
cask "netbird-ui" do
  version "0.85.0"

  if Hardware::CPU.intel?
      url "https://github.com/netbirdio/netbird/releases/download/v0.85.0/netbird-ui_0.85.0_darwin_amd64_signed.zip"
      sha256 "52ea24379518ccd8c8d7a17597703acfbbcd173aa34c0243ad30f8af8e3e1dfe"
      app "netbird_ui_darwin", target: "Netbird UI.app"
  else
      url "https://github.com/netbirdio/netbird/releases/download/v0.85.0/netbird-ui_0.85.0_darwin_arm64_signed.zip"
      sha256 "7e7a00cb4396c8e2b5d89f98f7b3997194afa2d6b782245f703e15770398645c"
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
