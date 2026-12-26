class Dotgo < Formula
  desc "Compare and sync dotfiles across machines with Git"
  homepage "https://github.com/arian24b/dotgo"
  url "https://github.com/arian24b/dotgo/archive/7befc4ff578ce5086d3350ceafac4483235c45c6.tar.gz"
  version "1.0.0"
  sha256 "1c92178f019c5d5f0a08a85fa988bdeb1a0826e6a8968b8bcba0fb5e40b33053"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/dotgo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotgo --version")
  end
end
