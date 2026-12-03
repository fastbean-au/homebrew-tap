# The `hippo` command-line client. A prebuilt-binary formula: it downloads the per-arch release
# tarball published by the hippocampus repo's release workflow. version + sha256 are bumped from
# that release's checksums.txt (by hand or the repo's Homebrew bump job).
class HippocampusCli < Formula
  desc "Stateless command-line client for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.0/hippo_v0.56.0_darwin_arm64.tar.gz"
      sha256 "18de32ffb47a561c9ed2144722dbd87978fed0243b9ab34995c751015edc38b4"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.0/hippo_v0.56.0_darwin_amd64.tar.gz"
      sha256 "19e57fc0aa7b93efe6ee28a6f73d03aab8d712877011abec57de7647d602fa07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.0/hippo_v0.56.0_linux_arm64.tar.gz"
      sha256 "f03e5763dbbf93568e5f89e308f19916fcfdfb5e9f443efced06c19f032a79b3"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.0/hippo_v0.56.0_linux_amd64.tar.gz"
      sha256 "8fd542728b102da4c4eef0abf7477d4ad101ca62057020b50569ae707da7f154"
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
