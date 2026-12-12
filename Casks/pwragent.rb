# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.18"
  sha256 arm:   "99434e7dea6eeed3d51786079c36bf95684140304ed963164039a82e04b53dc3",
         intel: "8f107903d7ca14ce3e740083a9a1fcbc93058cfa848ab9976d791678f1df93f5"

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
