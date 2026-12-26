class Linkcovery < Formula
  desc "Organize and search bookmarks from a terminal or browser"
  homepage "https://github.com/arian24b/linkcovery"
  url "https://github.com/arian24b/linkcovery/archive/904b945c2a98cfbbe1eb4ae4dc30e8c3fb541a61.tar.gz"
  version "1.9.1"
  sha256 "b463f55b8f16ac5645294c3c41f42001143ecef0f83307c71b1ba465dfb51870"

  depends_on "python@3.14"
  depends_on "uv" => :build

  def install
    system "uv", "venv", "--python", Formula["python@3.14"].opt_bin/"python3.14", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "."
    bin.install_symlink libexec/"bin/linkcovery"
  end

  test do
    assert_match "linkcovery", shell_output("#{bin}/linkcovery --help")
  end
end
