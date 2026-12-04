# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.0/hippo_v0.57.0_darwin_arm64.tar.gz"
      sha256 "71e41df6c5bcbc14169e5f6b913516e39714bb9180c3d3411d6916a0bf3fa52d"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.0/hippo_v0.57.0_darwin_amd64.tar.gz"
      sha256 "6d34758c0ddb67cf63c98b38e80822c28daf725b7ade2bfba9d1f38bcfcf9c85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.0/hippo_v0.57.0_linux_arm64.tar.gz"
      sha256 "5b5c9cd028bd205c4ca09130ad178fecd6e44d23d8da0421955665378442e80e"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.0/hippo_v0.57.0_linux_amd64.tar.gz"
      sha256 "f29c26f71858c438a2e58c93a740a522951b44e8e66b0c01777fec5dee255ca0"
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
