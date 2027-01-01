cask "kalends" do
  version "0.4.1"
  sha256 "b7fae45e288c9463b7859aee88b3fc087847111b73f196a5149ab4df4530d872"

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
