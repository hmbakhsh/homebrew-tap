cask "aerospace-cmd-tab" do
  version "1.0"
  sha256 "de5aad7664c1b54ed76d6f50fcb660a05b49e43311d4f9db6b0816537c891bca"

  url "https://github.com/hmbakhsh/aerospace-cmd-tab/releases/download/v#{version}/AeroSpace-Cmd-Tab.zip"
  name "AeroSpace Cmd-Tab"
  desc "Cmd-Tab window switcher for the AeroSpace tiling window manager"
  homepage "https://github.com/hmbakhsh/aerospace-cmd-tab"

  depends_on macos: :sonoma

  app "AeroSpace Cmd-Tab.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/AeroSpace Cmd-Tab.app"]
    run "/usr/bin/open",
        args: ["{{appdir}}/AeroSpace Cmd-Tab.app"]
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

    Allow it under System Settings > Privacy & Security when macOS asks.
  EOS
end
