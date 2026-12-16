cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.79.0"
  sha256 arm:   "4b3edd15317121f97906c359a169cdfc5e4071bfb886add8123c909afce3af13",
         intel: "234b42bb1e9c371b8a04018c165d70fa8532dbbadf1f2cca69613328a3a42158"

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
