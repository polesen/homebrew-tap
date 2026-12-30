class Datacow < Formula
  desc "Zero-config terminal database explorer, like k9s or lazygit but for databases"
  homepage "https://github.com/polesen/datacow"
  url "https://github.com/polesen/datacow/releases/download/v0.8.0/datacow-0.8.0.tar.gz"
  sha256 "2873d82b8b01d43dcd492273b61eced3f1b220e80f5aabc21ee7dd4f01857a17"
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
