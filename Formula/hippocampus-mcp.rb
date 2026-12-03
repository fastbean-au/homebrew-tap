# The standalone Model Context Protocol bridge (`hippocampus-mcp`). A prebuilt-binary formula: it
# downloads the per-arch release tarball published by the hippocampus repo's release workflow.
# version + sha256 are bumped from that release's checksums.txt (by hand or the repo's bump job).
class HippocampusMcp < Formula
  desc "Model Context Protocol bridge for the Hippocampus memory service"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippocampus-mcp_v0.56.1_darwin_arm64.tar.gz"
      sha256 "c154ca295ceab7417af0f353fa0ccd3dcf0fe616a029ac3105de654e11e403c5"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippocampus-mcp_v0.56.1_darwin_amd64.tar.gz"
      sha256 "a585064ecb39bc715eb5fec835f1a893b1180ae9bfcc7f780ac1435752637bd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippocampus-mcp_v0.56.1_linux_arm64.tar.gz"
      sha256 "7a5f5655edfa2143bad29f47be9a4c1166069251904673334ac46059ff76c3e9"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippocampus-mcp_v0.56.1_linux_amd64.tar.gz"
      sha256 "1f23af5369455a510454962ce54eb3d8fff87be0bfae4900f0d395c4133f8d6d"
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
