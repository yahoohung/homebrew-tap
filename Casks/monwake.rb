cask "monwake" do
  version "1.8.1"
  sha256 "04a2ee30bae463a8471437085a27427c18585f9e5fc20bc1a197518cf3f0c079"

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
