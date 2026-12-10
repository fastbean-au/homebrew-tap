# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.1/hippocampus-mcp_v0.57.1_darwin_arm64.tar.gz"
      sha256 "a08da64523cc1f1f80551443f9ec1c247be7fe01f5a8ab0354e89669863d4692"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.1/hippocampus-mcp_v0.57.1_darwin_amd64.tar.gz"
      sha256 "91e0badf4db04620d8cb196c218b6fbddb1f446f1906bac7f1b9463e0359b63a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.1/hippocampus-mcp_v0.57.1_linux_arm64.tar.gz"
      sha256 "bde50a52a78f2f9b876bef9b34893438fff81b25371bb1d35ae4fea27a85d771"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.57.1/hippocampus-mcp_v0.57.1_linux_amd64.tar.gz"
      sha256 "15400a251ac86cfec3dfc3bccd313ee8ff753b1c9733cd625fb960a395d69f06"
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
