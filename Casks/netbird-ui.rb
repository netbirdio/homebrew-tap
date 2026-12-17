


# Netbird's UI Client Cask Formula
cask "netbird-ui" do
  version "0.85.2"

  if Hardware::CPU.intel?
      url "https://github.com/netbirdio/netbird/releases/download/v0.85.2/netbird-ui_0.85.2_darwin_amd64_signed.zip"
      sha256 "fdcfac2381a9e72b7b23807cd5225fe5cf9a2925fc06ec8f9ebedae1b631aed8"
      app "netbird_ui_darwin", target: "Netbird UI.app"
  else
      url "https://github.com/netbirdio/netbird/releases/download/v0.85.2/netbird-ui_0.85.2_darwin_arm64_signed.zip"
      sha256 "a12740adf3a22d4afa1fcec2f6ff3ac9e38fbe8028d118d4698b5218b12b1b5b"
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
