cask "fnlightswitch" do
  version "0.5.0"
  sha256 "de4130edfcc88f3835beb0bd202bce35af65c828cf692663a0b73d87c69f9c66"

  url "https://github.com/kuroru2/better-layout-switcher/releases/download/v#{version}/FnLightSwitch-macOS.dmg"
  name "FnLightSwitch"
  desc "Menu-bar utility: keyboard layout switcher + XDR brightness boost"
  homepage "https://github.com/kuroru2/better-layout-switcher"

  depends_on macos: ">= :sonoma"

  app "FnLightSwitch.app"

  postflight do
    # The bundle is adhoc-signed; macOS quarantines downloaded apps from
    # unidentified developers. Strip the quarantine attribute so the user
    # doesn't have to "right-click → Open" or run xattr manually.
    system_command "/usr/bin/xattr",
                   args: ["-d", "-r", "com.apple.quarantine",
                          "#{appdir}/FnLightSwitch.app"],
                   sudo: false
  end

  uninstall quit: "com.kuroru2.fnlightswitch"

  zap trash: [
    "~/Library/Preferences/com.kuroru2.fnlightswitch.plist",
    "~/Library/Caches/com.kuroru2.fnlightswitch",
    "~/Library/Saved Application State/com.kuroru2.fnlightswitch.savedState",
  ]

  caveats <<~EOS
    FnLightSwitch needs Accessibility permission to detect the Fn key
    and intercept brightness keys (F1/F2):

      System Settings → Privacy & Security → Accessibility → add FnLightSwitch

    Set Fn key to "Do Nothing" so FnLightSwitch can take over:

      System Settings → Keyboard → "Press globe key to" → Do Nothing
  EOS
end
