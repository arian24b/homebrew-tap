class Dotgo < Formula
  desc "Compare and sync dotfiles across machines with Git"
  homepage "https://github.com/arian24b/dotgo"
  url "https://github.com/arian24b/dotgo/archive/29c110f00945514b0ef5d47c039e9abe102eb7cc.tar.gz"
  version "1.0.0"
  sha256 "6bc1844849cd97a1d16d21f13e38ce95aea45b000d047e32f221e736c65586dc"
  revision 1

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/dotgo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotgo --version")
  end
end
