class Loop < Formula
  desc "Share tools between devices with a terminal dashboard and local MCP server"
  homepage "https://useloop.sh"
  url "https://github.com/mattsegura/loop/archive/refs/tags/v4.1.0.tar.gz"
  version "4.1.0"
  sha256 "0d1df885d90cf628b9aaafd09bed2770b3256eefad656bb0112c792dc17c249c"
  license "AGPL-3.0-only"
  head "https://github.com/mattsegura/loop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    bin.install_symlink "loop" => "loop-ui"
    bin.install_symlink "loop" => "loop-mcp"
  end

  test do
    assert_match "loop #{version}", shell_output("#{bin}/loop --version")
    assert_match "DEMO", shell_output("#{bin}/loop-ui --demo --once")
    assert_match "loop mcp", shell_output("#{bin}/loop-mcp --help")
  end
end
