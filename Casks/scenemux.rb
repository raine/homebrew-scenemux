cask "scenemux" do
  version "0.1.0"
  sha256 "2e59d1ac8643f524e6832358fb7fd64eea47bffcda41e17425f729885d6f041a"

  url "https://github.com/raine/scenemux/releases/download/v#{version}/Scenemux-#{version}-arm64.dmg"
  name "Scenemux"
  desc "Build demo and release videos from HTML scenes"
  homepage "https://github.com/raine/scenemux"

  depends_on arch: :arm64

  app "Scenemux.app"
  binary "#{appdir}/Scenemux.app/Contents/MacOS/scenemux"

  zap trash: [
    "~/Library/Caches/dev.raine.scenemux",
    "~/Library/Preferences/dev.raine.scenemux.plist",
    "~/Library/Saved Application State/dev.raine.scenemux.savedState",
  ]
end
