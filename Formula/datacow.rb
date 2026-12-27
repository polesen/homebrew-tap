class Datacow < Formula
  desc "Zero-config terminal database explorer, like k9s or lazygit but for databases"
  homepage "https://github.com/polesen/datacow"
  url "https://github.com/polesen/datacow/releases/download/v0.7.0/datacow-0.7.0.tar.gz"
  sha256 "0e584ce13d42eb2fe89d58b5b62ce279f34578c0818f1b80ff4f9779da5a8738"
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
