cask "eq" do
  version "0.8.0"
  sha256 "b4f74fdcb429880926626c2c7e761a3f074270554bf88d9a791f5ad87b194186"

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
