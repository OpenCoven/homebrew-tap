# frozen_string_literal: true

cask "psyche-build" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.0.4"
  sha256 arm:   "aa4669e68839ef0d301325632b2570343858af5a1d3fd271a11600b91273028a",
         intel: "4e8e48faf56ac16351ac6b4fd5f445f5cfda0c57b06ef79a0873d389ce4c7f62"

  url "https://github.com/OpenCoven/psyche-build/releases/download/v#{version}/Psyche-Build-v#{version}-#{arch}.dmg"
  name "Psyche Build"
  desc "Multiagent coding harness for parallel agent lanes"
  homepage "https://github.com/OpenCoven/psyche-build"

  depends_on macos: :monterey

  app "Psyche Build.app"

  zap trash: [
    "~/Library/Application Support/dev.opencoven.psyche",
    "~/Library/Caches/dev.opencoven.psyche",
    "~/Library/Preferences/dev.opencoven.psyche.plist",
    "~/Library/Saved Application State/dev.opencoven.psyche.savedState",
    "~/Library/WebKit/dev.opencoven.psyche",
  ]
end
