class Datacow < Formula
  desc "Zero-config terminal database explorer, like k9s or lazygit but for databases"
  homepage "https://github.com/polesen/datacow"
  url "https://github.com/polesen/datacow/releases/download/v0.3.0/datacow-0.3.0.tar.gz"
  sha256 "b11653b36ad518939def2e4478118ef20a8964de23c89f44b8cf319ad93d361e"
  license "MIT"
  head "https://github.com/polesen/datacow.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./cmd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/datacow --version")
  end
end
