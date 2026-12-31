# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.5/hippocampus-mcp_v0.57.5_darwin_arm64.tar.gz"
      sha256 "593754c7e38d2e4bc156d2d4b53d5cbd2c7a5df908236bf9870e26f926ad33d1"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.5/hippocampus-mcp_v0.57.5_darwin_amd64.tar.gz"
      sha256 "489c68d1890805f021db4e24dc2eb794b12892d0c34a8fa39dce65294606bb88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.5/hippocampus-mcp_v0.57.5_linux_arm64.tar.gz"
      sha256 "88d24a613db1b25db60f1e0c8eab85454e5bd67e4b7b04b15cc0185dc3562061"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.5/hippocampus-mcp_v0.57.5_linux_amd64.tar.gz"
      sha256 "30ede80f3b312119e519a40767c610617043e08063d390f397b8f5f240e1370b"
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
