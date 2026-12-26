class Cfui < Formula
  desc "Locate or install the cfui skill for Python CLI development"
  homepage "https://github.com/arian24b/cfui"
  url "https://github.com/arian24b/cfui/archive/aa45d9d482c74e4edd1678c3fd3d02c0838a8c36.tar.gz"
  version "1.1.0"
  sha256 "23d742b6acd6ffea70696d855a3426d722e410e9de402e62f4c8b1df7400c43d"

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
