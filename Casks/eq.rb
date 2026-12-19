cask "eq" do
  version "0.7.1"
  sha256 "d9838d58adbdce34ec915fdcf6675de68f496ca58a4c8698dde3ada60f8fdd11"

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
