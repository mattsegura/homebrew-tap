class Loop < Formula
  desc "Standalone encrypted peer-to-peer agent pipe and whitelist powered by iroh QUIC"
  homepage "https://useloop.sh"
  url "https://github.com/mattsegura/loop/archive/refs/tags/v4.0.0.tar.gz"
  version "4.0.0"
  # Update sha256 after pushing tag v4.0.0 to mattsegura/loop (or install with --HEAD).
  license "AGPL-3.0-only"
  head "https://github.com/mattsegura/loop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "loop #{version}", shell_output("#{bin}/loop --version")
    assert_match "iroh QUIC", shell_output("#{bin}/loop help")
  end
end
