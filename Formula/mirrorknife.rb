class Mirrorknife < Formula
  desc "Benchmark DNS servers and package mirrors"
  homepage "https://github.com/arian24b/mirrorknife"
  url "https://github.com/arian24b/mirrorknife/archive/6c409820b7c3947b45cefa1b50f8304f09c01af4.tar.gz"
  version "2026.10.12"
  sha256 "e6774708dc07a79eb0e543c4cfa2be1be415b3918d19717366cac30df310db7e"

  depends_on "python@3.14"

  def install
    inreplace "mirrorknife.py", "#!/usr/bin/env python3", "#!#{Formula["python@3.14"].opt_bin}/python3.14"
    bin.install "mirrorknife.py" => "mirrorknife"
  end

  test do
    assert_match "mirrorknife", shell_output("#{bin}/mirrorknife --help")
  end
end
