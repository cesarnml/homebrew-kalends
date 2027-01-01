cask "kalends" do
  version "0.4.2"
  sha256 "cbaa7d0543d49550292e0212a813986f1942d53bc11c26461c4ba62239a10c9f"

  url "https://github.com/cesarnml/kalends/releases/download/v#{version}/Kalends.dmg"
  name "Kalends"
  desc "Menu bar calendar with world clocks, weather and typed events"
  homepage "https://trykalends.vercel.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kalends.app"

  uninstall quit: "com.cesar.Kalends"

  zap trash: [
    "~/Library/Application Scripts/com.cesar.Kalends",
    "~/Library/Containers/com.cesar.Kalends",
  ]
end
