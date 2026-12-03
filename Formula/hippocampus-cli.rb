# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippo_v0.56.1_darwin_arm64.tar.gz"
      sha256 "1e01efba733f9f0cbc6ecd83a0d7a7ec9798b0d91c213c711a7ad93e62a74282"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippo_v0.56.1_darwin_amd64.tar.gz"
      sha256 "3e1b669f6d683b0d404d1d98a1366485723e646cc26bb59ff6212e6fe34066c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippo_v0.56.1_linux_arm64.tar.gz"
      sha256 "58fd3978f24586ef76a47946beab86ea64dfa514d8bf875139eb1429f3e9a8e2"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippo_v0.56.1_linux_amd64.tar.gz"
      sha256 "768f5854aa1823ff70e264e861fa996799b82208507415fbdc7bad6cd123746b"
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
