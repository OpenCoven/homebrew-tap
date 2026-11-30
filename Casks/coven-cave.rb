cask "coven-cave" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.22"
  sha256 arm:   "8d01951225c8cde0c38978e82ea2afcdc1ad145d91422cff53f30794a1d417b6",
         intel: "4ca48154ffce58ffb6f1b4d89efa7500ddfe07c473d2b692e858c9d8f103f72c"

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
