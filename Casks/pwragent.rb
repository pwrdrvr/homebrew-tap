# frozen_string_literal: true

cask "pwragent" do
  arch arm: "arm64", intel: "x64"

  version "1.6.8"
  sha256 arm:   "724fa0bf82b48b06a74eea3a05991c892f5c567cd1bcdf18dfc5e8fce6f31a89",
         intel: "6c33b05526bf98c333685393dfbe203aa03f09a59481875a4f8e5b20efe18c5f"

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
