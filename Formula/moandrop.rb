# Template for the Homebrew formula. The release workflow renders this into
# Anastylosis/homebrew-tap as Formula/moandrop.rb, substituting VERSION and
# the four __SHA256_*__ placeholders with checksums from the release's
# SHA256SUMS.
#
# Binary, not source: a source formula would demand a Go toolchain plus cgo
# and GL headers from every user; the release already publishes per-OS
# binaries built natively.
#
# Keep this file and the workflow's placeholder list in step — the render
# step fails loudly on a leftover placeholder rather than shipping a formula
# that cannot compute a checksum.
class Moandrop < Formula
  desc "Find and share subtitles for your videos by fingerprint, not filename"
  homepage "https://github.com/Anastylosis/MoanDrop"
  # Explicit on purpose: Homebrew's URL scan misreads the arch suffix as the
  # version on macOS (see the fss formula for the full story).
  version "0.5.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.5.0/moandrop-v0.5.0-darwin-arm64.tar.gz"
      sha256 "abb659f11d23cd562302bb086e0fdd16805ecc7c02dcc7197d23d89282e2a005"
    end
    on_intel do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.5.0/moandrop-v0.5.0-darwin-amd64.tar.gz"
      sha256 "f1da87676059ad145ee2618d920bf598128d8979fc0c4058fa2525b2bb33da08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.5.0/moandrop-v0.5.0-linux-arm64.tar.gz"
      sha256 "f3db47fd5ed4b6a1ed906e64ca821f60ebc7f0ee5e1cc2a92cf85d1a0f5ce353"
    end
    on_intel do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.5.0/moandrop-v0.5.0-linux-amd64.tar.gz"
      sha256 "1f3194a7263e60f02f2518b9c6eb5f45d77c40df6b61e62f51bf937411297f75"
    end
  end

  def install
    bin.install "moandrop"
    generate_completions_from_executable(bin/"moandrop", "completion")
  end

  test do
    # --help is offline; `moandrop` bare would try to open a window, which
    # Homebrew's sandboxed CI has no display for.
    assert_match "fingerprint", shell_output("#{bin}/moandrop --help")
    assert_match version.to_s, shell_output("#{bin}/moandrop --version")
  end
end
