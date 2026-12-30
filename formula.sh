set -eu

tool=${1:?Name the program: pulse-tui or pulse-mcp.}
version=${2:?Name the version, such as 0.1.0.}
version=${version#v}
from=${3:-}
if [ -n "$from" ]; then
  from=$(cd "$from" && pwd)
fi
cd "$(dirname "$0")"

caveats=
case "$tool" in
pulse-tui)
  class=PulseTui
  repo=pulse_tui
  file=pulse-tui
  desc="Read, search and follow log files in the terminal"
  ;;
pulse-mcp)
  class=PulseMcp
  repo=pulse_mcp
  file=pulse-mcp-$version
  desc="MCP server that lets AI apps read and search your logs"
  caveats='
  def caveats
    <<~EOS
      Add it to your AI app with the folders it may read, for example:
        claude mcp add pulsereader -- #{opt_bin}/pulse-mcp ~/logs
    EOS
  end
'
  ;;
*)
  echo "There is no formula for $tool." >&2
  exit 1
  ;;
esac

base=https://github.com/PulseReader/$repo/releases/download/v$version
fetched=$(mktemp -d)
trap 'rm -rf "$fetched"' EXIT

sum_of() {
  name=$file-$1.tar.gz
  if [ -n "$from" ]; then
    path=$from/$name
  else
    path=$fetched/$name
    curl -fsSL "$base/$name" -o "$path" || return 1
  fi
  if [ ! -f "$path" ]; then
    echo "$name is missing." >&2
    return 1
  fi
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$path"
  else
    shasum -a 256 "$path"
  fi | cut -d ' ' -f 1
}

macos=$(sum_of macos)
linux_arm=$(sum_of linux-aarch64)
linux_intel=$(sum_of linux-x86_64)

mkdir -p Formula
cat >"Formula/$tool.rb" <<END
class $class < Formula
  desc "$desc"
  homepage "https://github.com/PulseReader/$repo"
  version "$version"

  on_macos do
    url "$base/$file-macos.tar.gz"
    sha256 "$macos"
  end

  on_linux do
    on_arm do
      url "$base/$file-linux-aarch64.tar.gz"
      sha256 "$linux_arm"
    end

    on_intel do
      url "$base/$file-linux-x86_64.tar.gz"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install "$tool"
  end
$caveats
  test do
    assert_match version.to_s, shell_output("#{bin}/$tool --version")
  end
end
END
echo "Wrote Formula/$tool.rb for $version."
