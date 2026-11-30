cask "pwrgit" do
  arch arm: "arm64", intel: "universal"

  version "0.67.0"
  sha256 arm:   "5ba7dfd357262816496a3afad2fba339dff23bce8b7b9312431ebe90cd9cc1a9",
         intel: "b231481755b78c62ec27499209c9c178675c7e451ee05b449f8a4d66a2da1b19"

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
  if respond_to?(:command_wrapper)
    command_wrapper "pwrgit", content: <<~SH
      #!/bin/sh
      exec #{Shellwords.escape("#{appdir}/PwrGit.app/Contents/Resources/git/bin/git")} "$@"
    SH
  end
end
