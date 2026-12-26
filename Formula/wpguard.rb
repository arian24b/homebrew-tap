class Wpguard < Formula
  desc "Scan, back up and monitor WordPress sites"
  homepage "https://github.com/arian24b/wpguard"
  url "https://github.com/arian24b/wpguard/archive/32f1b90fb47928f01f381280055df29df04d47c1.tar.gz"
  version "0.4.0"
  sha256 "45acbf19fad1db9a01f875a5868ca6cea4c6f11745111b0096b7d343eb4d5d6a"

  depends_on "python@3.14"
  depends_on "uv" => :build

  def install
    system "uv", "venv", "--python", Formula["python@3.14"].opt_bin/"python3.14", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "."
    bin.install_symlink libexec/"bin/wpguard"
    bin.install_symlink libexec/"bin/wpg"
  end

  test do
    assert_match "wpguard", shell_output("#{bin}/wpguard --help")
  end
end
