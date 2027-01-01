cask "kalends" do
  version "1.0"
  sha256 "84b679ec7d28c505d7bc054f5033e8c3cfa6f19af499de6de9010d2c5bc2aaba"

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
