# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.4/hippo_v0.57.4_darwin_arm64.tar.gz"
      sha256 "40adad942613cc9c892a021f27f30886073a2a59444a88ae53a1b09d71fb7a23"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.4/hippo_v0.57.4_darwin_amd64.tar.gz"
      sha256 "0fe8ba1210962d4c1dfed9032fa74aa180f37a13933da2dab01645df0d82d2dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.4/hippo_v0.57.4_linux_arm64.tar.gz"
      sha256 "47cc1d89b26fc445bdf2ebec4802bbbdcdbcb3c224826545045b9e4876434659"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.4/hippo_v0.57.4_linux_amd64.tar.gz"
      sha256 "3f16d175e3660d768eb1ef92a1d9fb06e4955ef1e41398ad7d0936c73596f1f9"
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
