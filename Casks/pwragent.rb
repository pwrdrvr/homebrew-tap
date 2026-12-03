# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.0"
  sha256 arm:   "d271dbf57eb65146acd2905cde4dd037f8ea3570060135e3d9b4fce3ea2cd03f",
         intel: "c8a43bde93ccdc5ea4b2e3cfcf71f4bd6f08c144d5a5a345acb73113cafc9cf6"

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
