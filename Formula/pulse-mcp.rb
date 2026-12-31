class PulseMcp < Formula
  desc "MCP server that lets AI apps read and search your logs"
  homepage "https://github.com/PulseReader/pulse_mcp"
  version "0.2.0"

  on_macos do
    url "https://github.com/PulseReader/pulse_mcp/releases/download/v0.2.0/pulse-mcp-0.2.0-macos.tar.gz"
    sha256 "9ebc758f6b1335c00e0909773060a9bdc1514feca9cc5c10991046d39297903a"
  end

  on_linux do
    on_arm do
      url "https://github.com/PulseReader/pulse_mcp/releases/download/v0.2.0/pulse-mcp-0.2.0-linux-aarch64.tar.gz"
      sha256 "5fda8a88c20c5e07700a781dbd1d83c4de74171fbb6216c3c2106ad7ab4c1652"
    end

    on_intel do
      url "https://github.com/PulseReader/pulse_mcp/releases/download/v0.2.0/pulse-mcp-0.2.0-linux-x86_64.tar.gz"
      sha256 "d27b22f9918e58eaefe9e2e25a810bf7b2e2cd98900af23a131bf5a83d4c0c8a"
    end
  end

  def install
    bin.install "pulse-mcp"
  end

  def caveats
    <<~EOS
      Add it to your AI app with the folders it may read, for example:
        claude mcp add pulsereader -- #{opt_bin}/pulse-mcp ~/logs
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pulse-mcp --version")
  end
end
