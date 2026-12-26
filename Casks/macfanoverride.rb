cask "macfanoverride" do
  version "1.0.0"
  sha256 "50c0abb0ff590120bfa9bf9009a279398cc80df8d4318b31dc5f5070ffacde9c"

  url "https://github.com/huntly-digital/MacFanOverride/releases/download/v#{version}/MacFanOverride-#{version}.zip"
  name "MacFanOverride"
  desc "Fan control that holds a target temperature"
  homepage "https://github.com/huntly-digital/MacFanOverride"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "MacFanOverride.app"

  uninstall quit: "com.huntlydigital.mac-fan-override"

  zap launchctl: "com.huntlydigital.mac-fan-override.helper",
      delete:    "/var/db/com.huntlydigital.mac-fan-override",
      trash:     "~/Library/Preferences/com.huntlydigital.mac-fan-override.plist"
end
