cask "tide" do
  version "1.4.218"
  sha256 "4f565d09235a7cabe4de15988f68d62f22743a29559f3e0179dd9bd264bf467c"

  url "https://cnb.cool/sadkf/tide-releases/-/releases/download/v#{version}/Tide-macOS-arm64.dmg",
      verified: "cnb.cool/sadkf/tide-releases/"
  name "Tide"
  desc "Parallel desktop workspace for Claude Code, Codex, and Git worktrees"
  homepage "https://tide.wwccdd.site/"

  livecheck do
    url "https://tide.wwccdd.site/api/releases/mac-arm64"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tide.app"

  zap trash: [
    "~/Library/Application Support/tide-ide",
    "~/Library/Caches/app.tidecode.desktop",
    "~/Library/Logs/tide-ide",
    "~/Library/Preferences/app.tidecode.desktop.plist",
    "~/Library/Saved Application State/app.tidecode.desktop.savedState",
  ]
end
