# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.0/hippocampus-mcp_v0.56.0_darwin_arm64.tar.gz"
      sha256 "9891bd70bf39bd02a5f5bb2d41b525f3ca0c7ea03dea26859af08d567889bec7"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.0/hippocampus-mcp_v0.56.0_darwin_amd64.tar.gz"
      sha256 "81ac2e365bcffbb7730e1480ac4b5212472baf6ee82fcf8076b5e02a904d0380"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.0/hippocampus-mcp_v0.56.0_linux_arm64.tar.gz"
      sha256 "de6092f36db373926b56785ccfc055c90907aa364f43cacda4aee01ca14b8966"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.0/hippocampus-mcp_v0.56.0_linux_amd64.tar.gz"
      sha256 "5f38e6a3c4776f5ebd4affb54300257e12fe3577b06eec3fc1f65d57dcceb97a"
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
