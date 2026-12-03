# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.2/hippo_v0.56.2_darwin_arm64.tar.gz"
      sha256 "85ddf5bc14afc7782a3cd9cfa86cb8d95c512d37a7d79898da4444a34363d748"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.2/hippo_v0.56.2_darwin_amd64.tar.gz"
      sha256 "893d6e108a77d3bb2d021d0015a2432a1edc5b43e3a9f62c70cca5a303accf61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.2/hippo_v0.56.2_linux_arm64.tar.gz"
      sha256 "e5109ea97620d1f7cc24a7de6ebc0b31d3d603a89ef03fa6b72d3d0511531d0e"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.2/hippo_v0.56.2_linux_amd64.tar.gz"
      sha256 "8afce5ce3081e66e9c0fb4c1ef15ae4183feb1a285b4039a0bfdec6e5499c7d1"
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
