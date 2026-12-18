cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.81.0"
  sha256 arm:   "7ec0ce09f20b882cd25caa5d568756c7c04918aef4255ee52fe80b2e76a795f4",
         intel: "e7ded4d97ca08c1b0a863a94b99b3189d980a2f12eef67ab02f6645104b72f48"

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
