# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.3/hippocampus-mcp_v0.57.3_darwin_arm64.tar.gz"
      sha256 "6cc4f74bf2b6dce0596e5d7972d33228d52005692e0f55641ee2f1e13de84d40"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.3/hippocampus-mcp_v0.57.3_darwin_amd64.tar.gz"
      sha256 "bf64a07a0e3177ff2d7ecdeeadac893633980996f15e89bfb6519c1fcac2e81f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.3/hippocampus-mcp_v0.57.3_linux_arm64.tar.gz"
      sha256 "c416b5649f496ee219806cfe47cebdc7234651d9ba613d7148b942019567af3b"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.3/hippocampus-mcp_v0.57.3_linux_amd64.tar.gz"
      sha256 "a5da99e1c3acd80f66b710440578f0eb9e5b00e579f13c4248f74686b426d72f"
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
