cask "eq" do
  version "0.5.0"
  sha256 "7e256c7e63ad74b5e2db6ebc2177b45b0393f10be1343e31593c9121ceeeb49e"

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
