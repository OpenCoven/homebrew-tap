cask "coven-cave" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.27"
  sha256 arm:   "97e05e5c04fd9d95a6bdb082b3f275c9b03a6042edb9876609d8d1168c26d94c",
         intel: "577c0e44ae557c64e5611564da1c33479c036752c635df5d949ddda5e40d5e3c"

  url "https://github.com/OpenCoven/coven-cave/releases/download/v#{version}/CovenCave-v#{version}-#{arch}.dmg"
  name "CovenCave"
  name "Coven Cave"
  desc "Desktop control room for OpenCoven familiars and local agent sessions"
  homepage "https://github.com/OpenCoven/coven-cave"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "CovenCave.app"

  zap trash: [
    "~/Library/Application Support/ai.opencoven.cave",
    "~/Library/Caches/ai.opencoven.cave",
    "~/Library/Preferences/ai.opencoven.cave.plist",
    "~/Library/Saved Application State/ai.opencoven.cave.savedState",
    "~/Library/WebKit/ai.opencoven.cave",
  ]
end
