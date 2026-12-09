cask "pare" do
  version "1.0.0-rc.3"
  sha256 "40fb61cc5af7994a130d2676ce0eacd2ff9b921ecd536c238907c56358c0567f"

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
