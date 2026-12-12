cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.75.1"
  sha256 arm:   "6be9fb48a5368d60b0486dfb48eaf2c628d80443b3f362db925e52df9fdd425b",
         intel: "30a1afbd45affc1af547b76ec37b064badc736d67808188c12ca0d51da8481b9"

  url "https://github.com/pwrdrvr/PwrGit/releases/download/v#{version}/PwrGit-#{version}-#{arch}.dmg"
  name "PwrGit"
  desc "Desktop Git client for managing repositories and worktrees"
  homepage "https://pwrgit.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "PwrGit.app"
end
