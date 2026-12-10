# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.1/hippo_v0.57.1_darwin_arm64.tar.gz"
      sha256 "3d9421650344d2290c72f52a656726a5ce0ef276429f55f117ac8c1f252a7e57"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.1/hippo_v0.57.1_darwin_amd64.tar.gz"
      sha256 "5afaefdd886964bf286bbe8569e3d1eb21462fc2992a7ec2424bba3206af855a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.1/hippo_v0.57.1_linux_arm64.tar.gz"
      sha256 "2aecd54e0a74f98c3d9f5a98eae704eee662ca4107e3d8c5cb651a03735b138d"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.1/hippo_v0.57.1_linux_amd64.tar.gz"
      sha256 "143db2ca840f07a3c0a920cceae01f139a7a4e3ce880c101ffb573cfd4afaf26"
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
