# Template for the Homebrew formula. The release workflow renders this into
# Anastylosis/homebrew-tap as Formula/fss.rb, substituting VERSION and the four
# __SHA256_*__ placeholders with the checksums from the release's SHA256SUMS.
#
# Binary, not source: the release already publishes darwin and linux tarballs,
# so an install is a download and an extract. A source formula would make every
# user build the ~1,900 scrapers with a Go toolchain they may not have.
#
# Keep this file and the workflow's placeholder list in step — the render step
# fails loudly on a leftover placeholder rather than shipping a formula that
# cannot compute a checksum.
class Fss < Formula
  desc "Scrapes all scenes and metadata from a studio URL"
  homepage "https://github.com/Anastylosis/FSS"
  # Explicit on purpose. Homebrew's URL scan reads fss-v1.30.1-darwin-arm64.tar.gz
  # as version "64" on macOS (it takes the trailing number), so without this
  # line `brew test` compares against 64. On Linux the amd64 URL scans
  # correctly, which makes `brew audit` call the line redundant there — the
  # tap's CI runs audit with --except=version for exactly this reason.
  version "1.36.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/FSS/releases/download/v1.36.0/fss-v1.36.0-darwin-arm64.tar.gz"
      sha256 "a2a424a108b058cafc2931a1373739fd727d45cae41bb61a7d62b5d91f536e4e"
    end
    on_intel do
      url "https://github.com/Anastylosis/FSS/releases/download/v1.36.0/fss-v1.36.0-darwin-amd64.tar.gz"
      sha256 "eb47eac4dd5daf6f469edb583204f1c15302474da8ecdf28f3e5eaf310e2fdf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/FSS/releases/download/v1.36.0/fss-v1.36.0-linux-arm64.tar.gz"
      sha256 "d88044108739552d509c19f306e26b1a3be8c95ace4e0caac157e24c0fd453b7"
    end
    on_intel do
      url "https://github.com/Anastylosis/FSS/releases/download/v1.36.0/fss-v1.36.0-linux-amd64.tar.gz"
      sha256 "59c8a3fc597d245f102e0aa6029231bfc38b3ba123ef50475a124152ad4fdc20"
    end
  end

  def install
    bin.install "fss"
    generate_completions_from_executable(bin/"fss", "completion")
  end

  test do
    # `fss version` reaches the network to check for a newer release, so assert
    # against --help, which is offline. A formula test that needs the network
    # fails in Homebrew's sandboxed CI for reasons unrelated to the package.
    assert_match "FullStudioScraper", shell_output("#{bin}/fss --help")
    assert_match version.to_s, shell_output("#{bin}/fss --version")
  end
end
