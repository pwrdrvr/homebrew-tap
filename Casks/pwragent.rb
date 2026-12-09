# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.15"
  sha256 arm:   "5ef72ca418db1f6fd9b8ee8abf118041d1d9583643aaeb317a99a5ef5b3df190",
         intel: "901dcceefa688b15ad5bc209880f180c727b2a989ef1f4fb9c04ae8f4f07f74d"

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
