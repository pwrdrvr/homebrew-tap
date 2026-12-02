cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.70.0"
  sha256 arm:   "5b63cec052eef43bdc177377ecf002f081cbf3fd7faf5afaaceceef715cb8aaf",
         intel: "48cfc830350ddc8fac97823ed4daf8718f364017357e96795522a01276d56697"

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
