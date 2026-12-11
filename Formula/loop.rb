class Loop < Formula
  desc "Standalone encrypted peer-to-peer agent pipe and whitelist powered by iroh QUIC"
  homepage "https://useloop.sh"
  url "https://github.com/mattsegura/loop/archive/refs/tags/v4.0.0.tar.gz"
  version "4.0.0"
  sha256 "f99d9d7ca6f289a0c37ec5fde775d70387119f0c163227056e5bd14a5fc3e293"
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
