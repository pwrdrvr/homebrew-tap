# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.7"
  sha256 arm:   "b95a4f36cf73c916555b747460227a8b1c997e593fedaaf40d6dbb8b6c51904e",
         intel: "a2adc27f0956d5402c0647bdc760e7bd8a318a6bfc87ddbd720abba23c03ce56"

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
