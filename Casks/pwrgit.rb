cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.77.1"
  sha256 arm:   "02696564bd98e6682e719e4b476d89f90e9286230b3968d658263d6ec5b82c32",
         intel: "7989124761508250e9b6d61c87580308b2faa05c1c97ee608bbe3c95f56d523e"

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
