cask "cornerblack" do
  version "1.0.0"
  sha256 "84ff4a44bf571312039dd4b8db95292afbdff4120959a59cf27cf4992315d1bc"

  url "https://github.com/arian24b/CornerBlack/releases/download/v#{version}/CornerBlack-arm64.zip"
  name "CornerBlack"
  desc "Black lower screen corners with automatic maximized window detection"
  homepage "https://github.com/arian24b/CornerBlack"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "CornerBlack.app"

  uninstall quit: "com.arian24b.CornerBlack"
  zap trash: "~/Library/Preferences/com.arian24b.CornerBlack.plist"
end
