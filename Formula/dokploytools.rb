class Dokploytools < Formula
  desc "Manage multiple Dokploy panels from the terminal"
  homepage "https://github.com/arian24b/dokploytools"
  url "https://github.com/arian24b/dokploytools/archive/05f2bbbe9bcbee09992f36b8ad01372a78a01eba.tar.gz"
  version "1.2.0"
  sha256 "91dfae628828542d759161a6674c4745a26040e59e9d172c91f40e72afc4905f"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./src"
    bin.install_symlink "dokploytools" => "dpt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dpt --version")
  end
end
