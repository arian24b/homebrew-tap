class Dokploytools < Formula
  desc "Manage multiple Dokploy panels from the terminal"
  homepage "https://github.com/arian24b/dokploytools"
  url "https://github.com/arian24b/dokploytools/archive/8bc4366700e86587a7fb098f4c88f8d7832c8de9.tar.gz"
  version "1.1.0"
  sha256 "182cdd0ac1794c9dad7da160201d1dae56eca455f2a44587565cf76d1967dcb4"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./src"
    bin.install_symlink "dokploytools" => "dpt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dpt --version")
  end
end
