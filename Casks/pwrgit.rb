cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.71.0"
  sha256 arm:   "1145921f4a5fccd323c8e7a16613ae70dbc2cdef3c783eb552cb5500198652f8",
         intel: "32b3747dba6fbd5c6bd87102a2720e245ba2486547a579328e93c949e87b6d0d"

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
