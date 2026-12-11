cask "monwake" do
  version "1.5.0"
  sha256 "a3a2cdf9778aeb47a81d32af34f03943b443d560eb567a70a3d7e7c0a0daf353"

  url "https://github.com/yahoohung/MonWake/releases/download/v#{version}/MonWake-#{version}-arm64.dmg"
  name "MonWake"
  desc "Manage external displays using monitor power status"
  homepage "https://github.com/yahoohung/MonWake"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MonWake.app"

  uninstall quit: "io.github.yahoohung.MonWake"

  zap trash: [
    "~/Library/Application Support/MonWake",
    "~/Library/Preferences/io.github.yahoohung.MonWake.plist",
  ]
end
