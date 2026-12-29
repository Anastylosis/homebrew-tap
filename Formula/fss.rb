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
  version "1.37.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/FSS/releases/download/v1.37.0/fss-v1.37.0-darwin-arm64.tar.gz"
      sha256 "a20316b28684e3b2236f35675681bb61001ae86afdfaaf70525d29d17986e166"
    end
    on_intel do
      url "https://github.com/Anastylosis/FSS/releases/download/v1.37.0/fss-v1.37.0-darwin-amd64.tar.gz"
      sha256 "48680183380f10d0faee0e43cdb4292395de6455729ac05e0d2f06fc5ba2ff28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/FSS/releases/download/v1.37.0/fss-v1.37.0-linux-arm64.tar.gz"
      sha256 "6a01d4e3527cd06238fb71c4965f80b144a1f9d251c7790a239da8e4f1cb98d7"
    end
    on_intel do
      url "https://github.com/Anastylosis/FSS/releases/download/v1.37.0/fss-v1.37.0-linux-amd64.tar.gz"
      sha256 "f1557c7fc3fe56cc5def0dd8ed623cd03450be074ca1d9e1ab5a4f606a0e5c91"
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
