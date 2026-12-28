# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.4/hippocampus-mcp_v0.57.4_darwin_arm64.tar.gz"
      sha256 "8eb475bf336f25241ad08f013c5019d2bd5eb7395616b5ea7f862a64e3253fe9"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.4/hippocampus-mcp_v0.57.4_darwin_amd64.tar.gz"
      sha256 "3f4df62a02a4e20bdc382c7e06e871496e54aa2f20d64382ea91dcc8b191da17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.4/hippocampus-mcp_v0.57.4_linux_arm64.tar.gz"
      sha256 "4afa3a82000e5198bad4cd306df09c332dfd6b56955ac8606fcafa9a0da9270f"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.4/hippocampus-mcp_v0.57.4_linux_amd64.tar.gz"
      sha256 "c4b65db9c12f99a25441f30cfe4299f1f95117677b56594a4c6be4c82f4d0a2f"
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
