cask "coven-cave" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.25"
  sha256 arm:   "dd76cbe907be6836e1f8fe494fb7f7bd95e95d1f88a200563f6b22e9857e0c8b",
         intel: "9fde615f4e9661c78858e51425c586d683b1b8cd55463860b32b10e54c9a1976"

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
