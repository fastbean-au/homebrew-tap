# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.2/hippocampus-mcp_v0.57.2_darwin_arm64.tar.gz"
      sha256 "53866c6a89c09c07e9d423dcf9c533afb5276745f75dac30ed652137b170ea6d"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.2/hippocampus-mcp_v0.57.2_darwin_amd64.tar.gz"
      sha256 "9fab48a74537e0db9286c49761c6652e86c1f2c1629bf415aac10f36ae39c4d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.2/hippocampus-mcp_v0.57.2_linux_arm64.tar.gz"
      sha256 "55b61a0f8c50892cb4567c1b979e3c3f8abf28f657a5b671e033200d9c403add"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.2/hippocampus-mcp_v0.57.2_linux_amd64.tar.gz"
      sha256 "2d1130305bb87de52b957fc49d4b36988181ef065095e9ade89453a270e05b74"
    end
  end

  def install
    bin.install "hippocampus-mcp"
  end

  def caveats
    <<~EOS
      hippocampus-mcp is a stdio/HTTP bridge that dials a running Hippocampus service.
      Point an MCP host at it, e.g.:
        hippocampus-mcp --address localhost:50051
      See https://github.com/fastbean-au/hippocampus/blob/main/docs/mcp.md
    EOS
  end

  test do
    # The bridge prints its version to stderr (stdout carries only the MCP JSON-RPC stream).
    assert_match version.to_s, shell_output("#{bin}/hippocampus-mcp --version 2>&1")
  end
end
