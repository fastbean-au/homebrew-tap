# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.0/hippocampus-mcp_v0.57.0_darwin_arm64.tar.gz"
      sha256 "781261de979ad6fe70a052ff88068a02a0ddf3f8c8f2df7bb9fa16106a46127f"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.0/hippocampus-mcp_v0.57.0_darwin_amd64.tar.gz"
      sha256 "f10e0ed9e9cce7af6809145d0963b031f1cfc8adadfee4d871f8a502453b0210"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.0/hippocampus-mcp_v0.57.0_linux_arm64.tar.gz"
      sha256 "4ea98f1949a9ee0a09f4fe4885f942228c2f29090261047100aa5d6a444a2304"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.0/hippocampus-mcp_v0.57.0_linux_amd64.tar.gz"
      sha256 "594b16b22175a8497e128f556a12c761cf13c18ab0e1e3af7799bc697b5795ba"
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
