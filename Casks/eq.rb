cask "eq" do
  version "0.7.3"
  sha256 "f4d32c9d294e2368fe639c649e94ed3abcd62f0b6f39c8799102d05e8287a3f5"

  url "https://github.com/dylenq/macos-parametric-eq/releases/download/v#{version}/EQ.zip"
  name "EQ"
  desc "System-wide parametric equalizer"
  homepage "https://dylenq.github.io/macos-parametric-eq/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "EQ.app"

  zap trash: "~/Library/Application Support/eq"

  caveats <<~EOS
    EQ is not notarized. On first launch open System Settings > Privacy & Security
    and click "Open Anyway", then allow System Audio Recording.
    It needs macOS 14.2 or later.
  EOS
end
