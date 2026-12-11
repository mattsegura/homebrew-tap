class Loop < Formula
  desc "Open-source, peer-to-peer capability pipe for AI agents (CLI + MCP + iroh P2P)"
  homepage "https://github.com/mattsegura/loop"
  url "https://github.com/mattsegura/loop/releases/download/v3.0.0/loop.tar.gz"
  version "3.0.0"
  sha256 "de9f213d3e76de49916de8f121e625d4349ae87a4aa78e88e36567554d8a7654"
  license "AGPL-3.0-only"

  depends_on "node"

  on_macos do
    on_arm do
      resource "loop-net" do
        url "https://github.com/mattsegura/loop/releases/download/v3.0.0/loop-net-darwin-arm64", using: :nounzip
        sha256 "4641b113c82d044c125ecaab0f29b86c0f3bd86e15aa9e41ca2f36f040b1e04b"
      end
    end
    on_intel do
      resource "loop-net" do
        url "https://github.com/mattsegura/loop/releases/download/v3.0.0/loop-net-darwin-x64", using: :nounzip
        sha256 "bb1a80bf36565239bc527fea4e83f63dd85b25cc1f1e5cda313ebed9f9c81d4b"
      end
    end
  end

  on_linux do
    on_arm do
      resource "loop-net" do
        url "https://github.com/mattsegura/loop/releases/download/v3.0.0/loop-net-linux-arm64", using: :nounzip
        sha256 "a777bab9a650b82ad067d36c53ba4124246e26689c5b762abd9ae36db61b3abc"
      end
    end
    on_intel do
      resource "loop-net" do
        url "https://github.com/mattsegura/loop/releases/download/v3.0.0/loop-net-linux-x64", using: :nounzip
        sha256 "8ec4e043e4db6425e2fde13b04a8bc1b93d42f579c03ba9a21072ecbeca68706"
      end
    end
  end

  def install
    libexec.install Dir["*"]

    ENV["LOOP_NO_BINARY"] = "1"
    ENV["npm_config_cache"] = (buildpath/".npm-cache").to_s
    cd libexec do
      system Formula["node"].opt_bin/"npm", "ci", "--omit=dev", "--no-audit", "--no-fund"
    end

    platform = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    tagged_bin = "loop-net-#{platform}-#{arch}"

    resource("loop-net").stage do
      (libexec/"bin").install tagged_bin
      chmod 0755, libexec/"bin"/tagged_bin
    end

    (bin/"loop").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/scripts/loop.mjs" "$@"
    EOS
    chmod 0755, bin/"loop"
  end

  test do
    assert_match "loop #{version}", shell_output("#{bin}/loop version")
    output = shell_output("#{bin}/loop doctor --json")
    assert_match "\"iroh_binary\"", output
    assert_match "\"status\": \"pass\"", output
  end
end
