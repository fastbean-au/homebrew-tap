# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.5/hippo_v0.57.5_darwin_arm64.tar.gz"
      sha256 "a888ed23e869eafc866b5a1ebc5bea1089ff0de8b17fe6c905620249f8008b4c"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.5/hippo_v0.57.5_darwin_amd64.tar.gz"
      sha256 "008fab280d26b70e84e5e06d78f6e9547b07390f018b29bbac4cd097b25ad620"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.5/hippo_v0.57.5_linux_arm64.tar.gz"
      sha256 "b7e9066774615bddeada804ff247378c90b7d5fd010881f4a6bc67f8cacb76f0"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.5/hippo_v0.57.5_linux_amd64.tar.gz"
      sha256 "185b39cf8ca5204515953f788a7df4aaf9aafbaad11775268df40ce770b18f03"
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
