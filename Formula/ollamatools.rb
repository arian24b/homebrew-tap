class Ollamatools < Formula
  desc "Update, back up and restore Ollama models"
  homepage "https://github.com/arian24b/ollamatools"
  url "https://github.com/arian24b/ollamatools/archive/3f652a0104f03d3a88959df98fd945dbf9719aab.tar.gz"
  version "1.3.6"
  sha256 "4ed48044fff0fc4845a95f8d44bf2dae4c5daeed858f86323a0299e73f5ea4ed"

  depends_on "python@3.14"
  depends_on "uv" => :build

  def install
    system "uv", "venv", "--python", Formula["python@3.14"].opt_bin/"python3.14", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "."
    bin.install_symlink libexec/"bin/ollama-tool-cli"
    bin.install_symlink "ollama-tool-cli" => "ollamatools"
  end

  test do
    assert_match "ollama-tool-cli", shell_output("#{bin}/ollamatools --help")
  end
end
