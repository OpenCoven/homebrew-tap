# frozen_string_literal: true

cask "psyche-build" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.0.3"
  sha256 arm:   "f62cc2c0a172dec54fe29d5ad3ebb28767bdab0064388d8ced958108bb7e421d",
         intel: "ca3668c226d8b1bd6cad82211bfc871638ee77da12bc739348fcf78045f68b65"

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
