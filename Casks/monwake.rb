cask "monwake" do
  version "1.4.0"
  sha256 "1ef54bcebb15c7e64137e7530e7d11889e7e286ef41f4477ca94acca96baa663"

  url "https://github.com/yahoohung/MonWake/releases/download/v#{version}/MonWake-#{version}-arm64.dmg"
  name "MonWake"
  desc "Manage external displays using monitor power status"
  homepage "https://github.com/yahoohung/MonWake"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "MonWake.app"

  uninstall quit: "io.github.yahoohung.MonWake"

  zap trash: [
    "~/Library/Application Support/MonWake",
    "~/Library/Preferences/io.github.yahoohung.MonWake.plist",
  ]
end
