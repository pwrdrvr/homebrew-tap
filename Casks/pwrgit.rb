cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.84.0"
  sha256 arm:   "48a4fe91d6fdc387a998a1bd78b26f9c288b9e58c73252ad49eebd6e95052881",
         intel: "af5dc91216bdce0bc7eddc371c419d558f5c2d31117df8a46780ae3bef743030"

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
