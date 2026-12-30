set -eu

version=${1:?Name the version, such as 0.1.0.}
version=${version#v}
from=${2:-}
if [ -n "$from" ]; then
  from=$(cd "$from" && pwd)
fi
cd "$(dirname "$0")"

file=PulseReader-macos.dmg
base=https://github.com/PulseReader/PulseReader/releases/download
fetched=$(mktemp -d)
trap 'rm -rf "$fetched"' EXIT

if [ -n "$from" ]; then
  path=$from/$file
else
  path=$fetched/$file
  curl -fsSL "$base/v$version/$file" -o "$path"
fi
if [ ! -f "$path" ]; then
  echo "$file is missing." >&2
  exit 1
fi
sum=$(
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$path"
  else
    shasum -a 256 "$path"
  fi | cut -d ' ' -f 1
)

if [ -z "${NOTARIZED:-}" ] && command -v xcrun >/dev/null 2>&1 && xcrun stapler validate "$path" >/dev/null 2>&1; then
  NOTARIZED=true
fi

mkdir -p Casks
cat >Casks/pulsereader.rb <<END
cask "pulsereader" do
  version "$version"
  sha256 "$sum"

  url "$base/v#{version}/$file"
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
END
if [ "${NOTARIZED:-}" != true ]; then
  cat >>Casks/pulsereader.rb <<'END'

  caveats <<~EOS
    This build is not notarized by Apple, so macOS stops it the first time.
    Open it once, then choose Open Anyway in System Settings > Privacy & Security.
  EOS
END
fi
echo end >>Casks/pulsereader.rb
echo "Wrote Casks/pulsereader.rb for $version."
