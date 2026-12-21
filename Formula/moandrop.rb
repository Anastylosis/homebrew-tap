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
  version "0.4.2"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.4.2/moandrop-v0.4.2-darwin-arm64.tar.gz"
      sha256 "447718493c233ec864398d542be582bdd6a4c17fa5bb3625eaeeacebe40dd595"
    end
    on_intel do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.4.2/moandrop-v0.4.2-darwin-amd64.tar.gz"
      sha256 "fb0c2dd5b462a41bd22c230fb5366d7981326cce8b860e74a87a80f39eae31f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.4.2/moandrop-v0.4.2-linux-arm64.tar.gz"
      sha256 "2b68659d48c406fe8fba3045b647b4f54f624839cfef06497861800dd1f75a56"
    end
    on_intel do
      url "https://github.com/Anastylosis/MoanDrop/releases/download/v0.4.2/moandrop-v0.4.2-linux-amd64.tar.gz"
      sha256 "477d2d2ac340d97c65ff733e809d7214ecedd1479da90e7d89c3e23d71944184"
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
