cask "kalends" do
  version "0.4.0"
  sha256 "6a8addf3c0cb7fb6c3539a09e474545eb3967a49e17ce4d7a0d95a5df1b2994c"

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
