cask "playmat" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "a1f6af108b1cee7d3e3048bd343d0747fef8fb1b99a33dfb13d4990c7e1eb259",
         intel: "8285327d2f5917ab8d31929ca8975fe16016e76601cce7b2230291bdbc569921"

  url "https://github.com/arcanite24/playmat/releases/download/v#{version}/Playmat-macOS-#{arch}.dmg"
  name "Playmat"
  desc "Fan-made web client and desktop app for XMage (Magic: The Gathering)"
  homepage "https://arcanite24.github.io/playmat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Playmat.app"

  zap trash: [
    "~/Library/Application Support/Playmat",
    "~/Library/Logs/Playmat",
    "~/Library/Preferences/io.github.arcanite24.playmat.plist",
  ]

  caveats <<~EOS
    Playmat is ad-hoc signed and not notarized with an Apple Developer ID.
    Install with:
      brew install --cask --no-quarantine arcanite24/tap/playmat
  EOS
end
