cask "eq" do
  version "0.6.0"
  sha256 "f4075c9722ad0d5c806c2c2887c4e60143fd69d2b73f73528e77f794a5b2369d"

  url "https://github.com/dylenq/macos-parametric-eq/releases/download/v#{version}/EQ.zip",
      verified: "github.com/dylenq/macos-parametric-eq/"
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
