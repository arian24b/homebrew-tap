class Sshin < Formula
  desc "Connect to SSH hosts by alias and log sessions"
  homepage "https://github.com/arian24b/sshin"
  url "https://github.com/arian24b/sshin/archive/d7ed84b530c77a64f998dbfabe64924be8edabb7.tar.gz"
  version "1.0.5"
  sha256 "95b72998e9026dd2e10aa9063c285cc7b0cc21f115d14deee96ea92ba30b613c"

  def install
    bin.install "sshin.sh" => "sshin"
  end

  test do
    assert_match "Usage: sshin", shell_output("#{bin}/sshin", 1)
  end
end
