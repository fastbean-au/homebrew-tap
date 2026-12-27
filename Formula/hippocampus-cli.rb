# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.3/hippo_v0.57.3_darwin_arm64.tar.gz"
      sha256 "d74d27da2b7f1217374c22fd9b62f2c1bec9db19f32cf7c7121847c564562e03"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.3/hippo_v0.57.3_darwin_amd64.tar.gz"
      sha256 "15af97f2abf7c7c52642a47c75c5d8b913d016499c32708d7eedc1941558acdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.3/hippo_v0.57.3_linux_arm64.tar.gz"
      sha256 "4fbf535f10168761b172d79127c0916f031356e06060dc6c7f027ab2b8bf3067"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.3/hippo_v0.57.3_linux_amd64.tar.gz"
      sha256 "aca6814fad8726dc546a1ec59f800a6a381eeb66edad403fded0bd88f595d93c"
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
