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
  version "0.6.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.6.0/moandrop-v0.6.0-darwin-arm64.tar.gz"
      sha256 "a9961ef78ca1a5f201ec84502519f7a1a13d682b6c4bda0b7ad0f39c42115089"
    end
    on_intel do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.6.0/moandrop-v0.6.0-darwin-amd64.tar.gz"
      sha256 "74f81d8a0e02030036c73d04a7778b2e242becda0dba31ac4a8d186647d0f2fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.6.0/moandrop-v0.6.0-linux-arm64.tar.gz"
      sha256 "1ada11b0561d5685b304cf98ba552c097eae60479fd1b1b67a0bec8de6ec81df"
    end
    on_intel do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.6.0/moandrop-v0.6.0-linux-amd64.tar.gz"
      sha256 "961eb16d56c14c753ea76e55bb0b6e41d57c891c921cebee5ebe33131de1f518"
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
