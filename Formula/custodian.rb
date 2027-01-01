# Template for the Homebrew formula. The release workflow renders this into
# Anastylosis/homebrew-tap as Formula/custodian.rb, substituting VERSION and
# the four __SHA256_*__ placeholders with the checksums from the release's
# SHA256SUMS.
#
# Binary, not source: the release already publishes darwin and linux
# tarballs, so an install is a download and an extract. A source formula
# would make every user build with a Go toolchain they may not have.
#
# Keep this file and the workflow's placeholder list in step — the render step
# fails loudly on a leftover placeholder rather than shipping a formula that
# cannot compute a checksum.
class Custodian < Formula
  desc "Finds and resolves duplicate video scenes in a Stash or Cove library"
  homepage "https://github.com/Anastylosis/Custodian"
  # Explicit on purpose. Homebrew's URL scan reads
  # custodian-v0.4.1-darwin-arm64.tar.gz as version "64" on macOS (it takes
  # the trailing number), so without this line `brew test` compares against
  # 64. On Linux the amd64 URL scans correctly, which makes `brew audit` call
  # the line redundant there — the tap's CI runs audit with --except=version
  # for exactly this reason.
  version "1.3.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Custodian/releases/download/v1.3.0/custodian-v1.3.0-darwin-arm64.tar.gz"
      sha256 "2e7466160177e1d3f4d8468c35a925bbbb0086900d018d59fd31b768bdba2c09"
    end
    on_intel do
      url "https://github.com/Anastylosis/Custodian/releases/download/v1.3.0/custodian-v1.3.0-darwin-amd64.tar.gz"
      sha256 "23dd3841f79ecf4e7d43f44122f52e64b782045f51ec7f56b6e116d619195655"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Custodian/releases/download/v1.3.0/custodian-v1.3.0-linux-arm64.tar.gz"
      sha256 "a1a863ba921bf17d6fbff6649fb2cf8a3b26dd40edd7f73aef96b60e651d4f58"
    end
    on_intel do
      url "https://github.com/Anastylosis/Custodian/releases/download/v1.3.0/custodian-v1.3.0-linux-amd64.tar.gz"
      sha256 "9ef7a70dbaf533cc84806cb71bb462b74d2ce369ce227db0ce02d75e51b4d481"
    end
  end

  def install
    bin.install "custodian"
    generate_completions_from_executable(bin/"custodian", "completion")
  end

  test do
    # `custodian config init` and `--version` never touch the network, unlike
    # a command that reaches Stash — see internal/cli/config.go. A formula
    # test that needs the network fails in Homebrew's sandboxed CI for
    # reasons unrelated to the package.
    assert_match "Stash", shell_output("#{bin}/custodian --help")
    assert_match version.to_s, shell_output("#{bin}/custodian --version")

    system bin/"custodian", "config", "init", "--config", testpath/"config.yaml"
    assert_path_exists testpath/"config.yaml"
  end
end
