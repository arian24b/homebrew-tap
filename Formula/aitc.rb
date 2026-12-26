class Aitc < Formula
  desc "Count tokens and estimate model input costs"
  homepage "https://github.com/arian24b/aitc"
  url "https://github.com/arian24b/aitc/archive/1f799ff7cf84654865fc90c1890f4d503d9a3890.tar.gz"
  version "1.1.0"
  sha256 "89c3f5b8e8960e1cfcd94435d9cbb7d01014601cf9397e806f4d4a561e341f8f"
  revision 2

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
