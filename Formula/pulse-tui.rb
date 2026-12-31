class PulseTui < Formula
  desc "Read, search and follow log files in the terminal"
  homepage "https://github.com/PulseReader/pulse_tui"
  version "0.2.0"

  on_macos do
    url "https://github.com/PulseReader/pulse_tui/releases/download/v0.2.0/pulse-tui-macos.tar.gz"
    sha256 "3fce3dad2d6c5f84757027297f106a723adb0fb26ffae2435cb705d63f1d3c50"
  end

  on_linux do
    on_arm do
      url "https://github.com/PulseReader/pulse_tui/releases/download/v0.2.0/pulse-tui-linux-aarch64.tar.gz"
      sha256 "a2707714dc0e6b7c6956fd59304b56e422e73bdc1f962ce26a2d00428237ebb7"
    end

    on_intel do
      url "https://github.com/PulseReader/pulse_tui/releases/download/v0.2.0/pulse-tui-linux-x86_64.tar.gz"
      sha256 "ef1a42fb58aacd1faa5879f9068c6b8febec3dae2ac81d1af053cf35667de78f"
    end
  end

  def install
    bin.install "pulse-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pulse-tui --version")
  end
end
