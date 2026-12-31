cask "pulsereader" do
  version "0.2.0"
  sha256 "30098a3a5e8257eaae296ac4fac5bb4399e3c52be40a4a66ce50e98c965b3f75"

  url "https://github.com/PulseReader/PulseReader/releases/download/v#{version}/PulseReader-macos.dmg"
  name "PulseReader"
  desc "Log viewer for rotated files and SSH servers"
  homepage "https://github.com/PulseReader/PulseReader"

  depends_on macos: :monterey

  app "PulseReader.app"

  zap trash: [
    "~/Library/Application Support/PulseReader",
    "~/Library/Logs/PulseReader",
    "~/Library/Preferences/io.github.pulsereader.PulseReader.plist",
    "~/Library/Saved Application State/io.github.pulsereader.PulseReader.savedState",
  ]

  caveats <<~EOS
    This build is not notarized by Apple, so macOS stops it the first time.
    Open it once, then choose Open Anyway in System Settings > Privacy & Security.
  EOS
end
