# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.55.1/hippocampus-mcp_v0.55.1_darwin_arm64.tar.gz"
      sha256 "104edc666edd83da6cbdb9fdacff8bded142de036bae389fb2d56a95fe98c0b2"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.55.1/hippocampus-mcp_v0.55.1_darwin_amd64.tar.gz"
      sha256 "441d92fe775474e570ddace9a8abe3218becaefe2c2f6a8d24c4de2b171d0d72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.55.1/hippocampus-mcp_v0.55.1_linux_arm64.tar.gz"
      sha256 "b77afd3133c8f24d2e4b072a39b31fefe6ff3d3f3e02e162596909a675cf7a34"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.55.1/hippocampus-mcp_v0.55.1_linux_amd64.tar.gz"
      sha256 "016876df6a6c96680fdc7fa98cf584512dc8edc245397e20b831fc9604d2b090"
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
