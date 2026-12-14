# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.21"
  sha256 arm:   "bd565d10bb3ad1a44974e8adaf1c43e90c52266989c3c4b9d19adc039caf27ce",
         intel: "478ffb4c8a8719dc4efe9ead4b9896cafda2a7525022ba9a334e499a669a6186"

  url "https://github.com/pwrdrvr/PwrAgent/releases/download/v#{version}/PwrAgent-#{version}-#{arch}.dmg"
  name "PwrAgent"
  desc "Thread-centric coding agent desktop app"
  homepage "https://pwragent.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "PwrAgent.app"

  # Preserve ~/.pwragent: it contains profiles, secrets and thread state.
end
