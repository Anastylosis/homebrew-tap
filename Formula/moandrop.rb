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
  version "0.7.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.7.0/moandrop-v0.7.0-darwin-arm64.tar.gz"
      sha256 "7263b481391194532e328a280c79ae02461d00d67c366bf1e3b8c3ed8cabe43f"
    end
    on_intel do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.7.0/moandrop-v0.7.0-darwin-amd64.tar.gz"
      sha256 "1efad80be8fbcc8963035d460be53bfebaff359f20c6bb60465ea25aede5dcb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.7.0/moandrop-v0.7.0-linux-arm64.tar.gz"
      sha256 "aa47dc880fdefd526c57e70b5b9245140e393c91f8ef57214f943ac53523ec2c"
    end
    on_intel do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.7.0/moandrop-v0.7.0-linux-amd64.tar.gz"
      sha256 "dae32f834546b5f35e88faaa39e085d6a470f51e9cc80f722c825b73371239aa"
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
