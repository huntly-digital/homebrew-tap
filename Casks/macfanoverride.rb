cask "macfanoverride" do
  version "1.0.0"
  sha256 "ef422316e44a671990e862cb9f0351ba1d3fff6970194da2fda2c2c32c1a6db2"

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
