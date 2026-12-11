# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.17"
  sha256 arm:   "85af95e3c96394042c6d00980e4ade45a894357beb4bfaf64957cdb6385384d4",
         intel: "054f384b9cdf84e9e7ede9c76a6d371fc8791d9f1c1f3a71f69cdabccc46a379"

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
