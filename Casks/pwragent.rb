# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.2"
  sha256 arm:   "f9c4982b2551a393d178c5dbb9ff94ee9cfc9d6b5c3c64ba02b945be5a308f15",
         intel: "e07f6305d6b6d146f338015fc9a0f8219e28869e9aaffcb958cf9e09e68714ac"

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
