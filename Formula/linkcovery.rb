class Linkcovery < Formula
  desc "Organize and search bookmarks from a terminal or browser"
  homepage "https://github.com/arian24b/linkcovery"
  url "https://github.com/arian24b/linkcovery/archive/0b0c4ba269adfd62aef1be2544a0d2ce243d5fdf.tar.gz"
  version "1.9.0"
  sha256 "16d17cdffbf87ffecd037febd08d28cfe89602f25df38e328d36a4084d2bd2cf"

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
