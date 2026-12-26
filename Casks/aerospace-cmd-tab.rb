cask "aerospace-cmd-tab" do
  version "1.2"
  sha256 "71fe07218f16d411b310825d74f8ca6b03bf2459cfc3bf20c3d8e89094cde033"

  url "https://github.com/hmbakhsh/aerospace-cmd-tab/releases/download/v#{version}/AeroSpace-Cmd-Tab.zip"
  name "AeroSpace Cmd-Tab"
  desc "Cmd-Tab window switcher for the AeroSpace tiling window manager"
  homepage "https://github.com/hmbakhsh/aerospace-cmd-tab"

  depends_on macos: :sonoma

  app "AeroSpace Cmd-Tab.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/AeroSpace Cmd-Tab.app"]
  end

  uninstall quit: "com.hbak.aerospace-cmd-tab"

  zap launchctl: "com.hbak.aerospace-cmd-tab",
      trash:     [
        "~/Library/LaunchAgents/com.hbak.aerospace-cmd-tab.plist",
        "~/Library/Logs/aerospace-cmd-tab.log",
        "~/Library/Preferences/com.hbak.aerospace-cmd-tab.plist",
      ]

  caveats <<~EOS
    AeroSpace Cmd-Tab is self-signed, not notarized. This cask removes its
    quarantine attribute during installation.

    Start it once with:

      open -a "AeroSpace Cmd-Tab"

    Then allow it under System Settings > Privacy & Security.
  EOS
end
