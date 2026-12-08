cask "sysmon" do
  version "1.1.0"
  sha256 "183d4a004fb724e2f3f9499307bde2f35bc4606544a24f76e6c269a842d3a2e2"

  url "https://github.com/ozkurtomer/sysmon/releases/download/v#{version}/SysMon.dmg"
  name "SysMon"
  desc "Your Mac's vitals as a game HUD in the menu bar"
  homepage "https://ozkurtomer.github.io/sysmon/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "SysMon.app"

  # SysMon is ad-hoc signed but not notarized; remove the quarantine flag so it opens without a warning.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/SysMon.app"]
  end

  uninstall quit: "com.ozkurtomer.sysmon"

  zap trash: "~/Library/Preferences/com.ozkurtomer.sysmon.plist"
end
