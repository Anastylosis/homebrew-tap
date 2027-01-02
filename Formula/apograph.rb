# Template for the Homebrew formula. The release workflow renders it into
# Anastylosis/homebrew-tap as Formula/apograph.rb, filling in VERSION and the
# four __SHA256_*__ placeholders from the release's SHA256SUMS. Keep the
# placeholders in step with the workflow: it fails on a leftover one.
class Apograph < Formula
  desc "Moves the curated part of a media library to another, verifying on the way"
  homepage "https://github.com/Anastylosis/Apograph"
  # Homebrew reads apograph-v1.2.3-darwin-arm64.tar.gz as version "64".
  version "0.1.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Anastylosis/Apograph/releases/download/v0.1.0/apograph-v0.1.0-darwin-arm64.tar.gz"
      sha256 "4804cf6b51496e0f06bf8a8d27d619a7c3ca5e911780f9fc3018d053031d370f"
    end
    on_intel do
      url "https://github.com/Anastylosis/Apograph/releases/download/v0.1.0/apograph-v0.1.0-darwin-amd64.tar.gz"
      sha256 "ef82eedb0120171af07c825c4dea97e76302f10b91a35d49d0099e6fc9905615"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Anastylosis/Apograph/releases/download/v0.1.0/apograph-v0.1.0-linux-arm64.tar.gz"
      sha256 "3b30a1be5042d5703008c883ff4d5226abc4e63b12fad31d9b1df3ed26d680a5"
    end
    on_intel do
      url "https://github.com/Anastylosis/Apograph/releases/download/v0.1.0/apograph-v0.1.0-linux-amd64.tar.gz"
      sha256 "7cf1ca4abbc8efd1d70b46d1a5c6a6fc276006b909d87ddd8e98f69d90056887"
    end
  end

  def install
    bin.install "apograph"
    generate_completions_from_executable(bin/"apograph", "completion")
  end

  test do
    # Neither touches the network.
    assert_match version.to_s, shell_output("#{bin}/apograph --version")
    system bin/"apograph", "config", "init", "--config", testpath/"config.yaml"
    assert_path_exists testpath/"config.yaml"
  end
end
