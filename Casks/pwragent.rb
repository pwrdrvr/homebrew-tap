# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.41"
  sha256 arm:   "ab4b7270e3b3848cf31c8c6e77101d84ea54704b5a650a9dc5a9f0e2a94699d7",
         intel: "17be511f3de2be485a1dde06ea977f26fa1de2a8814d5405e5b709eb774626a4"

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
