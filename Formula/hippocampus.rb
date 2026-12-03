# The Hippocampus service. A prebuilt-binary formula: it downloads the per-arch release tarball
# published by the repo's release workflow. version + sha256 are bumped from that release's
# checksums.txt (by hand or the repo's bump job). Installs a default embedded-SQLite config and a
# `brew services` definition so the service can run in the background.
class Hippocampus < Formula
  desc "Memory service with intentional forgetting (gRPC/HTTP)"
  homepage "https://github.com/fastbean-au/hippocampus"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippocampus_v0.56.1_darwin_arm64.tar.gz"
      sha256 "019819e39e9e1e15632eb73be29099c6d6baecffe953b1698267efc73ea6e701"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippocampus_v0.56.1_darwin_amd64.tar.gz"
      sha256 "ab2822f8e4c55ad8291fe9d7f718c0908ff68008048ac1878d9fe509bb0ec485"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippocampus_v0.56.1_linux_arm64.tar.gz"
      sha256 "d19d228e5823ca0134a992659dd9a1974bacada25748e22f37b76bd877901bea"
    end
    on_intel do
      url "https://github.com/fastbean-au/hippocampus/releases/download/v0.56.1/hippocampus_v0.56.1_linux_amd64.tar.gz"
      sha256 "b8d2b2dd9ad6f8b356bd13387375bdea81dcfbae47393dd5f19c828441fe02d8"
    end
  end

  def install
    bin.install "hippocampus"

    # Data directory the default config points at (SQLite database + WAL live here).
    (var/"hippocampus").mkpath

    # Install a default embedded-SQLite config, but never clobber an operator's edited one on
    # upgrade. storage.directory is written with the real Homebrew prefix (/usr/local vs
    # /opt/homebrew) via #{var}.
    #
    # Kept in sync with deploy/systemd/config.json in the main repo; only storage.directory differs
    # (Homebrew's var). Held here rather than fetched from the repo so the formula does not depend
    # on source files existing at the tagged commit — only the released binary tarball does.
    config = etc/"hippocampus/config.json"
    unless config.exist?
      (etc/"hippocampus").mkpath
      config.write <<~JSON
        {
            "logging": { "level": "info", "json": true },
            "port": 50051,
            "bindAddress": "127.0.0.1",
            "gateway": { "port": 8080, "bindAddress": "127.0.0.1" },
            "auth": { "method": "none", "signingSecret": "" },
            "tls": { "enabled": false, "certFile": "", "keyFile": "" },
            "storage": {
                "driver": "sqlite",
                "directory": "#{var}/hippocampus",
                "postgres": { "dsn": "" }
            },
            "memory": { "limit": { "sizeBytes": 1048576 }, "minimumSignificance": 0 },
            "event": { "minimumSignificance": 0 },
            "sleep": { "periodSeconds": 3600 },
            "consolidation": {
                "minimumAgeInDays": 14,
                "aggressiveness": 1.0,
                "deletionThreshold": 10,
                "method": 1,
                "unitsOfAgeInDays": 1.0,
                "linkSignificanceWeight": 1.0,
                "recallSignificanceWeight": 1.0,
                "capacityMemories": 100000,
                "capacityPressureExponent": 4.0
            }
        }
      JSON
    end
  end

  def caveats
    <<~EOS
      Default config (embedded SQLite) installed to:
        #{etc}/hippocampus/config.json
      Memory store (SQLite database + WAL):
        #{var}/hippocampus

      Start in the background with:
        brew services start hippocampus
      or run in the foreground:
        hippocampus -c #{etc}/hippocampus/config.json

      gRPC on 127.0.0.1:50051, HTTP/JSON gateway (and /healthz) on 127.0.0.1:8080.
      Auth is off, so set auth.method before widening bindAddress / gateway.bindAddress.
    EOS
  end

  service do
    run [opt_bin/"hippocampus", "-c", etc/"hippocampus/config.json"]
    keep_alive true
    working_dir var/"hippocampus"
    log_path var/"log/hippocampus/out.log"
    error_log_path var/"log/hippocampus/err.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hippocampus --version 2>&1")
  end
end
