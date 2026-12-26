class Cfui < Formula
  desc "Locate or install the cfui skill for Python CLI development"
  homepage "https://github.com/arian24b/cfui"
  url "https://github.com/arian24b/cfui/archive/db25581fd0eda709d3a9dbb0cb2991a8abc17681.tar.gz"
  version "1.1.0"
  sha256 "e0f7213189c35ce1a2c43f2e88629eacb0ec5b097fdebbfafe22187f50b45e47"

  depends_on "python@3.14"
  depends_on "uv" => :build

  def install
    system "uv", "venv", "--python", Formula["python@3.14"].opt_bin/"python3.14", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "."
    bin.install_symlink libexec/"bin/cfui"
  end

  test do
    assert_match "cfui", shell_output("#{bin}/cfui --help")
  end
end
