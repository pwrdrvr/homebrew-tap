cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.73.0"
  sha256 arm:   "68d142f8a3abbbe89fcb797e3799a7353b5465a644d5e14a8a88690c6030fd5a",
         intel: "e67bd3c8ca703b85886eff6649f259410ada0f11fcd7829d75147d84096669b9"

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
