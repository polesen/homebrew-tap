class Datacow < Formula
  desc "Zero-config terminal database explorer, like k9s or lazygit but for databases"
  homepage "https://github.com/polesen/datacow"
  url "https://github.com/polesen/datacow/releases/download/v0.2.0/datacow-0.2.0.tar.gz"
  sha256 "55cacd93b603e46e794663e34e99eba2dba3ea4a0a02528b98239d72b63191df"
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
