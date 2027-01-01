cask "nocap" do
  version "1.9.34"
  sha256 "a95390166dc2df17b96eb4a1e3d31415c449486b15ce41306f66fc371a4ed8a8"

  url "https://github.com/hyukkyulee-samwon/nocap/releases/download/v#{version}/nocap-macos-arm64.zip"
  name "nocap"
  desc "Local-first multi-account AI quota, Banked Reset expiry, and automation app"
  homepage "https://github.com/hyukkyulee-samwon/nocap"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "nocap.app"

  uninstall quit: "local.nocap.app"

  preflight do
    system_command "/usr/bin/pkill",
                   args: ["-f", "nocap-server"],
                   must_succeed: false,
                   sudo: false
  end

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/nocap.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/nocap",
    "~/Library/LaunchAgents/com.nocap.app.plist",
  ]
end
