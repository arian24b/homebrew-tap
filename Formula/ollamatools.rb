class Ollamatools < Formula
  desc "Update, back up and restore Ollama models"
  homepage "https://github.com/arian24b/ollamatools"
  url "https://github.com/arian24b/ollamatools/archive/ea7556ccb79cf0748658d1f11e5940dbb1f64543.tar.gz"
  version "1.3.7"
  sha256 "0061b3ab03541dad03d0f5960bc855d1f2408a8b48b52bcd63e1b839607d8273"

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
