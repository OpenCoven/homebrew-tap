# frozen_string_literal: true

cask "psyche-build" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.0.5"
  sha256 arm:   "66d37cd20de554e838c9d8ebaf4287cf234cb4797290575406a4f592203c194a",
         intel: "4bda733af13cf9700179d89c99ec33a2a157130e3020eae0a12e09258b33ba7d"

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
