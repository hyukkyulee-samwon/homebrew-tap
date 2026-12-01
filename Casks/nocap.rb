cask "nocap" do
  version "1.2.24"
  sha256 "8d3edfbf2d7f1073c0d1c58644839e8b2e00109d4e5986197be95bad4a5323b4"

  url "https://github.com/hyukkyulee-samwon/nocap/releases/download/v#{version}/nocap-macos-arm64.zip"
  name "nocap"
  desc "Local-first multi-account AI quota, Banked Reset expiry, and unified sessions app"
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
