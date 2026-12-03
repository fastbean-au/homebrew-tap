# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.2/hippocampus-mcp_v0.56.2_darwin_arm64.tar.gz"
      sha256 "d7e972377529534e5601babc13ea5817db76ff62fed4ef379e888faaec0f491e"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.2/hippocampus-mcp_v0.56.2_darwin_amd64.tar.gz"
      sha256 "7634fa4fa7de1a04923243d9f6536bc1d0eabf27ff580491592da404a81f8504"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.2/hippocampus-mcp_v0.56.2_linux_arm64.tar.gz"
      sha256 "29a2dae751456e66a11c5b2500e9d4556e20e013c7ed0ca8674b73111e6ab320"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.2/hippocampus-mcp_v0.56.2_linux_amd64.tar.gz"
      sha256 "d2953868abab192de1cfbf3dc6fd8fe40ad68520ce3ae534f66023f8c8bd886a"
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
