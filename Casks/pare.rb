cask "pare" do
  version "1.0.0-rc.4"
  sha256 "cfc1ea391ab0dea1cab972e5cc2f8e029251047fe738ecd7b9792bef3ed3915a"

  url "https://github.com/yudgnahk/pare/releases/download/v#{version}/Pare-#{version}-adhoc.dmg"
  name "Pare"
  desc "Safety-first disk cleanup for developers"
  homepage "https://github.com/yudgnahk/pare"

  livecheck do
    url :url
    strategy :git
    regex(/^v?(\d+(?:\.\d+)+(?:-rc\.\d+)?)$/i)
  end

  depends_on macos: :ventura

  app "Pare.app"

  zap trash: [
    "~/Library/Application Support/Pare",
    "~/Library/Caches/com.yudgnahk.pare",
    "~/Library/Preferences/com.yudgnahk.pare.plist",
  ]

  caveats <<~EOS
    Pare is ad-hoc signed and not notarized yet, so macOS blocks the first launch.
    Open Pare once, then go to System Settings > Privacy & Security and click "Open Anyway".
    Grant Full Disk Access when Pare asks.
  EOS
end
