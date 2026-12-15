cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.78.0"
  sha256 arm:   "c7cb9b1caee6d35f1df357b9646de45afc6e4ab93d03e2c4480a4de52e7c3e37",
         intel: "38e302a41e81affab2e7211efe476e3fe5c6747209a1e9463f07e06168cf513c"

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
