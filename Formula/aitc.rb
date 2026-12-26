class Aitc < Formula
  desc "Count tokens and estimate model input costs"
  homepage "https://github.com/arian24b/aitc"
  url "https://github.com/arian24b/aitc/archive/7be2248afb89758339c06a6e55e1b9e50b22f871.tar.gz"
  version "1.1.0"
  sha256 "fdcd3b8f881f66bcc08f9a2ac5caefa89decb64590734ca8376bae43fe1b0ed7"
  revision 1

  depends_on "python@3.14"
  depends_on "rust" => :build if OS.mac?
  depends_on "uv" => :build

  def install
    system "uv", "venv", "--python", Formula["python@3.14"].opt_bin/"python3.14", libexec
    args = []
    # The macOS wheel lacks space for Homebrew to relocate the dylib ID.
    if OS.mac?
      ENV.append "RUSTFLAGS", "-C link-arg=-Wl,-headerpad_max_install_names"
      args = ["--no-binary", "tiktoken"]
    end
    system "uv", "pip", "install", "--python", libexec/"bin/python", *args, "."
    bin.install_symlink libexec/"bin/aitc"
  end

  test do
    assert_match "aitc", shell_output("#{bin}/aitc --help")
  end
end
