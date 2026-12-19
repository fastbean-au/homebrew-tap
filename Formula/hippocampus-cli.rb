# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.2/hippo_v0.57.2_darwin_arm64.tar.gz"
      sha256 "518c4aef554201fdd4a7e75fb547301330c601c3bbc1130d17236d94fd564ec3"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.2/hippo_v0.57.2_darwin_amd64.tar.gz"
      sha256 "ef96ec7886ab334d37296c24f8a5a9729338875b10afa9e5ced85d7088c71de7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.2/hippo_v0.57.2_linux_arm64.tar.gz"
      sha256 "37febc5f37fedff3060ccfdaba71bbe85eb64af659399d6766ae0f7e5a3eec50"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.2/hippo_v0.57.2_linux_amd64.tar.gz"
      sha256 "c83d1e947d696e4134131539a25bc4a4d5ac5a500a3eb9a9d474ac6691b709a4"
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
