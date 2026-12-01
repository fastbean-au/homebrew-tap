# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.55.1/hippo_v0.55.1_darwin_arm64.tar.gz"
      sha256 "c65304c1b8867f8677a5c44222a43c242178e1074e72565ed28d072dbeddf06b"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.55.1/hippo_v0.55.1_darwin_amd64.tar.gz"
      sha256 "4764902b6bb5ad54a46f1af734f87490ed7d46920ce493d77915460716cac8c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.55.1/hippo_v0.55.1_linux_arm64.tar.gz"
      sha256 "28cb923c6cec2caccdf8e1103ab5e39108853dc495ae91cc587c3780962b05cb"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.55.1/hippo_v0.55.1_linux_amd64.tar.gz"
      sha256 "8a4b2c1777ccd1645aaa1f1506fa516c695763e4724ac10661cb487b7028d45a"
    end
  end

  def install
    bin.install "hippo"

    # Shell completions are emitted by the client itself (`hippo completion <shell>`), driven off the
    # same command registry as the CLI, so they never drift from the command surface.
    generate_completions_from_executable(bin/"hippo", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hippo --version 2>&1")
  end
end
