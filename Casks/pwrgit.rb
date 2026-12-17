cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.80.0"
  sha256 arm:   "c94477953928bb5e3bd2bcdc8acdc24cf010f4fd21417607b113aa4a96c3a70a",
         intel: "964baf658e0c2423f5c992a3838feb4304c97b39a74ea5de5d455ae52151a86a"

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
