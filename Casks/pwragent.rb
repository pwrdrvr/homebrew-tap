# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.10"
  sha256 arm:   "54253117ae2b8b1824c1d71db6418a65ae5b8856434ae8f24a22b87b882f4ad0",
         intel: "3ed8debf5ee2c9c6270affb5c32b0ed6dc2738431447ead078e689f22c0f1e4e"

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
