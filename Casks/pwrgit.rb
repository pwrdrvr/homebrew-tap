cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.71.1"
  sha256 arm:   "98052dd04b0a6d1150be51562ab6cd097c5139ec889fb8022e65a9c7fe9a17df",
         intel: "9cb8850b2152b6adcfe72a3f64137a3a827652b9a906f7a5c4408e2fce1b7a6d"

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
